From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.fs: disable tests relying on the removed pyftpdlib.test
Date: Mon, 15 Sep 2025 03:53:05 +0000
Message-ID: <443053.patch.e39be056e84b@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/e39be056e84b148ecd4068279e294ccc9b297d05
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index 4f55ef6384bf..61ecabf3b925 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -65,6 +65,9 @@ buildPythonPackage rec {
     "tests/test_move.py"
     "tests/test_mirror.py"
     "tests/test_copy.py"
+    # pyftpdlib removed tests from installation in 2.1.0, resulting in
+    #     ModuleNotFoundError: No module named 'pyftpdlib.test'
+    "tests/test_ftpfs.py"
   ];
 
   disabledTests = [
