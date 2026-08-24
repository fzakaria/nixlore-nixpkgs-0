From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cross-seed: fix better_sqlite3 crash
Date: Mon, 24 Aug 2026 19:11:02 +0000
Message-ID: <556163.patch.4c9beaa45292@nixpkgs.nixlore.dev>
In-Reply-To: <556163@nixpkgs.nixlore.dev>
References: <556163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556163/commits/4c9beaa452924996a3e4f650a03c410baba3e2a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f806455e43330571d36523d1960de117c6c2a763)
---
 pkgs/by-name/cr/cross-seed/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cross-seed/package.nix b/pkgs/by-name/cr/cross-seed/package.nix
index d6410dc29279..eedd36cb3765 100644
--- a/pkgs/by-name/cr/cross-seed/package.nix
+++ b/pkgs/by-name/cr/cross-seed/package.nix
@@ -4,9 +4,11 @@
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
+  nodejs_22,
 }:
 
-buildNpmPackage rec {
+# Override can be removed once cross-seed v7 releases
+buildNpmPackage.override { nodejs = nodejs_22; } rec {
   pname = "cross-seed";
   version = "6.13.7";
 
