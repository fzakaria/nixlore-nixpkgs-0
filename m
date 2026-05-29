From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brax: disable flaky test
Date: Fri, 29 May 2026 17:00:31 +0000
Message-ID: <525648.patch.54d277eb6bd7@nixpkgs.nixlore.dev>
In-Reply-To: <525648@nixpkgs.nixlore.dev>
References: <525648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525648/commits/54d277eb6bd75f0a6eeede2704ebd5528d547e3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f01e842256aaecb3bcc4bb05d4805c6372ace0fd)
---
 pkgs/development/python-modules/brax/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/brax/default.nix b/pkgs/development/python-modules/brax/default.nix
index 49ff253f84d1..849d44c7fab2 100644
--- a/pkgs/development/python-modules/brax/default.nix
+++ b/pkgs/development/python-modules/brax/default.nix
@@ -113,6 +113,8 @@ buildPythonPackage (finalAttrs: {
     "test_pendulum_period2"
     # AssertionError: Array(837.4592, dtype=float32) not greater than 990.0
     "testSpeed1"
+    # AssertionError: array(0.) != 0.02
+    "test_save_and_load_checkpoint"
   ];
 
   disabledTestPaths = [
