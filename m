From: "David Leung" <265220+dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaak: fix build with wasm-pack 0.15.1
Date: Tue, 03 Nov 2026 22:57:59 +0000
Message-ID: <582872.patch.8418e2db6544@nixpkgs.nixlore.dev>
In-Reply-To: <582872@nixpkgs.nixlore.dev>
References: <582872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582872/commits/8418e2db65444a362705e3df9e8c9a573c82a453
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasm-pack takes target from CARGO_BUILD_TARGET env var since 0.15.1.
This pins the wasm target to wasm32-unknown-unknown to make build work.
---
 pkgs/by-name/ya/yaak/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index 61e5b734b3ab..e1aabaeed71a 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -97,6 +97,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace package.json \
       --replace-fail '"bootstrap:vendor-node": "node scripts/vendor-node.cjs",' "" \
       --replace-fail '"bootstrap:vendor-protoc": "node scripts/vendor-protoc.cjs",' ""
+
+    substituteInPlace src-tauri/yaak-templates/package.json \
+      --replace-fail '"build": "wasm-pack build --target bundler"' \
+      '"build": "CARGO_BUILD_TARGET=wasm32-unknown-unknown wasm-pack build --target bundler"'
   '';
 
   preBuild =
