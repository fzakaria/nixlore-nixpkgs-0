From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tests.cross: extend the existing `config`
Date: Thu, 19 Feb 2026 16:10:34 +0000
Message-ID: <492152.patch.c3ea9587faf4@nixpkgs.nixlore.dev>
In-Reply-To: <492152@nixpkgs.nixlore.dev>
References: <492152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492152/commits/c3ea9587faf43217a5db1ca9bcb4ac8ed5a8e18b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cross/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index 35a16c146e67..e26f375ac5c9 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -1,4 +1,8 @@
-{ pkgs, lib }:
+{
+  pkgs,
+  config,
+  lib,
+}:
 
 let
 
@@ -78,6 +82,7 @@ let
           crossPkgs = import pkgs.path {
             localSystem = { inherit (pkgs.stdenv.hostPlatform) config; };
             crossSystem = crossSystemFun system;
+            inherit config;
           };
 
           emulator = crossPkgs.stdenv.hostPlatform.emulator pkgs;
