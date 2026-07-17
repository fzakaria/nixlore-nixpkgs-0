From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] nixos/test-driver: document nspawn X11 support
Date: Fri, 17 Jul 2026 22:48:55 +0000
Message-ID: <543078.patch.237d80d66f6f@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/237d80d66f6f32ff29515325929181b2de649247
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol medium
---
 ...nning-nixos-tests-interactively.section.md | 26 +++++++++++++++++++
 .../writing-nixos-tests.section.md            |  6 ++++-
 nixos/doc/manual/redirects.json               |  3 +++
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 4 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 78df8d3d77c7..7dc6a6ce7a19 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -41,6 +41,32 @@ back into the test driver command line upon its completion. This allows
 you to inspect the state of the VMs after the test (e.g. to debug the
 test script).
 
+## Graphical tests {#sec-nixos-test-interactive-graphical}
+
+For `systemd-nspawn` containers with X11 enabled, `.driverInteractive` opens
+TigerVNC once the X server is ready. It connects to the container's default
+X11 display through an x11vnc Unix socket in the shared directory and accepts
+keyboard and mouse input.
+Closing the viewer leaves the container running.
+
+Because the nspawn driver runs as root, preserve the host graphical-session
+variables when starting it. For X11, use:
+
+```ShellSession
+$ sudo --preserve-env=DISPLAY,XAUTHORITY \
+    ./result/bin/nixos-test-driver
+```
+
+For a Wayland host session, use:
+
+```ShellSession
+$ sudo --preserve-env=WAYLAND_DISPLAY,XDG_RUNTIME_DIR \
+    ./result/bin/nixos-test-driver
+```
+
+If neither `DISPLAY` nor `WAYLAND_DISPLAY` is set, the driver skips the viewer.
+Ordinary test runs do not start a VNC server or viewer.
+
 ## Shell access to VMs in interactive mode {#sec-nixos-test-shell-access}
 
 ::: {.warning}
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index a6c16f02077f..1ea011792a26 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -150,12 +150,16 @@ Some advantages of virtual machines over containers are:
 
 - Virtual machines run a separate kernel, which allows testing kernel features
   (kernel modules, etc.).
-- Virtual machines support testing graphical applications on X11.
 - Virtual machines allow testing NixOS modules that use systemd's namespacing options (such as `ProtectSystem=` or `MountAPIVFS=`).
 - Virtual machines allow testing [`specialisation`](options.html#opt-specialisation).
   (Switching to a specialisation requires the creation of SUID/SGID wrappers, which is disallowed in `systemd-nspawn` within the Nix sandbox.)
 - Virtual machines allow the execution of `setuid` binaries.
 
+Both backends support testing graphical applications on X11. Virtual machines
+provide emulated display hardware, while containers use a headless X server.
+See [running tests interactively](#sec-nixos-test-interactive-graphical) for how
+to view container displays during debugging.
+
 Refer to the sections on [QEMU virtual machines](#ssec-nixos-test-qemu-vms)
 and [systemd-nspawn containers](#ssec-nixos-test-nspawn-containers) below
 for more details on configuring each type of machine.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index eddf3ace6215..dc9e51d89e21 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -2447,6 +2447,9 @@
   "sec-running-nixos-tests-interactively": [
     "index.html#sec-running-nixos-tests-interactively"
   ],
+  "sec-nixos-test-interactive-graphical": [
+    "index.html#sec-nixos-test-interactive-graphical"
+  ],
   "sec-nixos-test-shell-access": [
     "index.html#sec-nixos-test-shell-access"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8a006ed90670..bf7b29a82b86 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -388,6 +388,8 @@
 
 - The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.
 
+- NixOS tests using `systemd-nspawn` containers now support graphical X11 applications, including keyboard input, screenshots, and OCR. The [interactive test driver](#sec-nixos-test-interactive-graphical) opens each container's default X11 display in TigerVNC for observation and input.
+
 - The {option}`programs.fish.shellFunctions` option can now be used to create custom fish functions in a structured manner, as opposed to concatenating strings with {option}`program.fish.interactiveShellInit`.
 :::{.example}
 # Migrating fish functions to `programs.fish.shellFunctions`
