From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tests.stdenv: extend the existing `config`
Date: Thu, 19 Feb 2026 16:10:33 +0000
Message-ID: <492152.patch.36e1dea26b2c@nixpkgs.nixlore.dev>
In-Reply-To: <492152@nixpkgs.nixlore.dev>
References: <492152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492152/commits/36e1dea26b2c9d8913290b5c2e9863067295fbbf
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/stdenv/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index 6e628997f0f8..27080839c752 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -5,6 +5,7 @@
   stdenv,
   pkgs,
   lib,
+  config,
   testers,
 }:
 
@@ -20,7 +21,7 @@ let
   # use a early stdenv so when hacking on stdenv this test can be run quickly
   bootStdenv = earlyPkgs.stdenv.__bootPackages.stdenv.__bootPackages.stdenv or earlyPkgs.stdenv;
   pkgsStructured = import pkgs.path {
-    config = {
+    config = config // {
       structuredAttrsByDefault = true;
     };
     inherit (stdenv.hostPlatform) system;
