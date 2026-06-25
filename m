From: "George Macon" <george.macon@gtri.gatech.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/treefmt: enable or-identifier rule
Date: Thu, 25 Jun 2026 04:30:38 +0000
Message-ID: <535137.patch.e8199b175f3c@nixpkgs.nixlore.dev>
In-Reply-To: <535137@nixpkgs.nixlore.dev>
References: <535137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535137/commits/e8199b175f3ce2c92a646d14c74cf27f6604c899
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All remaining unquoted uses of or as an identifier were removed in
PR #475723, so this rule can now be enabled to prevent it from coming
back.

(cherry picked from commit 45e309e3a389d0e0ab83c180852f6396c11cbcdb)
---
 ci/treefmt.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/ci/treefmt.nix b/ci/treefmt.nix
index 2d0a782c7ace..29419056dd77 100644
--- a/ci/treefmt.nix
+++ b/ci/treefmt.nix
@@ -118,8 +118,6 @@
           "--ignore=sema-unused-def-lambda-witharg-arg"
           "--ignore=sema-unused-def-lambda-witharg-formal"
           "--ignore=sema-unused-def-let"
-          # Keep this rule, because we have `lib.or`.
-          "--ignore=or-identifier"
           # TODO: remove after outstanding prelude diagnostics issues are fixed:
           # https://github.com/nix-community/nixd/issues/761
           # https://github.com/nix-community/nixd/issues/762
