From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] budgie-user-indicator-redux: Fix build with budgie-desktop 10.10.0
Date: Sun, 11 Jan 2026 04:29:08 +0000
Message-ID: <478923.patch.7ff9b85f91d8@nixpkgs.nixlore.dev>
In-Reply-To: <478923@nixpkgs.nixlore.dev>
References: <478923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478923/commits/7ff9b85f91d8b03f41d82427ac5d802e95e3246e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budgie-user-indicator-redux/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix b/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
index 1da60058ec24..b98c03ccff4d 100644
--- a/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
+++ b/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
@@ -5,6 +5,7 @@
   accountsservice,
   budgie-desktop,
   gtk3,
+  gtk-layer-shell,
   intltool,
   libgee,
   libpeas2,
@@ -39,11 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
     accountsservice
     budgie-desktop
     gtk3
+    gtk-layer-shell
     libgee
     libpeas2
     sassc
   ];
 
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "dependency('budgie-2.0', version: '>= 3')" "dependency('budgie-3.0')"
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
