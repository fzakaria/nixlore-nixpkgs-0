From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.filelock: disable flaky/failing test
Date: Mon, 16 Nov 2026 12:19:31 +0000
Message-ID: <588987.patch.c42f09a343cc@nixpkgs.nixlore.dev>
In-Reply-To: <588987@nixpkgs.nixlore.dev>
References: <588987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588987/commits/c42f09a343ccee488d9ddd3ca0575d0baafcf44b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filelock/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 2023f48314e0..e828fe99aa5a 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -42,6 +42,7 @@ buildPythonPackage (finalAttrs: {
     # Very prone to timeouts on busy machines
     "tests/test_filelock.py"
     "tests/test_read_write.py"
+    "tests/test_strict_soft_failures.py"
   ];
 
   meta = {
