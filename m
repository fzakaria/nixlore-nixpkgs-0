From: "Ron Yutkin" <ron@yutk.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] joycond: update version and add update script
Date: Sun, 22 Feb 2026 20:01:09 +0000
Message-ID: <493113.patch.d4e530d9c92b@nixpkgs.nixlore.dev>
In-Reply-To: <493113@nixpkgs.nixlore.dev>
References: <493113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493113/commits/d4e530d9c92b0ebf9150bdc62919f438ed2d2849
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 deb.nix                             | 13 +++++++++++++
 pkgs/by-name/jo/joycond/package.nix | 15 ++++++++++-----
 2 files changed, 23 insertions(+), 5 deletions(-)
 create mode 100644 deb.nix

diff --git a/deb.nix b/deb.nix
new file mode 100644
index 000000000000..73e753c902fb
--- /dev/null
+++ b/deb.nix
@@ -0,0 +1,13 @@
+let
+  pkgs = import ./default.nix {};
+  vm = pkgs.vmTools.diskImageFuns.ubuntu2204x86_64 {};
+  args = {
+    diskImage = vm;
+    diskImageFormat = "qcow2";
+    src = pkgs.ncurses.src;
+    name = "ncurses-deb";
+    buildInputs = [];
+    meta.description = "No descr";
+  };
+in
+  pkgs.releaseTools.debBuild args
diff --git a/pkgs/by-name/jo/joycond/package.nix b/pkgs/by-name/jo/joycond/package.nix
index 97a938012d4d..2cd948b4fb36 100644
--- a/pkgs/by-name/jo/joycond/package.nix
+++ b/pkgs/by-name/jo/joycond/package.nix
@@ -8,17 +8,22 @@
   udev,
   udevCheckHook,
   acl,
+  unstableGitUpdater,
 }:
-
 stdenv.mkDerivation {
   pname = "joycond";
-  version = "unstable-2021-07-30";
+  version = "0.1.0-unstable-2026-02-01";
 
   src = fetchFromGitHub {
     owner = "DanielOgorchock";
     repo = "joycond";
-    rev = "f9a66914622514c13997c2bf7ec20fa98e9dfc1d";
-    sha256 = "sha256-quw7yBHDDZk1+6uHthsfMCej7g5uP0nIAqzvI6436B8=";
+    rev = "0df025ac5dc284b1f31172b6b252321ba788c4de";
+    sha256 = "sha256-2rHSQFQvpNZWZJQenZxPEVkbUFQvhRz1Om1AnnIio4M=";
+  };
+
+  passthru.updateScript = unstableGitUpdater {
+    branch = "master";
+    tagPrefix = "v";
   };
 
   nativeBuildInputs = [
@@ -54,7 +59,7 @@ stdenv.mkDerivation {
     description = "Userspace daemon to combine joy-cons from the hid-nintendo kernel driver";
     mainProgram = "joycond";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = [];
     platforms = lib.platforms.linux;
   };
 }
