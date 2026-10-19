From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages/baloo: add patches to prevent Baloo's crash loop
Date: Mon, 19 Oct 2026 11:25:24 +0000
Message-ID: <575961.patch.d0e57bf96011@nixpkgs.nixlore.dev>
In-Reply-To: <575961@nixpkgs.nixlore.dev>
References: <575961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575961/commits/d0e57bf960114120d03a8d81cc25e10fe1a3346b
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/baloo/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/kde/frameworks/baloo/default.nix b/pkgs/kde/frameworks/baloo/default.nix
index dc05d254dfd5..5d1a1be8b396 100644
--- a/pkgs/kde/frameworks/baloo/default.nix
+++ b/pkgs/kde/frameworks/baloo/default.nix
@@ -2,10 +2,26 @@
   mkKdeDerivation,
   qtdeclarative,
   lmdb,
+  fetchpatch2,
 }:
 mkKdeDerivation {
   pname = "baloo";
 
+  # Patches for https://bugs.kde.org/show_bug.cgi?id=524392, both are merged in upstream already
+  # Can be removed with the release of KDE Frameworks > 6.31.0
+  patches = [
+    # https://invent.kde.org/frameworks/baloo/-/merge_requests/331
+    (fetchpatch2 {
+      url = "https://invent.kde.org/frameworks/baloo/-/commit/096b0d3f7166ed2bde0266cfad9f04ca50903090.patch";
+      hash = "sha256-S2zV9nJ007mG0+r9H8X3R2O6VcwddXdwPknlnaaBiDg=";
+    })
+    # https://invent.kde.org/frameworks/baloo/-/merge_requests/334
+    (fetchpatch2 {
+      url = "https://invent.kde.org/frameworks/baloo/-/commit/a5431882c8cb36116907f59c97b0d2d92a7fe543.patch";
+      hash = "sha256-mjTt5M7rtpW8tAgtCWswG/Q0GRIVvbOm+62behSSfkI=";
+    })
+  ];
+
   # kde-systemd-start-condition is not part of baloo
   postPatch = ''
     substituteInPlace src/file/kde-baloo.service.in --replace-fail @KDE_INSTALL_FULL_BINDIR@/kde-systemd-start-condition /run/current-system/sw/bin/kde-systemd-start-condition
