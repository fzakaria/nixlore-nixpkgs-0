From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thonny: 4.1.7 -> 5.0.0
Date: Fri, 04 Sep 2026 12:59:17 +0000
Message-ID: <559879.patch.c70daadfd723@nixpkgs.nixlore.dev>
In-Reply-To: <559879@nixpkgs.nixlore.dev>
References: <559879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559879/commits/c70daadfd72379a6cc55ebfa1af0987c74ad777a
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thonny/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
index 76dc34cf8f66..a89dfe8cda6f 100644
--- a/pkgs/by-name/th/thonny/package.nix
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -10,14 +10,15 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "thonny";
-  version = "4.1.7";
+  version = "5.0.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "thonny";
     repo = "thonny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RnjnXB5jU13uwRpL/Pn14QY7fRbRkq09Vopc3fv+z+Y=";
+    hash = "sha256-gvYf42QHoMHvowSb1nk2/VQmVWaXK+Cb89zqw0BWljo=";
   };
 
   nativeBuildInputs = [
@@ -39,8 +40,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     })
   ];
 
-  build-system = with python3.pkgs; [ setuptools ];
-
+  build-system = with python3.pkgs; [ uv-build ];
   dependencies =
     with python3.pkgs;
     (
@@ -54,6 +54,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
         pyperclip
         asttokens
         send2trash
+        setuptools
       ]
       ++ lib.optionals stdenv.hostPlatform.isLinux [
         dbus-next
