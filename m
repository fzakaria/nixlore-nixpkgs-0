From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] detect-secrets: fix src hash mismatch
Date: Thu, 03 Dec 2026 15:58:49 +0000
Message-ID: <597097.patch.6fe5771f3874@nixpkgs.nixlore.dev>
In-Reply-To: <597097@nixpkgs.nixlore.dev>
References: <597097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597097/commits/6fe5771f38742dce8688cdaabe37ec2104e812eb
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `leaveDotGit`, which is presumably the cause of the hash
mismatch, as it's very difficult to make the `.git` directory
deterministic.  Instead, run `git init` immediately before running
tests, so the test suite is running in a git repository as it expects.
---
 pkgs/development/python-modules/detect-secrets/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
index 9840805be3c6..6c11ec8c01fc 100644
--- a/pkgs/development/python-modules/detect-secrets/default.nix
+++ b/pkgs/development/python-modules/detect-secrets/default.nix
@@ -26,8 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Yelp";
     repo = "detect-secrets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pNLAZUJhjZ3b01XaltJUJ9O7Blv6/pHQrRvURe7MJ5A=";
-    leaveDotGit = true;
+    hash = "sha256-VSq9x77OAVadPTqTAhxfx5+HKqXQ+ZTENHdoCuYSFdk=";
   };
 
   build-system = [ setuptools ];
@@ -53,6 +52,10 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  preInstallCheck = ''
+    git init
+  '';
+
   disabledTests = [
     # Tests are failing for various reasons. Needs to be adjusted with the next update
     "test_basic"
