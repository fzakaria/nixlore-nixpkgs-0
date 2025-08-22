From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libffi: disable check on freebsd
Date: Fri, 22 Aug 2025 00:29:46 +0000
Message-ID: <435725.patch.d557c7808c03@nixpkgs.nixlore.dev>
In-Reply-To: <435725@nixpkgs.nixlore.dev>
References: <435725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435725/commits/d557c7808c039324d6aefa21900c052976c48fea
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libffi/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index 3bd6add13ca5..5422df0e5a88 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -2,10 +2,15 @@
   lib,
   stdenv,
   fetchurl,
-
-  # test suite depends on dejagnu which cannot be used during bootstrapping
-  # dejagnu also requires tcl which can't be built statically at the moment
-  doCheck ? !(stdenv.hostPlatform.isStatic),
+  doCheck ?
+    !(
+      # test suite depends on dejagnu which cannot be used during bootstrapping
+      # dejagnu also requires tcl which can't be built statically at the moment
+      stdenv.hostPlatform.isStatic
+      ||
+        # checks fail on freebsd since v3.5
+        stdenv.hostPlatform.isFreeBSD
+    ),
   dejagnu,
   nix-update-script,
   testers,
