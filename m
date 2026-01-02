From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.torchtune: run only the torchtune tests
Date: Fri, 02 Jan 2026 23:09:55 +0000
Message-ID: <476411.patch.1d1728ee42a2@nixpkgs.nixlore.dev>
In-Reply-To: <476411@nixpkgs.nixlore.dev>
References: <476411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476411/commits/1d1728ee42a284c9f6662086b991d3b43dd3c2d6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression and recipies tests skipped.

(cherry picked from commit 31b3f2a72cb0da09ae3bb793a18e2bf520cdf7c4)
---
 pkgs/development/python-modules/torchtune/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/torchtune/default.nix b/pkgs/development/python-modules/torchtune/default.nix
index d205aa25f51d..df55b169f30c 100644
--- a/pkgs/development/python-modules/torchtune/default.nix
+++ b/pkgs/development/python-modules/torchtune/default.nix
@@ -85,6 +85,9 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  # Exclude `regression` which depends on a specific llama model and `recipies` which are sample code
+  enabledTestPaths = [ "tests/torchtune" ];
+
   disabledTests = [
     # AssertionError (tensors are not equal)
     "test_stop_tokens"
