From: "Tyler Beckman" <ty@myriation.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-v5: 0.8.2 -> 0.12.1
Date: Tue, 02 Dec 2025 21:01:41 +0000
Message-ID: <467266.patch.eac4bd557919@nixpkgs.nixlore.dev>
In-Reply-To: <467266@nixpkgs.nixlore.dev>
References: <467266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467266/commits/eac4bd55791978eff6d6a8138e09c90537327802
X-GitHub-Login: TymanWasTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-v5/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-v5/package.nix b/pkgs/by-name/ca/cargo-v5/package.nix
index 32c44d3986fb..ac3a972390c3 100644
--- a/pkgs/by-name/ca/cargo-v5/package.nix
+++ b/pkgs/by-name/ca/cargo-v5/package.nix
@@ -7,21 +7,18 @@
   udev,
   openssl,
 }:
-
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-v5";
-  version = "0.8.2";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "vexide";
     repo = "cargo-v5";
-    rev = "9d5f6e014c80838ff2b0cca401bcbd518c1e9274";
-    hash = "sha256-bXzJvlhG/IJOu+D1iluJD3wDoiJXWzXYJ+ZUG6xMCeA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uIJcl1WfL96tvJ5QebbqnsP4nQqW7aCp4XYXgfu7CuY=";
   };
 
-  cargoHash = "sha256-nOcwHy+aji1LgR/VBZDRFDgM+b2ScpVE+H3W5HKEM5o=";
-
-  buildFeatures = [ "full" ];
+  cargoHash = "sha256-D7zRkzJwh0jBTUFJhggG7Bc5ixMZ4YLtaqZihEQN6hM=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
@@ -37,4 +34,4 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ max-niederman ];
   };
-}
+})
