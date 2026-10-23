From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: cherry-pick webpki-roots 0.26.7 -> 1.0.10
Date: Fri, 23 Oct 2026 02:52:35 +0000
Message-ID: <577636.patch.76e03e64480d@nixpkgs.nixlore.dev>
In-Reply-To: <577636@nixpkgs.nixlore.dev>
References: <577636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577636/commits/76e03e64480d84e8734949c7a1b91120156d3145
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Updating to 0.64.1 is not suitable for stable channels because of the rustc version mismatch. Instead, we can only cherry-pick the webpki-roots update to the current 0.61.1.
---
 pkgs/by-name/dp/dprint/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index ae1dcdda3a4b..5cc2018a5c0f 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   buildPackages,
   makeBinaryWrapper,
+  fetchpatch2,
   installShellFiles,
   pkg-config,
   zstd,
@@ -28,7 +29,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-MEcz5dmCp7pzxJOlU/2+1+60KB2XkFN7dtBMZaEpvVk=";
   };
 
-  cargoHash = "sha256-Dha+M4WbGPx3WXSD9LLIjgL6HAxRFklafSgb9m7Fbow=";
+  cargoPatches = [
+    # Because of a rustc version mismatch between dprint-0.64.1 and release-26.05, we can only cherry-pick the webpki-roots update to fix #576544
+    (fetchpatch2 {
+      url = "https://github.com/dprint/dprint/commit/9c6121aa33ef760ef92f10d31a32cfe878932f5d.patch?full_index=1";
+      hash = "sha256-mYzJj+BlCOwuDMGmj5bio0UrrUH86tS6/3Pfn7EgUNk=";
+    })
+  ];
+
+  cargoHash = "sha256-9Wl2tjExyxjDpwcDhr5SOrn2+7n4jKqwsNirKYA1Z/g=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
