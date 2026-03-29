From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mslicer: 0.4.0 -> 0.6.0
Date: Sun, 29 Mar 2026 07:25:14 +0000
Message-ID: <504623.patch.814c27744f2d@nixpkgs.nixlore.dev>
In-Reply-To: <504623@nixpkgs.nixlore.dev>
References: <504623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504623/commits/814c27744f2d8f3f2273a64b4ec5f3a163ebde89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mslicer/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
index de95af66bafb..9ca44c3ef6c7 100644
--- a/pkgs/by-name/ms/mslicer/package.nix
+++ b/pkgs/by-name/ms/mslicer/package.nix
@@ -15,16 +15,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mslicer";
-  version = "0.4.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "connorslade";
     repo = "mslicer";
     rev = finalAttrs.version;
-    hash = "sha256-4b+LVOfV1CZVkdVHIJAhfisflRqpTO0LjWvM7qD9mSY=";
+    hash = "sha256-kDpV9UlqiqV+/h0PWk6fsOWumCHben4gkQk1mEXE5wk=";
   };
 
-  cargoHash = "sha256-U+khaF+XHrZjNHtxon2QFwk1Sd2+b5CRtUBeWWHKtRY=";
+  cargoHash = "sha256-o1igInyC0N8TorQ/naKbRyTTdZiaSNquVy0i0jzNcAk=";
+
+  postPatch = ''
+    patchShebangs --build dist/msla_format/generate.sh
+  '';
 
   buildInputs = [
     libglvnd
@@ -54,6 +58,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--pop-state"
   ];
 
+  # Build all binaries (e.g. the cli `slicer`) -- not just the default `mslicer` GUI application:
+  cargoBuildFlags = [ "--workspace" ];
+
   strictDeps = true;
 
   passthru.updateScript = nix-update-script { };
