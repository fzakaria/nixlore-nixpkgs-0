From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kwin: backport patch recommended by upstream
Date: Thu, 21 Aug 2025 12:37:16 +0000
Message-ID: <435562.patch.c896cb75afa0@nixpkgs.nixlore.dev>
In-Reply-To: <435562@nixpkgs.nixlore.dev>
References: <435562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435562/commits/c896cb75afa0c89c4c1f7f218d05c0db402584b7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/kwin/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index a7aef2545865..9bd9686130bb 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -1,4 +1,5 @@
 {
+  fetchpatch,
   mkKdeDerivation,
   pkg-config,
   qtquick3d,
@@ -25,6 +26,14 @@ mkKdeDerivation {
     ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
     ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
     ./0001-Lower-CAP_SYS_NICE-from-the-ambient-set.patch
+
+    # Backport fix for very annoying flickering on AMD GPUs
+    # when animating brightness changes.
+    # FIXME: remove in 6.4.5
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/kwin/-/commit/7d36003cb073ed2ad48b2743883db993106c347a.patch";
+      hash = "sha256-x+GVRU1CIne1TsGJsk2+JbWJi/wuDOFiABXuqgDD9bs=";
+    })
   ];
 
   postPatch = ''
