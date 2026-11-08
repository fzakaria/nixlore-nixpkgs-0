From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ark: use system zstd
Date: Sun, 08 Nov 2026 19:12:44 +0000
Message-ID: <585056.patch.ba9962becc65@nixpkgs.nixlore.dev>
In-Reply-To: <585056@nixpkgs.nixlore.dev>
References: <585056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585056/commits/ba9962becc6552cabb0bf55699f56118861d1135
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ark/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ar/ark/package.nix b/pkgs/by-name/ar/ark/package.nix
index 015bf5ffaf52..0315a156160c 100644
--- a/pkgs/by-name/ar/ark/package.nix
+++ b/pkgs/by-name/ar/ark/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   cmake,
   makeBinaryWrapper,
+  pkg-config,
+  zstd,
   R,
 }:
 
@@ -26,8 +28,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     cmake
     makeBinaryWrapper
+    pkg-config
   ];
 
+  buildInputs = [ zstd ];
+
   # Only build the `ark` binary, not the whole workspace's test/dev crates.
   cargoBuildFlags = [
     "--package"
