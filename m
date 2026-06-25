From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] glycin-loaders: don't install thumbnailer files
Date: Thu, 25 Jun 2026 12:40:08 +0000
Message-ID: <535267.patch.3cb4c47bf6a9@nixpkgs.nixlore.dev>
In-Reply-To: <535267@nixpkgs.nixlore.dev>
References: <535267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535267/commits/3cb4c47bf6a9506b69551a0fddf30a7c412ebf6c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are now provided by glycin-thumbnailer.

(cherry picked from commit 53716654ff45801d54f2a0dda702022e6e993ed5)
---
 pkgs/by-name/gl/glycin-loaders/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index 8d1998e1c3b4..5d3c419ee496 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -103,6 +103,11 @@ stdenv.mkDerivation (finalAttrs: {
     export XDG_CACHE_HOME=$(mktemp -d)
   '';
 
+  # Thumbnailer files are provided by glycin-thumbnailer
+  postInstall = ''
+    rm -r $out/share/thumbnailers
+  '';
+
   env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
 
   passthru = {
