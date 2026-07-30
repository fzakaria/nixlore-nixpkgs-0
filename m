From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: 0.10.7 -> 0.10.8
Date: Thu, 30 Jul 2026 06:13:58 +0000
Message-ID: <547313.patch.5d2a22fe829c@nixpkgs.nixlore.dev>
In-Reply-To: <547313@nixpkgs.nixlore.dev>
References: <547313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547313/commits/5d2a22fe829cc3d1a1462aacb1203c5e0b953454
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/package.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index f0f813ab2995..a4d1b2a3df28 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch,
   fetchFromGitHub,
   rustPlatform,
   protobuf,
@@ -13,27 +14,43 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-rs";
-  version = "0.10.7";
+  version = "0.10.8";
 
   src = fetchFromGitHub {
     owner = "Watfaq";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tY/GB6J8kr6Ni9ScOpKkDYLaLffvtaIxH8tXK24LHt8=";
+    hash = "sha256-dnM8lHObjgYF/Wm0uD7LlYosZ+mSPNbaTDKyWU2sNvo=";
   };
 
   patches = [
     # Remove the `npm ci` call in build.rs as it fails.
     ./skip-npm-ci.patch
+
+    # The shadowquic git patch in [patch.crates-io] is marked [[patch.unused]]
+    # in Cargo.lock because registry 0.3.12 already carries the fix. In
+    # offline/vendor mode cargo still tries to resolve the git source and
+    # fails because only shadowquic-macros was vendored from that repo.
+    # Also fixes watfaq-netstack version mismatch and release workflow.
+    (fetchpatch {
+      url = "https://github.com/Watfaq/clash-rs/commit/227255546187e509795b00c68d8cead738f1db7d.patch";
+      hash = "sha256-WMu/mBL0Gcz4OJW6/16MwkxDPbt/ERu4+Mt+iJvagXo=";
+    })
   ];
 
-  cargoHash = "sha256-SlkqNu6Vk1D9aU4GgyNDW9Or3z8KSbEjwCUK9w3Jyx0=";
+  # Keep the vendored Cargo.lock in sync with the patched source one.
+  postPatch = ''
+    sed -i '/^$/N;/^\n\[\[patch\.unused\]\]$/,$d' "$cargoDepsCopy/Cargo.lock"
+    sed -i '/name = "watfaq-netstack"/{n;s/version = "0.1.1"/version = "0.1.0"/;}' "$cargoDepsCopy/Cargo.lock"
+  '';
+
+  cargoHash = "sha256-Gu4NkpU9GVGEsMVoGReiBYf9TEkEsznSsJTlZMK/1TY=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/clash-dashboard";
-    hash = "sha256-H8G3GuEh4JXZV1zxTfo89tl6D6WA5hWGOF9i8qP0njw=";
+    hash = "sha256-fL0PTkAtopysqXr1D8JmtQ7C77SGOBnpweRe02bn7jE=";
   };
 
   npmRoot = "clash-dashboard";
