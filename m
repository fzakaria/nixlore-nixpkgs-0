From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] keybase: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:03 +0000
Message-ID: <514031.patch.1b7d944163c7@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/1b7d944163c70a7cc3926802f31156672e91a1f2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ke/keybase/fix-paths-keybase.patch        | 16 ++++++
 pkgs/by-name/ke/keybase/package.nix           | 55 +++++++++++++++++++
 pkgs/tools/security/keybase/default.nix       | 55 -------------------
 .../security/keybase/fix-paths-keybase.patch  | 16 ------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 71 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/ke/keybase/fix-paths-keybase.patch
 create mode 100644 pkgs/by-name/ke/keybase/package.nix
 delete mode 100644 pkgs/tools/security/keybase/default.nix
 delete mode 100644 pkgs/tools/security/keybase/fix-paths-keybase.patch

diff --git a/pkgs/by-name/ke/keybase/fix-paths-keybase.patch b/pkgs/by-name/ke/keybase/fix-paths-keybase.patch
new file mode 100644
index 000000000000..b3de7bbb530d
--- /dev/null
+++ b/pkgs/by-name/ke/keybase/fix-paths-keybase.patch
@@ -0,0 +1,16 @@
+diff --git a/go/libkb/gpg_cli.go b/go/libkb/gpg_cli.go
+index 3c7c6257..ae8f7e2f 100644
+--- a/go/libkb/gpg_cli.go
++++ b/go/libkb/gpg_cli.go
+@@ -54,9 +54,9 @@ func (g *GpgCLI) Configure(mctx MetaContext) (err error) {
+ 	if len(prog) > 0 {
+ 		err = canExec(prog)
+ 	} else {
+-		prog, err = exec.LookPath("gpg2")
++		prog, err = exec.LookPath("@gpg2@")
+ 		if err != nil {
+-			prog, err = exec.LookPath("gpg")
++			prog, err = exec.LookPath("@gpg@")
+ 		}
+ 	}
+ 	if err != nil {
diff --git a/pkgs/by-name/ke/keybase/package.nix b/pkgs/by-name/ke/keybase/package.nix
new file mode 100644
index 000000000000..0053edce69e9
--- /dev/null
+++ b/pkgs/by-name/ke/keybase/package.nix
@@ -0,0 +1,55 @@
+{
+  replaceVars,
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gnupg,
+}:
+
+buildGoModule rec {
+  pname = "keybase";
+  version = "6.5.1";
+
+  modRoot = "go";
+  subPackages = [
+    "kbnm"
+    "keybase"
+  ];
+
+  dontRenameImports = true;
+
+  src = fetchFromGitHub {
+    owner = "keybase";
+    repo = "client";
+    rev = "v${version}";
+    hash = "sha256-B3vedsxQM4FDZVpkMKR67DF7FtaTPhGIJ1e2lViKYzg=";
+  };
+  vendorHash = "sha256-uw1tiaYoMpMXCYt5bPL5OBbK09PJmAQYQDrDwuPShxU=";
+
+  patches = [
+    (replaceVars ./fix-paths-keybase.patch {
+      gpg = "${gnupg}/bin/gpg";
+      gpg2 = "${gnupg}/bin/gpg2";
+    })
+  ];
+  tags = [ "production" ];
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    homepage = "https://www.keybase.io/";
+    description = "Keybase official command-line utility and service";
+    mainProgram = "keybase";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [
+      avaq
+      np
+      rvolosatovs
+      shofius
+      ryand56
+    ];
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
deleted file mode 100644
index 0053edce69e9..000000000000
--- a/pkgs/tools/security/keybase/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  replaceVars,
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  gnupg,
-}:
-
-buildGoModule rec {
-  pname = "keybase";
-  version = "6.5.1";
-
-  modRoot = "go";
-  subPackages = [
-    "kbnm"
-    "keybase"
-  ];
-
-  dontRenameImports = true;
-
-  src = fetchFromGitHub {
-    owner = "keybase";
-    repo = "client";
-    rev = "v${version}";
-    hash = "sha256-B3vedsxQM4FDZVpkMKR67DF7FtaTPhGIJ1e2lViKYzg=";
-  };
-  vendorHash = "sha256-uw1tiaYoMpMXCYt5bPL5OBbK09PJmAQYQDrDwuPShxU=";
-
-  patches = [
-    (replaceVars ./fix-paths-keybase.patch {
-      gpg = "${gnupg}/bin/gpg";
-      gpg2 = "${gnupg}/bin/gpg2";
-    })
-  ];
-  tags = [ "production" ];
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    homepage = "https://www.keybase.io/";
-    description = "Keybase official command-line utility and service";
-    mainProgram = "keybase";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [
-      avaq
-      np
-      rvolosatovs
-      shofius
-      ryand56
-    ];
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/tools/security/keybase/fix-paths-keybase.patch b/pkgs/tools/security/keybase/fix-paths-keybase.patch
deleted file mode 100644
index b3de7bbb530d..000000000000
--- a/pkgs/tools/security/keybase/fix-paths-keybase.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/go/libkb/gpg_cli.go b/go/libkb/gpg_cli.go
-index 3c7c6257..ae8f7e2f 100644
---- a/go/libkb/gpg_cli.go
-+++ b/go/libkb/gpg_cli.go
-@@ -54,9 +54,9 @@ func (g *GpgCLI) Configure(mctx MetaContext) (err error) {
- 	if len(prog) > 0 {
- 		err = canExec(prog)
- 	} else {
--		prog, err = exec.LookPath("gpg2")
-+		prog, err = exec.LookPath("@gpg2@")
- 		if err != nil {
--			prog, err = exec.LookPath("gpg")
-+			prog, err = exec.LookPath("@gpg@")
- 		}
- 	}
- 	if err != nil {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3abd30a5d6dc..e21eb73b2d10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2528,8 +2528,6 @@ with pkgs;
   };
   kakouneUtils = callPackage ../applications/editors/kakoune/plugins/kakoune-utils.nix { };
 
-  keybase = callPackage ../tools/security/keybase { };
-
   kbdVlock = callPackage ../by-name/kb/kbd/package.nix { withVlock = true; };
 
   krunvm = callPackage ../applications/virtualization/krunvm {
