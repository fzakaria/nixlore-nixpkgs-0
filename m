From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.fetchgit.withGitConfig: fix evaluation in cross
Date: Thu, 26 Feb 2026 04:13:46 +0000
Message-ID: <494233.patch.b70868f15bf6@nixpkgs.nixlore.dev>
In-Reply-To: <494233@nixpkgs.nixlore.dev>
References: <494233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494233/commits/b70868f15bf6c6e9f4ca259c2231bb443b016f56
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: ad90665682f3 ("tests.fetchgit: pass `system` and the existing `config`")
---
 pkgs/build-support/fetchgit/tests.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index a2f620b4b638..ad7592e111ac 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -241,7 +241,8 @@
   withGitConfig =
     let
       pkgs = import ../../.. {
-        system = stdenv.hostPlatform.system;
+        system = stdenv.buildPlatform.system;
+        crossSystem = stdenv.hostPlatform.system;
         config = config // {
           gitConfig = {
             url."https://github.com".insteadOf = "https://doesntexist.forsure";
