From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] losslesscut: replace-out afterPack during build
Date: Sun, 25 Oct 2026 13:36:38 +0000
Message-ID: <578801.patch.bee187604a16@nixpkgs.nixlore.dev>
In-Reply-To: <578801@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801/commits/bee187604a1676ece639e187330426e9ebbddd00
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-code: claude-opus-5.5
---
 pkgs/by-name/lo/losslesscut/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index 520f0f294907..34ba3c4d8a7f 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -63,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postPatch = ''
+    # Disable afterPack during build,
+    # as afterPack expects the upstream ffmpeg bundle.
+    substituteInPlace package.json \
+      --replace-fail '"afterPack": "./script/afterPack.ts",' ""
+
     # Disable update check by making enableUpdateCheck configuration always false
     # * Changge the configuration access.
     #   * Replace default value.
