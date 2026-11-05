From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] keepassxc: fix build with botan3 3.14
Date: Thu, 05 Nov 2026 08:50:01 +0000
Message-ID: <583520.patch.b52a6bcd3925@nixpkgs.nixlore.dev>
In-Reply-To: <583520@nixpkgs.nixlore.dev>
References: <583520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520/commits/b52a6bcd392584130919a4fb12a3f0a8c8b36481
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Botan 3.14 randomizes ECDSA signatures by default, which breaks the
hardcoded signatures in TestPasskeys. Backport the upstream fix from
develop that verifies the produced signatures against the public key
instead of comparing exact bytes.

Assisted-by: Claude Code (claude-opus-5-5)
Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/ke/keepassxc/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 06daaf5544bb..46baa3b442cd 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   qt6,
 
@@ -65,7 +66,17 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
-  patches = [ ./darwin-remove-macdeployqt.patch ];
+  patches = [
+    ./darwin-remove-macdeployqt.patch
+    # Botan 3.14 randomizes ECDSA signatures by default, which breaks
+    # TestPasskeys' hardcoded signatures; verify the signatures instead.
+    # Backported from develop, remove on next version bump.
+    (fetchpatch2 {
+      name = "botan-3.14-verify-passkey-signatures.patch";
+      url = "https://github.com/keepassxreboot/keepassxc/commit/b111337c25d1ceae829ddfb6c618305f05137ede.patch?full_index=1";
+      hash = "sha256-92vcGxoB++qvZYc/Bkqnn6WykY0ODzTZv+2LHh1vhS4=";
+    })
+  ];
 
   # Upstream develops against a build of PCSC from Xcode.
   # The types are incompatible with nixpkgs pcsclite.
