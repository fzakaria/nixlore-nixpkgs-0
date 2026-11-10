From: "tijove" <178484803+tijove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonup-rs: use system aws-lc, zstd
Date: Tue, 10 Nov 2026 14:13:02 +0000
Message-ID: <586109.patch.ca5fa5186579@nixpkgs.nixlore.dev>
In-Reply-To: <586109@nixpkgs.nixlore.dev>
References: <586109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586109/commits/ca5fa5186579c5ee8d320f401466d6d2bc52c178
X-GitHub-Login: tijove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aws-lc-sys and zstd-sys now look for the system libraries, so the build
fails without them. See #570938 and #570944.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/protonup-rs/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
index 2488155cf88e..be59d79fb130 100644
--- a/pkgs/by-name/pr/protonup-rs/package.nix
+++ b/pkgs/by-name/pr/protonup-rs/package.nix
@@ -2,6 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,6 +22,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-j4eWSQUIsH4E45NgMLIWA+IpyBLh3IJwLoXIr8wSEaY=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
   checkFlags = [
     # Requires internet access
     "--skip=downloads::tests"
