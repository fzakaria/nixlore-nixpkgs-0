From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hyprwhspr-rs: fix build with system libraries
Date: Wed, 11 Nov 2026 20:48:30 +0000
Message-ID: <586901.patch.d5b006e7d918@nixpkgs.nixlore.dev>
In-Reply-To: <586901@nixpkgs.nixlore.dev>
References: <586901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586901/commits/d5b006e7d918736f66d0e4b0cbe05d6ee66ff765
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprwhspr-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hy/hyprwhspr-rs/package.nix b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
index 2f5f42fa4070..71d4ebe3e5b7 100644
--- a/pkgs/by-name/hy/hyprwhspr-rs/package.nix
+++ b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  oniguruma,
   openssl,
   pkg-config,
   alsa-lib,
@@ -33,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    oniguruma
     openssl
     alsa-lib
     onnxruntime
