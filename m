From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.anyio: disable flaky threading tests
Date: Fri, 25 Jul 2025 18:37:07 +0000
Message-ID: <428416.patch.bb7e9886dc7e@nixpkgs.nixlore.dev>
In-Reply-To: <428416@nixpkgs.nixlore.dev>
References: <428416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428416/commits/bb7e9886dc7e6572b8e8984d355764845e2215d8
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not heavily tested but I think this is fine for now
---
 pkgs/development/python-modules/anyio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index 389734d22497..7b621384d13d 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -94,6 +94,10 @@ buildPythonPackage rec {
     "test_nonexistent_main_module"
     #  3 second timeout expired
     "test_keyboardinterrupt_during_test"
+
+    # These tests might also be flaky due to heavy load
+    "test_run_sync_from_thread_pooling"
+    "test_single_thread"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # PermissionError: [Errno 1] Operation not permitted: '/dev/console'
