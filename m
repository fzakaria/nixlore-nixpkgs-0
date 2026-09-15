From: "StifflyAnyhow" <tame.lunch7645@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defuddle: prune dev dependencies
Date: Tue, 15 Sep 2026 05:48:25 +0000
Message-ID: <563445.patch.6b90d93cd339@nixpkgs.nixlore.dev>
In-Reply-To: <563445@nixpkgs.nixlore.dev>
References: <563445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563445/commits/6b90d93cd339da68ef2389ca5982bd851ab25b3e
X-GitHub-Login: StifflyAnyhow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/de/defuddle/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/de/defuddle/package.nix b/pkgs/by-name/de/defuddle/package.nix
index f08f4cf26a75..451eb3a25391 100644
--- a/pkgs/by-name/de/defuddle/package.nix
+++ b/pkgs/by-name/de/defuddle/package.nix
@@ -18,10 +18,6 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-BxGIVt2gkNQkWXQyLnPQQAtCNFJKlXmTctKVAxFzjfM=";
 
-  # jsdom is both a peerDependency and devDependency; pruning
-  # devDependencies removes it, but the CLI needs it at runtime.
-  dontNpmPrune = true;
-
   passthru.updateScript = nix-update-script { };
 
   __structuredAttrs = true;
