From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.uvloop: disable preexec_fn tests broken by libuv 1.53
Date: Sun, 27 Sep 2026 12:13:54 +0000
Message-ID: <567464.patch.0b5b541673e0@nixpkgs.nixlore.dev>
In-Reply-To: <567464@nixpkgs.nixlore.dev>
References: <567464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567464/commits/0b5b541673e0a630dc6b8709b02f67a6ccb4fac4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uvloop/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index d608690e1b08..9f767f7ec208 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -60,6 +60,9 @@ buildPythonPackage rec {
     # AssertionError: b'' != b'out\n'
     "tests/test_process.py::Test_UV_Process::test_process_streams_redirect"
     "tests/test_process.py::Test_AIO_Process::test_process_streams_redirect"
+    # libuv >= 1.53 spawns via posix_spawn, so preexec_fn never runs in the child
+    "tests/test_process.py::Test_UV_Process::test_process_preexec_fn_1"
+    "tests/test_process.py::Test_UV_Process::test_process_preexec_fn_2"
     # Depends on performance of builder
     "tests/test_base.py::TestBaseUV.test_call_at"
     # Pointless and flaky (at least on darwin, depending on the sandbox perhaps)
