From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tests.fetchgit: pass `system` and the existing `config`
Date: Thu, 19 Feb 2026 16:10:32 +0000
Message-ID: <492152.patch.ad90665682f3@nixpkgs.nixlore.dev>
In-Reply-To: <492152@nixpkgs.nixlore.dev>
References: <492152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492152/commits/ad90665682f3ab433ec633390386700b9a1a1337
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/tests.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index 3fab7442ef25..a2f620b4b638 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -1,4 +1,6 @@
 {
+  stdenv,
+  config,
   runCommand,
   testers,
   fetchgit,
@@ -239,8 +241,11 @@
   withGitConfig =
     let
       pkgs = import ../../.. {
-        config.gitConfig = {
-          url."https://github.com".insteadOf = "https://doesntexist.forsure";
+        system = stdenv.hostPlatform.system;
+        config = config // {
+          gitConfig = {
+            url."https://github.com".insteadOf = "https://doesntexist.forsure";
+          };
         };
       };
     in
