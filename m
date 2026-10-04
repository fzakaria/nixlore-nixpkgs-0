From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleproxy: modernize
Date: Sun, 04 Oct 2026 03:53:43 +0000
Message-ID: <570043.patch.e0af984ff37e@nixpkgs.nixlore.dev>
In-Reply-To: <570043@nixpkgs.nixlore.dev>
References: <570043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570043/commits/e0af984ff37e2962e97e3ae9b872bcb557611cc3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/si/simpleproxy/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/simpleproxy/package.nix b/pkgs/by-name/si/simpleproxy/package.nix
index 398c6eee7bf3..074083663696 100644
--- a/pkgs/by-name/si/simpleproxy/package.nix
+++ b/pkgs/by-name/si/simpleproxy/package.nix
@@ -3,22 +3,29 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "simpleproxy";
   version = "3.6";
-  rev = "v.${version}";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    inherit rev;
     owner = "vzaliva";
     repo = "simpleproxy";
-    sha256 = "sha256-O4PncEm8LZaJDN28kwsSvCEewr+k0EAyHMu3U+JYyQQ=";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-O4PncEm8LZaJDN28kwsSvCEewr+k0EAyHMu3U+JYyQQ=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/vzaliva/simpleproxy";
     description = "Simple TCP proxy";
@@ -26,4 +33,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.montag451 ];
     mainProgram = "simpleproxy";
   };
-}
+})
