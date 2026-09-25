From: "Stig Brautaset" <stig@circleci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circleci-cli: use buildGo127Module
Date: Fri, 25 Sep 2026 14:00:20 +0000
Message-ID: <566859.patch.d0cb4ec4a214@nixpkgs.nixlore.dev>
In-Reply-To: <566859@nixpkgs.nixlore.dev>
References: <566859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566859/commits/d0cb4ec4a21478c958154bc4f6d9fb275ea4a1a9
X-GitHub-Login: stig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bumped its minimum Go requirement to 1.27.1, breaking
nixpkgs-update bot builds since 1.0.50068.

Assisted-by: ECA (anthropic/claude-sonnet-4-5)
---
 pkgs/by-name/ci/circleci-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index b2e563b551ec..d3b9e81d6d89 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -2,13 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo127Module,
   buildPackages,
   installShellFiles,
   writableTmpDirAsHomeHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "circleci-cli";
   version = "1.0.48571";
 
