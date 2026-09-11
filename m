From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir_2_15: Fix compat with gtest 1.18
Date: Fri, 11 Sep 2026 12:54:52 +0000
Message-ID: <562283.patch.6203c3f268bb@nixpkgs.nixlore.dev>
In-Reply-To: <562283@nixpkgs.nixlore.dev>
References: <562283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562283/commits/6203c3f268bb295f7e9ecd1cc9eea0a51df16bd5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 331f839fbf4e..28a2d5f566bf 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -104,6 +104,14 @@ stdenv.mkDerivation (
         tests/unit-tests/CMakeLists.txt \
         tests/mir_test_framework/CMakeLists.txt \
         --replace-fail 'Boost::system' ""
+    ''
+    # Fix ambiguity (int/void*) of nullptr w/ gtest 1.18
+    # https://github.com/canonical/mir/commit/fae4944d3b9f3dc8431efc8aba1c79f677ae1c50
+    # https://github.com/canonical/mir/commit/fc0cac6fd6f8828f05fc4b876990641f2ae71523
+    # One hunk fails to apply
+    + lib.optionalString (lib.strings.versionOlder version "2.29.0") ''
+      substituteInPlace tests/unit-tests/console/test_linux_virtual_terminal.cpp \
+        --replace-fail ', nullptr' ', static_cast<void*>(nullptr)'
     '';
 
     strictDeps = true;
