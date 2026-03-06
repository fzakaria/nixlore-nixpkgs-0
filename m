From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fs: disable a test that fails on some filesystems
Date: Fri, 06 Mar 2026 07:11:46 +0000
Message-ID: <497121.patch.99aa9bec90fd@nixpkgs.nixlore.dev>
In-Reply-To: <497121@nixpkgs.nixlore.dev>
References: <497121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497121/commits/99aa9bec90fd396b19cc72953651c229c30556dd
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index 27f9a6d79850..44715f97f82d 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -68,6 +68,7 @@ buildPythonPackage rec {
     # pyftpdlib removed tests from installation in 2.1.0, resulting in
     #     ModuleNotFoundError: No module named 'pyftpdlib.test'
     "tests/test_ftpfs.py"
+    "tests/test_encoding.py" # fails under zfs normalization=formD
   ];
 
   disabledTests = [
