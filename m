From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] openbsd.init: add package
Date: Wed, 21 Oct 2026 21:48:06 +0000
Message-ID: <577039.patch.2ad78a19b8e2@nixpkgs.nixlore.dev>
In-Reply-To: <577039@nixpkgs.nixlore.dev>
References: <577039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577039/commits/2ad78a19b8e233691fd567bed2eb0c526833a092
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the OpenBSD init process and use the configured shell.
Preserve the system PATH for boot and single-user sessions.

Assisted-by: Codex (gpt-6.1-sol)
---
 .../bsd/openbsd/pkgs/init/package.nix         | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix
new file mode 100644
index 000000000000..91f12045b6de
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  mkDerivation,
+  runtimeShell,
+}:
+mkDerivation {
+  path = "sbin/init";
+
+  postPatch = ''
+    substituteInPlace "$BSDSRCDIR/sbin/init/pathnames.h" \
+      --replace-fail '#include <paths.h>' \
+        $'#include <paths.h>\n\n#undef _PATH_BSHELL\n#define _PATH_BSHELL "${runtimeShell}"'
+    substituteInPlace "$BSDSRCDIR/sbin/init/init.c" \
+      --replace-fail '	setenv("PATH", _PATH_STDPATH, 1);' ""
+  '';
+
+  meta = {
+    description = "OpenBSD system initialization process";
+    license = lib.licenses.bsd3;
+    mainProgram = "init";
+    platforms = lib.platforms.openbsd;
+  };
+}
