From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontforge-gtk: add missing dependency
Date: Thu, 13 Nov 2025 17:57:55 +0000
Message-ID: <461317.patch.2a56d82810dd@nixpkgs.nixlore.dev>
In-Reply-To: <461317@nixpkgs.nixlore.dev>
References: <461317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461317/commits/2a56d82810ddac28b4d6b09848e90d41372a8758
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontforge/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 610d0cc8771b..d929d95d6ea4 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -23,6 +23,7 @@
   libspiro,
   withGTK ? false,
   gtk3,
+  gtkmm3,
   withGUI ? withGTK,
   withPython ? true,
   withExtras ? true,
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withSpiro [ libspiro ]
   ++ lib.optionals withGUI [
     gtk3
+    gtkmm3
     cairo
     pango
   ];
