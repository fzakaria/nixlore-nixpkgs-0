From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stylua: add version test
Date: Mon, 03 Nov 2025 17:14:31 +0000
Message-ID: <458161.patch.e94d1fe9f779@nixpkgs.nixlore.dev>
In-Reply-To: <458161@nixpkgs.nixlore.dev>
References: <458161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458161/commits/e94d1fe9f779392b2224e720d88b3dd1db656de2
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylua/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/st/stylua/package.nix b/pkgs/by-name/st/stylua/package.nix
index dbdde434d6d2..8a137195a30e 100644
--- a/pkgs/by-name/st/stylua/package.nix
+++ b/pkgs/by-name/st/stylua/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  testers,
   # lua54 implies lua52/lua53
   features ? [
     "lua54"
@@ -30,6 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = features;
 
+  passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
   meta = {
     description = "Opinionated Lua code formatter";
     homepage = "https://github.com/johnnymorganz/stylua";
