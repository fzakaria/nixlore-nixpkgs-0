From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmake: cmd-interrupt test tries to `SIGINT` make itself, is flaky as a result
Date: Tue, 02 Sep 2025 15:14:43 +0000
Message-ID: <439594.patch.56551e3e23e2@nixpkgs.nixlore.dev>
In-Reply-To: <439594@nixpkgs.nixlore.dev>
References: <439594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439594/commits/56551e3e23e2158e4bd6e79745f793c845cdfd1f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not core to the way that `bmake` is used in Nixpkgs; let's turn it off.

(cherry picked from commit 000aa76a6b854e8e094c4e1fb8641855d50303ca)
---
 pkgs/by-name/bm/bmake/package.nix | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
index c19335332d86..32e7d0d5f459 100644
--- a/pkgs/by-name/bm/bmake/package.nix
+++ b/pkgs/by-name/bm/bmake/package.nix
@@ -53,22 +53,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Disabled tests:
+  # * cmd-interrupt: tries to `SIGINT` make itself, flaky as a result
   # * directive-export{,-gmake}: another failure related to TZ variables
   # * opt-keep-going-indirect: not yet known
-  # * varmod-localtime: musl doesn't support TZDIR and this test relies on
-  #   impure, implicit paths
-  # * interrupt-compat (fails on x86_64-linux building for i686-linux)
-  env.BROKEN_TESTS = lib.concatStringsSep " " (
-    [
-      "directive-export"
-      "directive-export-gmake"
-      "opt-keep-going-indirect"
-      "varmod-localtime"
-    ]
-    ++ lib.optionals stdenv.targetPlatform.is32bit [
-      "interrupt-compat"
-    ]
-  );
+  # * varmod-localtime: musl doesn't support TZDIR and this test relies on impure, implicit paths
+  env.BROKEN_TESTS = lib.concatStringsSep " " [
+    "cmd-interrupt"
+    "directive-export"
+    "directive-export-gmake"
+    "opt-keep-going-indirect"
+    "varmod-localtime"
+  ];
 
   strictDeps = true;
 
