From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zola: use finalAttrs.finalPackage
Date: Sat, 08 Aug 2026 19:12:28 +0000
Message-ID: <550565.patch.f65d8a56cebb@nixpkgs.nixlore.dev>
In-Reply-To: <550565@nixpkgs.nixlore.dev>
References: <550565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550565/commits/f65d8a56cebb0881dfb3bc01a46747e28519b2e6
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zola/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zola/package.nix b/pkgs/by-name/zo/zola/package.nix
index d67caa353c3f..cdb8425061f0 100644
--- a/pkgs/by-name/zo/zola/package.nix
+++ b/pkgs/by-name/zo/zola/package.nix
@@ -7,7 +7,6 @@
   pkg-config,
   oniguruma,
   installShellFiles,
-  zola,
   testers,
 }:
 
@@ -46,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/zola completion zsh)
   '';
 
-  passthru.tests.version = testers.testVersion { package = zola; };
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
   meta = {
     description = "Fast static site generator with everything built-in";
