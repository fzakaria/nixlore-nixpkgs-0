From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valdi: fix build
Date: Wed, 18 Nov 2026 08:07:00 +0000
Message-ID: <589807.patch.c509904be0c0@nixpkgs.nixlore.dev>
In-Reply-To: <589807@nixpkgs.nixlore.dev>
References: <589807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589807/commits/c509904be0c038352145d3c81f2e3e4b2cac7541
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/va/valdi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/va/valdi/package.nix b/pkgs/by-name/va/valdi/package.nix
index 367f428e089a..75539f468ff6 100644
--- a/pkgs/by-name/va/valdi/package.nix
+++ b/pkgs/by-name/va/valdi/package.nix
@@ -21,6 +21,10 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-UFdWHEdi6VQYLBQ7gmwxcLNRfoHLKwx4l0ANe5lZnZc=";
 
+  # prebuild fails to rerun on its read-only copy since Node 24.22
+  # https://github.com/nodejs/node/commit/d659dd8cd81f6abce2c9b3fd2cd81ea91d2bf07d
+  npmPackFlags = [ "--ignore-scripts" ];
+
   meta = {
     description = "Cross-platform UI framework CLI by Snapchat";
     homepage = "https://github.com/Snapchat/Valdi";
