From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sqlite: disable asan/ubsan on musl
Date: Tue, 29 Sep 2026 03:32:31 +0000
Message-ID: <568102.patch.5d3f2904b398@nixpkgs.nixlore.dev>
In-Reply-To: <568102@nixpkgs.nixlore.dev>
References: <568102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568102/commits/5d3f2904b398f98cba53219f79fac960857f644a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e40293aa1b4f0ade83b8fe0011cd1897d6b1021)
---
 pkgs/development/libraries/sqlite/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 7f4becd3b158..278640d6168c 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -192,8 +192,15 @@ stdenv.mkDerivation (finalAttrs: {
   # SQLite’s tests are unreliable on Darwin. Sometimes they run successfully, but often they do not.
   # The tests are only defined for Darwin, Linux, Windows, and OpenBSD, not any other unix-like OS.
   doCheck = stdenv.hostPlatform.isLinux;
-  # When tcl is not available, only run test targets that don't need it.
-  checkTarget = lib.optionalString stdenv.hostPlatform.isStatic "fuzztest sourcetest";
+  checkTarget =
+    if stdenv.hostPlatform.isStatic then
+      # When tcl is not available, only run test targets that don't need it.
+      "fuzztest sourcetest"
+    else if stdenv.hostPlatform.isMusl then
+      # no multi-build => no asan/ubsan fuzzcheck
+      "tcltest fuzztest sourcetest"
+    else
+      "";
 
   passthru = {
     tests = {
