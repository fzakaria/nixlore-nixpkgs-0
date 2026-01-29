From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bearer: migrate to finalAttrs
Date: Thu, 29 Jan 2026 18:28:44 +0000
Message-ID: <485102.patch.7979d6d6d5e8@nixpkgs.nixlore.dev>
In-Reply-To: <485102@nixpkgs.nixlore.dev>
References: <485102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485102/commits/7979d6d6d5e8f68678474c72dfd165f4d7cd8e7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bearer/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/be/bearer/package.nix b/pkgs/by-name/be/bearer/package.nix
index 99a202851aca..7d121627a6ff 100644
--- a/pkgs/by-name/be/bearer/package.nix
+++ b/pkgs/by-name/be/bearer/package.nix
@@ -6,14 +6,14 @@
   bearer,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "bearer";
   version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "bearer";
     repo = "bearer";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-kWs8NiuOroKgQC0Duvef9O7TqQnqgEd28EQZVf4y4oQ=";
   };
 
@@ -24,7 +24,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/bearer/bearer/cmd/bearer/build.Version=${version}"
+    "-X=github.com/bearer/bearer/cmd/bearer/build.Version=${finalAttrs.version}"
   ];
 
   passthru.tests = {
@@ -37,8 +37,8 @@ buildGoModule rec {
   meta = {
     description = "Code security scanning tool (SAST) to discover, filter and prioritize security and privacy risks";
     homepage = "https://github.com/bearer/bearer";
-    changelog = "https://github.com/Bearer/bearer/releases/tag/v${version}";
-    license = with lib.licenses; [ elastic20 ];
+    changelog = "https://github.com/Bearer/bearer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.elastic20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
