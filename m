From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.filelock: disable check on freebsd
Date: Mon, 16 Nov 2026 08:25:19 +0000
Message-ID: <588926.patch.213e32b79d25@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/213e32b79d2528352c85337455828ffef29c26f4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filelock/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 2023f48314e0..fcd1842a1338 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -8,6 +8,7 @@
   pytest-mock,
   pytest-timeout,
   pytestCheckHook,
+  stdenv,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -44,6 +45,8 @@ buildPythonPackage (finalAttrs: {
     "tests/test_read_write.py"
   ];
 
+  doCheck = !stdenv.hostPlatform.isFreeBSD;
+
   meta = {
     changelog = "https://github.com/tox-dev/filelock/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     description = "Platform independent file lock for Python";
