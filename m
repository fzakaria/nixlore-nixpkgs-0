From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "python314Packages.uvloop: skip failing test on aarch64-darwin"
Date: Wed, 24 Dec 2025 13:58:57 +0000
Message-ID: <473859.patch.6b6e76210cb0@nixpkgs.nixlore.dev>
In-Reply-To: <473859@nixpkgs.nixlore.dev>
References: <473859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473859/commits/6b6e76210cb087f20c2adcc34029d12205395f37
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8a5a3e116f333eace2d3f5aa95b7ece338f58783.
It's superfluous now.
---
 pkgs/development/python-modules/uvloop/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 62c447543d61..6354d3b3d49e 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   buildPythonPackage,
-  pythonAtLeast,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   cython,
@@ -82,14 +82,7 @@ buildPythonPackage rec {
     "tests/test_fs_event.py::Test_UV_FS_EVENT_RENAME::test_fs_event_rename"
     # Broken: https://github.com/NixOS/nixpkgs/issues/160904
     "tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost"
-  ]
-  ++
-    lib.optionals
-      (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && pythonAtLeast "3.14")
-      [
-        # https://github.com/MagicStack/uvloop/issues/709
-        "tests/test_process.py::TestAsyncio_AIO_Process::test_cancel_post_init"
-      ];
+  ];
 
   preCheck = ''
     # force using installed/compiled uvloop
