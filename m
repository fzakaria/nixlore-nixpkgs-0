From: "David Leung" <265220+dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaak: fix build with wasm-pack 0.15.1
Date: Fri, 30 Oct 2026 19:13:20 +0000
Message-ID: <581089.patch.05a8e263f584@nixpkgs.nixlore.dev>
In-Reply-To: <581089@nixpkgs.nixlore.dev>
References: <581089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581089/commits/05a8e263f584147381a0ab9976467a1d8cdf522d
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasm-pack takes target from CARGO_BUILD_TARGET env var since 0.15.1.
This pins the wasm target to wasm32-unknown-unknown to make build work.
---
 pkgs/by-name/ya/yaak/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index 3906f5f7c2f2..9657b9315734 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -114,6 +114,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace package.json \
       --replace-fail '"vendor:vendor-node": "node scripts/vendor-node.cjs",' "" \
       --replace-fail '"vendor:vendor-protoc": "node scripts/vendor-protoc.cjs",' ""
+
+    substituteInPlace crates/yaak-templates/build-wasm.cjs crates/yaak-wasm/build-wasm.cjs \
+      --replace-fail 'execSync("wasm-pack build' 'execSync("CARGO_BUILD_TARGET=wasm32-unknown-unknown wasm-pack build'
   '';
 
   preBuild =
