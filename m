From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tyrolienne: fix darwin build
Date: Mon, 09 Nov 2026 21:49:25 +0000
Message-ID: <585718.patch.0a688d838615@nixpkgs.nixlore.dev>
In-Reply-To: <585718@nixpkgs.nixlore.dev>
References: <585718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585718/commits/0a688d83861558a1dacbc537d3a97e610bd76070
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer cargo-releases versions really want to build a .dmg too, so we
force it to only make a .app
---
 pkgs/by-name/ty/tyrolienne/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/tyrolienne/package.nix b/pkgs/by-name/ty/tyrolienne/package.nix
index 51833820ca66..ccacab5b8b3e 100644
--- a/pkgs/by-name/ty/tyrolienne/package.nix
+++ b/pkgs/by-name/ty/tyrolienne/package.nix
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mv $release_target/tyrolienne target/release/tyrolienne
 
     export CARGO_BUNDLE_SKIP_BUILD=true
-    app_path=$(cargo bundle --release | xargs)
+    app_path=$(cargo bundle --release --format osx | xargs)
     mkdir -p $out/Applications
     mv $app_path $out/Applications/
 
