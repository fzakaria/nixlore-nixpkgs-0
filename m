From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sslscan: modernize derivation
Date: Sat, 30 May 2026 19:08:00 +0000
Message-ID: <526087.patch.aab410f98816@nixpkgs.nixlore.dev>
In-Reply-To: <526087@nixpkgs.nixlore.dev>
References: <526087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526087/commits/aab410f988165cc1aa9136497df5020ec3bc1abf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sslscan/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/sslscan/default.nix b/pkgs/tools/security/sslscan/default.nix
index cbd08a4441db..109b7ae7f021 100644
--- a/pkgs/tools/security/sslscan/default.nix
+++ b/pkgs/tools/security/sslscan/default.nix
@@ -5,14 +5,14 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sslscan";
   version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "rbsec";
     repo = "sslscan";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-qrd0NJS7M3nKFpAOpd8raGLrMj6PixTqiuus25lv+PA=";
   };
 
@@ -27,10 +27,10 @@ stdenv.mkDerivation rec {
     description = "Tests SSL/TLS services and discover supported cipher suites";
     mainProgram = "sslscan";
     homepage = "https://github.com/rbsec/sslscan";
-    changelog = "https://github.com/rbsec/sslscan/blob/${version}/Changelog";
+    changelog = "https://github.com/rbsec/sslscan/blob/${finalAttrs.version}/Changelog";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       fpletz
     ];
   };
-}
+})
