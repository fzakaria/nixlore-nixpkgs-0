From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anyio: Disable test_keyboard_interrupt_does_not_resume_test
Date: Sun, 26 Jul 2026 14:09:51 +0000
Message-ID: <545960.patch.67073b57ac26@nixpkgs.nixlore.dev>
In-Reply-To: <545960@nixpkgs.nixlore.dev>
References: <545960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545960/commits/67073b57ac26a416b100adaf17fde2a412da9d8f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Times out when run on a 21yo machine.
---
 pkgs/development/python-modules/anyio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index 278a5e4de9b4..616b07091526 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -92,6 +92,8 @@ buildPythonPackage rec {
     #  3 second timeout expired
     "test_keyboardinterrupt_during_test"
     "test_dynamic_async_fixture_access_does_not_hang"
+    # 5 second timeout expires on weak hardware
+    "test_keyboard_interrupt_does_not_resume_test"
     # racy with high thread count, see https://github.com/NixOS/nixpkgs/issues/448125
     "test_multiple_threads"
 
