From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopher64: fix build on aarch64-linux
Date: Sun, 28 Jun 2026 22:14:43 +0000
Message-ID: <536464.patch.8730cde5de8d@nixpkgs.nixlore.dev>
In-Reply-To: <536464@nixpkgs.nixlore.dev>
References: <536464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536464/commits/8730cde5de8da7cbbec6deb7affe750f634a88ee
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopher64/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index 023bdd0b0f95..abb9740accc7 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -56,6 +56,12 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
 
   cargoHash = "sha256-rmt2b8lk/9ts8v33yguuSFcbFvUX00icg1onmhCbDTQ=";
 
+  # don't use lld on aarch64-linux
+  postPatch = ''
+    substituteInPlace .cargo/config.toml \
+      --replace-fail 'rustflags = ["-C", "link-arg=-fuse-ld=lld"]' ""
+  '';
+
   env = {
     # See pkgs/by-name/ne/neovide/package.nix
     SKIA_SOURCE_DIR =
