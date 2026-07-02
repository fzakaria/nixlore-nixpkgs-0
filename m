From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/ci: use docPkgs from ci keeps local and ci render output the same
Date: Thu, 02 Jul 2026 13:13:02 +0000
Message-ID: <537797.patch.8170855e2bd8@nixpkgs.nixlore.dev>
In-Reply-To: <537797@nixpkgs.nixlore.dev>
References: <537797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537797/commits/8170855e2bd85a159a22f01afc6d2d7d5b2804f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 645286a70f3e34ea1993094f1ad36a4dfde85ed7)
---
 ci/default.nix  | 2 +-
 doc/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/default.nix b/ci/default.nix
index eb7b45e4bbb5..6aa80f977901 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -51,7 +51,7 @@ let
 
 in
 rec {
-  inherit pkgs fmt;
+  inherit pkgs docPkgs fmt;
   codeownersValidator = pkgs.callPackage ./codeowners-validator { };
 
   # FIXME(lf-): it might be useful to test other Nix implementations
diff --git a/doc/default.nix b/doc/default.nix
index 7e2d0df152cc..d77e3c616a5b 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,5 +1,5 @@
 {
-  pkgs ? (import ../ci { }).pkgs,
+  pkgs ? (import ../ci { }).docPkgs,
   nixpkgs ? { },
 }:
 
