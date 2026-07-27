From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_{21,25,27,29,30,31}: fix 32-bit build
Date: Mon, 27 Jul 2026 23:12:02 +0000
Message-ID: <546475.patch.df5bbfcf4ebd@nixpkgs.nixlore.dev>
In-Reply-To: <546475@nixpkgs.nixlore.dev>
References: <546475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546475/commits/df5bbfcf4ebdfe39f423b0777d4b45092d205b3d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 412579fa0cb95f1e6e6fc32d67808f705d6b807f)
---
 pkgs/development/libraries/protobuf/generic.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 91e6bc878b01..29e4988bf52d 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -89,6 +89,14 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace src/google/protobuf/testing/googletest.cc \
         --replace-fail 'tmpnam(b)' '"'$TMPDIR'/foo"'
     ''
+    # Adapt https://github.com/protocolbuffers/protobuf/pull/22412 for various
+    # older versions. sed -z spans newlines, so this can capture and replace
+    # the full multiline #if macro.
+    + lib.optionalString (lib.versionOlder version "32") ''
+      sed -zi 's/\(#if \w*(clang::musttail)\)[^\n]*\(\\\n[^\n]*\)*/'\
+      '\1 \&\& (defined(__aarch64__) || defined(__x86_64__) || defined(_M_X64))/' \
+        src/google/protobuf/port_def.inc
+    ''
     # Keep the sentinel macro non-retained for GCC 15+ to match generated
     # extension objects in linker arrays and avoid section type conflicts.
     + lib.optionalString (lib.versionAtLeast version "34") ''
