From: "Vincent Haupert" <vincent.haupert@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermostLatest: 12.0.2 -> 12.1.0
Date: Sun, 06 Dec 2026 08:16:59 +0000
Message-ID: <598246.patch.d1010b47e39f@nixpkgs.nixlore.dev>
In-Reply-To: <598246@nixpkgs.nixlore.dev>
References: <598246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598246/commits/d1010b47e39fe05d4174f84364581bcc6e66a9e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream pins exact node and npm versions via `engine-strict`:
https://github.com/mattermost/mattermost/pull/38265

(cherry picked from commit 87a21e147a7dd2592c388a53375ab651df74daa4)
---
 pkgs/by-name/ma/mattermost/package.nix       | 2 ++
 pkgs/by-name/ma/mattermostLatest/package.nix | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 6a3958471c3d..c1b5d5ed6cc1 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -268,6 +268,8 @@ buildMattermost rec {
       makeCacheWritable = true;
       forceGitDeps = true;
 
+      # Upstream pins exact node and npm versions
+      npmFlags = [ "--engine-strict=false" ];
       npmRebuildFlags = [ "--ignore-scripts" ];
 
       buildPhase = ''
diff --git a/pkgs/by-name/ma/mattermostLatest/package.nix b/pkgs/by-name/ma/mattermostLatest/package.nix
index 93a638f5deb4..c8cf4d4edf02 100644
--- a/pkgs/by-name/ma/mattermostLatest/package.nix
+++ b/pkgs/by-name/ma/mattermostLatest/package.nix
@@ -15,10 +15,10 @@ mattermost.override (
       # and make sure the version regex is up to date here.
       # Ensure you also check ../mattermost/package.nix for ESR releases.
       regex = "^v(12\\.[0-9]+\\.[0-9]+)$";
-      version = "12.0.2";
-      srcHash = "sha256-4Bp9mTEBSnQ5wQsFlme+EPAxgFAKaSVm8pxbC9B8rXc=";
-      vendorHash = "sha256-wN2n/dwWkvz4R0KH/ElqfjHadCtDhHt8e4xgWTRnC3k=";
-      npmDepsHash = "sha256-hx1vW5dovxidAgxQv1vqkR/tQHLzqs7uMxYbB+6w2g8=";
+      version = "12.1.0";
+      srcHash = "sha256-OrzQsLehJC+T7ZsWKk+gyqpFLQ9vkwbX/+yrCjXQpn4=";
+      vendorHash = "sha256-adQf0Of6jyxJU2cmdir4nWEx2wD3C3KIItqDmB5iStk=";
+      npmDepsHash = "sha256-BoeKbcfxFmEvlpM9U/NEk2LCrP/KaG3aCX9sSDpqH1A=";
       autoUpdate = ./package.nix;
     };
   }
