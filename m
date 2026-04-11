From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lazycommit: use finalAttrs
Date: Sat, 11 Apr 2026 17:43:57 +0000
Message-ID: <509035.patch.d27ee91503f3@nixpkgs.nixlore.dev>
In-Reply-To: <509035@nixpkgs.nixlore.dev>
References: <509035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509035/commits/d27ee91503f3330695c2d132a4ae40aac7cd7140
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazycommit/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
index 1579172bc12f..6435f8f9f2bf 100644
--- a/pkgs/by-name/la/lazycommit/package.nix
+++ b/pkgs/by-name/la/lazycommit/package.nix
@@ -6,14 +6,14 @@
   stdenv,
   writableTmpDirAsHomeHook,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "lazycommit";
   version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "m7medvision";
     repo = "lazycommit";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-tS5jWucT4/1YRAXySUnElEkjaF2+Bl7O3taSzZf2NF0=";
   };
 
@@ -25,7 +25,7 @@ buildGoModule rec {
   checkFlags = lib.optional stdenv.hostPlatform.isDarwin "-skip=^TestSetEndpoint_Validation$";
 
   ldflags = [
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
     "-X main.buildSource=nix"
   ];
 
@@ -41,11 +41,11 @@ buildGoModule rec {
   meta = {
     description = "Simple cli for generating git commits";
     homepage = "https://github.com/m7medvision/lazycommit";
-    changelog = "https://github.com/m7medvision/lazycommit/releases/tag/v${version}";
+    changelog = "https://github.com/m7medvision/lazycommit/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       m7medvision
     ];
     mainProgram = "lazycommit";
   };
-}
+})
