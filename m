From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/61] riseup-vpn: workaround build failures
Date: Wed, 25 Feb 2026 15:28:53 +0000
Message-ID: <494069.patch.3c9627c22d33@nixpkgs.nixlore.dev>
In-Reply-To: <494069@nixpkgs.nixlore.dev>
References: <494069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494069/commits/3c9627c22d33be10488828c8c26369388b8e6e1b
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/493601
---
 pkgs/tools/networking/bitmask-vpn/default.nix     | 13 +++++++++++++
 pkgs/tools/networking/bitmask-vpn/fix_paths.patch |  2 +-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
index 4242ac59a666..c2155696a775 100644
--- a/pkgs/tools/networking/bitmask-vpn/default.nix
+++ b/pkgs/tools/networking/bitmask-vpn/default.nix
@@ -125,6 +125,19 @@ buildGoModule rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
 
+  # Workaround qmake looking for lrelease in wrong package
+  # Issue: https://github.com/NixOS/nixpkgs/issues/214765
+  qmakeFlags = [
+    "QT_TOOL.lrelease.binary=${lib.getDev qttools}/bin/lrelease"
+  ];
+
+  preConfigure = ''
+    # Workaround QMAKE being set by qtbase-setup-hook.sh
+    # https://github.com/NixOS/nixpkgs/blob/f6ca41c08b059c0836d6868a4e43be346d8e2a7c/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh#L19
+    # to @qttools@/bin/qmake, which does not exist.
+    unset QMAKE
+  '';
+
   # FIXME: building on Darwin currently fails
   # due to missing debug symbols for Qt,
   # this should be fixable once darwin.apple_sdk >= 10.13
diff --git a/pkgs/tools/networking/bitmask-vpn/fix_paths.patch b/pkgs/tools/networking/bitmask-vpn/fix_paths.patch
index afc444952fbb..87efa3fbaf51 100644
--- a/pkgs/tools/networking/bitmask-vpn/fix_paths.patch
+++ b/pkgs/tools/networking/bitmask-vpn/fix_paths.patch
@@ -10,4 +10,4 @@ index a858a81..ac43f52 100755
 +    sed -i 's|@qtbase@/bin/lrelease|@qttools@/bin/lrelease|g' $QTBUILD/Makefile
  }
 
- function renameOutput {
\ No newline at end of file
+ function renameOutput {
