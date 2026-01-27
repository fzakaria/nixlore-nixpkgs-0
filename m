From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unrar-free: 0.3.1-unstable-2024-09-19 -> 0.3.3
Date: Tue, 27 Jan 2026 22:49:09 +0000
Message-ID: <484564.patch.d70029ab3f9b@nixpkgs.nixlore.dev>
In-Reply-To: <484564@nixpkgs.nixlore.dev>
References: <484564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484564/commits/d70029ab3f9be559c6c786fa73c20930cabf9574
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/bgermann/unrar-free/-/compare/a7f9a157276ae68987fb44fe5ccf4f4255eb0a5e...0.3.3
---
 pkgs/by-name/un/unrar-free/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unrar-free/package.nix b/pkgs/by-name/un/unrar-free/package.nix
index 550d83115bdf..01d11d8747ee 100644
--- a/pkgs/by-name/un/unrar-free/package.nix
+++ b/pkgs/by-name/un/unrar-free/package.nix
@@ -5,17 +5,18 @@
   autoreconfHook,
   libarchive,
   pkg-config,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unrar-free";
-  version = "0.3.1-unstable-2024-09-19";
+  version = "0.3.3";
 
   src = fetchFromGitLab {
     owner = "bgermann";
     repo = "unrar-free";
-    rev = "a7f9a157276ae68987fb44fe5ccf4f4255eb0a5e";
-    hash = "sha256-aCO1vklG5MneEiqS/IBvC09YrvWa+OndfvCblDFKA1E=";
+    tag = finalAttrs.version;
+    hash = "sha256-3eI8vWc6E+gj+LwBG6jG1l8h8EXXcAQ44W0ALzwOOFg=";
   };
 
   nativeBuildInputs = [
@@ -27,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   setupHook = ./setup-hook.sh;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Free utility to extract files from RAR archives";
     longDescription = ''
