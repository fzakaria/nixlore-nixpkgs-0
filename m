From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qalculate-gtk: patching menubar integration
Date: Wed, 22 Apr 2026 22:00:49 +0000
Message-ID: <512556.patch.78c4f6f8b7ad@nixpkgs.nixlore.dev>
In-Reply-To: <512556@nixpkgs.nixlore.dev>
References: <512556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512556/commits/78c4f6f8b7ade4ff4e80f5248530fe98304895cb
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until 705 gets merged
---
 pkgs/by-name/qa/qalculate-gtk/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
index cbbe1ae1cfd8..5337e5bbb0cc 100644
--- a/pkgs/by-name/qa/qalculate-gtk/package.nix
+++ b/pkgs/by-name/qa/qalculate-gtk/package.nix
@@ -24,6 +24,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "format" ];
 
+  # TODO: Remove these patches when updating to 5.11 (See https://github.com/Qalculate/qalculate-gtk/pull/705)
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail 'AM_CONDITIONAL(PLATFORM_MACOS, test "$build_macos" = "yes")' \
+                     'AM_CONDITIONAL(PLATFORM_MACOS, test "$build_mac" = "yes")'
+
+    substituteInPlace src/Makefile.am \
+      --replace-fail '$(GTK_MAC_CFLAGS)' '@GTK_MAC_CFLAGS@' \
+      --replace-fail '$(GTK_MAC_LIBS)' '@GTK_MAC_LIBS@'
+  '';
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
