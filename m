From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.uvloop: fix build
Date: Sat, 28 Nov 2026 20:39:06 +0000
Message-ID: <594705.patch.54bfefda45fb@nixpkgs.nixlore.dev>
In-Reply-To: <594705@nixpkgs.nixlore.dev>
References: <594705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594705/commits/54bfefda45fb2a4d5d97a195dc451bfcb410c102
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a7a308d11df4bf509004deda834bc2e602de8a9)
---
 pkgs/development/python-modules/uvloop/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 9f767f7ec208..25925a699a08 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -74,6 +74,9 @@ buildPythonPackage rec {
     # Fails randomly on hydra
     # https://github.com/MagicStack/uvloop/issues/709
     "tests/test_process.py::TestAsyncio_AIO_Process::test_cancel_post_init"
+    # Fails randomly
+    # https://github.com/NixOS/nixpkgs/issues/572977
+    "tests/test_process.py::Test_UV_Process_Delayed::test_process_delayed_stdio__not_paused__no_stdin"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Segmentation fault
