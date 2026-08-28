From: "mrsinham" <mrsinham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deskflow: fix fd leaks in the Wayland wl-clipboard backend
Date: Fri, 28 Aug 2026 14:58:55 +0000
Message-ID: <557418.patch.3382a6e2e274@nixpkgs.nixlore.dev>
In-Reply-To: <557418@nixpkgs.nixlore.dev>
References: <557418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557418/commits/3382a6e2e27481f32200a48bf683a63e80b9f02d
X-GitHub-Login: mrsinham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two defects make a long-running Wayland server degrade and break:
sockets created without FD_CLOEXEC leak the listening socket into
daemonized wl-copy helpers (port stays bound after exit, restart fails
with EADDRINUSE), and every clipboard write leaks a heap QProcess
(3 pipes + forkfd + zombie; EMFILE after ~2 days of regular use).
No upstream landing branch: the backend was removed on master
(deskflow/deskflow@df3746777) and deskflow/deskflow#9660 was closed as
duplicate. Both patches apply to 1.25.0 and 1.26.0.

Assisted-by: Claude Code (model claude-fable-5)
---
 .../de/deskflow/deskflow-socket-cloexec.patch | 31 ++++++++++
 .../deskflow-wlclipboard-no-fd-leak.patch     | 60 +++++++++++++++++++
 pkgs/by-name/de/deskflow/package.nix          |  7 +++
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/de/deskflow/deskflow-socket-cloexec.patch
 create mode 100644 pkgs/by-name/de/deskflow/deskflow-wlclipboard-no-fd-leak.patch

diff --git a/pkgs/by-name/de/deskflow/deskflow-socket-cloexec.patch b/pkgs/by-name/de/deskflow/deskflow-socket-cloexec.patch
new file mode 100644
index 000000000000..60938c248145
--- /dev/null
+++ b/pkgs/by-name/de/deskflow/deskflow-socket-cloexec.patch
@@ -0,0 +1,31 @@
+Sockets created by ArchNetworkBSD lack FD_CLOEXEC, so helpers spawned by
+the Wayland wl-clipboard backend inherit the listening socket fd; wl-copy
+daemonizes and outlives deskflow, keeping the port bound. Every restart
+then fails with "cannot bind address: Address already in use" while no
+deskflow process is running.
+Upstream: no fix; the whole wl-clipboard backend was removed on master
+(deskflow/deskflow@df3746777, PR #9431, targeting 1.27). Drop this patch
+when the backend disappears.
+
+--- a/src/lib/arch/unix/ArchNetworkBSD.cpp	2026-08-24 17:15:22.522141220 +0200
++++ b/src/lib/arch/unix/ArchNetworkBSD.cpp	2026-08-24 17:15:32.442274780 +0200
+@@ -103,6 +103,9 @@
+   if (fd == -1) {
+     throwError(errno);
+   }
++  // Spawned helpers (wl-copy/wl-paste outlive us) must not inherit sockets:
++  // a leaked listen fd keeps the port bound and blocks the next server start.
++  fcntl(fd, F_SETFD, FD_CLOEXEC);
+   try {
+     setBlockingOnSocket(fd, false);
+   } catch (...) {
+@@ -220,6 +223,9 @@
+     throwError(err);
+   }
+ 
++  // See newSocket(): accepted connections must not leak into spawned helpers.
++  fcntl(fd, F_SETFD, FD_CLOEXEC);
++
+   try {
+     setBlockingOnSocket(fd, false);
+   } catch (...) {
diff --git a/pkgs/by-name/de/deskflow/deskflow-wlclipboard-no-fd-leak.patch b/pkgs/by-name/de/deskflow/deskflow-wlclipboard-no-fd-leak.patch
new file mode 100644
index 000000000000..55306f26d4e9
--- /dev/null
+++ b/pkgs/by-name/de/deskflow/deskflow-wlclipboard-no-fd-leak.patch
@@ -0,0 +1,60 @@
+WlClipboard::add()/empty() allocate a heap QProcess per clipboard write
+and never destroy it; no Qt event loop runs on that thread, so finished()
+is never delivered. Each write leaks 3 pipe fds + 1 forkfd and leaves a
+wl-copy zombie; the server hits EMFILE (1024 fds) after ~2 days of
+regular use ("QProcess: Cannot create pipe (Too many open files)").
+Measured live: 3 clipboard syncs = +48 pipes/+16 zombies unpatched, flat
+with this patch. QProcess::startDetached() creates no channels and needs
+no reaping.
+Upstream: deskflow/deskflow#9660 closed as duplicate without a fix; the
+backend was removed on master (df3746777). This patch fails loudly at the
+1.27 bump (file gone): drop it then.
+
+--- a/src/lib/platform/WlClipboard.cpp	2026-08-27 10:35:04.266493101 +0200
++++ b/src/lib/platform/WlClipboard.cpp	2026-08-27 10:35:19.402606051 +0200
+@@ -114,18 +114,14 @@
+   if (!m_open) {
+     return false;
+   }
+-  auto cmd = new QProcess(this);
+-  cmd->setProgram(s_copyApp);
+-  m_runningWlCopies.append(cmd);
+-  connect(cmd, &QProcess::finished, this, [&] { m_runningWlCopies.removeAll(cmd); });
+-
+   QStringList args = {s_noNewLine, ""};
+   if (!m_useClipboard)
+     args.prepend(s_isPrimary);
+ 
+-  cmd->setArguments(args);
+-  cmd->start();
+-  bool success = cmd->waitForStarted(100);
++  // Detached spawn: no channels created, no child to reap. A heap QProcess
++  // is never cleaned up here because no Qt event loop runs on this thread,
++  // so its pipes and forkfd leak until EMFILE (and children stay zombies).
++  bool success = QProcess::startDetached(s_copyApp, args);
+ 
+   if (success) {
+     // Update ownership and cache only if command succeeded
+@@ -153,20 +149,12 @@
+     return;
+   }
+ 
+-  auto cmd = new QProcess(this);
+-  cmd->setProgram(s_copyApp);
+-
+-  m_runningWlCopies.append(cmd);
+-  connect(cmd, &QProcess::finished, this, [&] { m_runningWlCopies.removeAll(cmd); });
+-
+   QStringList args = {s_noNewLine, s_readType.arg(mimeType), QString::fromStdString(data)};
+   if (!m_useClipboard)
+     args.prepend(s_isPrimary);
+ 
+-  cmd->setArguments(args);
+-  cmd->start();
+-
+-  if (cmd->waitForStarted(100)) {
++  // Detached spawn: see empty().
++  if (QProcess::startDetached(s_copyApp, args)) {
+     std::scoped_lock<std::mutex> lock(m_cacheMutex);
+     updateOwnership(true);
+     invalidateCache();
diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index dec4016133dd..8efad1d48e98 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -41,6 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XcSG47Ysjn+wrJH5DC/XXGXcneXcW7xIhAn6sguuv+s=";
   };
 
+  patches = [
+    # wl-copy inherits the listening socket and keeps the port bound after exit
+    ./deskflow-socket-cloexec.patch
+    # one leaked QProcess (3 pipes + forkfd + zombie) per clipboard write -> EMFILE
+    ./deskflow-wlclipboard-no-fd-leak.patch
+  ];
+
   postPatch = ''
     substituteInPlace src/lib/deskflow/unix/AppUtilUnix.cpp \
       --replace-fail "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboard_config}/share/X11/xkb/rules/evdev.xml"
