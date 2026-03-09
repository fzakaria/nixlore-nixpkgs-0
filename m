From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] liblzf: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:46 +0000
Message-ID: <498095.patch.ce5bfc397dde@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/ce5bfc397dde14108857194936cb9a02d3739f7a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblzf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index b75d4013d2ef..2f35497d3e61 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     exeTest = testers.runCommand {
-      name = "${finalAttrs.pname}-exe-test";
+      name = "liblzf-exe-test";
       buildInputs = [ finalAttrs.finalPackage ];
       script = ''
         lzf -h 2> /dev/null
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     shlibTest = testers.runCommand {
-      name = "${finalAttrs.pname}-shlib-test";
+      name = "liblzf-shlib-test";
       inherit stdenv; # with CC
       nativeBuildInputs = [ pkg-config ];
       buildInputs = [
