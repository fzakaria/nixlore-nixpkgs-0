From: "jasonfen" <jasonfen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terminal-space-program: run tests with -short
Date: Wed, 02 Dec 2026 14:28:11 +0000
Message-ID: <596627.patch.2c8bac32895d@nixpkgs.nixlore.dev>
In-Reply-To: <596627@nixpkgs.nixlore.dev>
References: <596627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596627/commits/2c8bac32895ddb9b2ea247ac18fe1b17a6f2356e
X-GitHub-Login: jasonfen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/te/terminal-space-program/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
index 76c28f48847f..e2fd045940ff 100644
--- a/pkgs/by-name/te/terminal-space-program/package.nix
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -25,6 +25,10 @@ buildGoModule (finalAttrs: {
 
   env.CGO_ENABLED = 0;
 
+  # Upstream gates its slow simulation tests behind -short (CI runs them all);
+  # without it internal/sim alone hits Go's 10 min test timeout on Hydra.
+  checkFlags = [ "-short" ];
+
   __darwinAllowLocalNetworking = true; # the server/multiplayer tests need local networking
 
   doInstallCheck = true;
