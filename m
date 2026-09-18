From: "Curious" <Curious@curious.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aerion: disable automatic updates for aerion-creds
Date: Fri, 18 Sep 2026 12:32:29 +0000
Message-ID: <564573.patch.94e9bbf33fb9@nixpkgs.nixlore.dev>
In-Reply-To: <564573@nixpkgs.nixlore.dev>
References: <564573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564573/commits/94e9bbf33fb9842d0237d039b6cb126cc5714e2f
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep aerion-creds tied to the main package updater and disable
standalone automatic updates for aerion-creds.
---
 pkgs/by-name/ae/aerion-creds/package.nix | 1 +
 pkgs/by-name/ae/aerion/update.sh         | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aerion-creds/package.nix b/pkgs/by-name/ae/aerion-creds/package.nix
index 83d0be7f9a1c..1e4936b035c1 100644
--- a/pkgs/by-name/ae/aerion-creds/package.nix
+++ b/pkgs/by-name/ae/aerion-creds/package.nix
@@ -5,6 +5,7 @@
 }:
 
 let
+  # nixpkgs-update: no auto update
   version = "0.3.4";
 
   archMap = {
diff --git a/pkgs/by-name/ae/aerion/update.sh b/pkgs/by-name/ae/aerion/update.sh
index b07f4e73f5ed..6a1ac7ce4b2d 100755
--- a/pkgs/by-name/ae/aerion/update.sh
+++ b/pkgs/by-name/ae/aerion/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix nix-update nix-prefetch-scripts common-updater-scripts
+#!nix-shell -i bash -p nix nix-update common-updater-scripts
 
 set -euo pipefail
 
