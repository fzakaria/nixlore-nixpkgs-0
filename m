From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] noto-fonts-lgc-plus: migrate overrides to by-name
Date: Sun, 12 Apr 2026 21:44:42 +0000
Message-ID: <509389.patch.89df5c616516@nixpkgs.nixlore.dev>
In-Reply-To: <509389@nixpkgs.nixlore.dev>
References: <509389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509389/commits/89df5c616516e0c68b3bd55738766f40ad6b2261
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/noto-fonts-lgc-plus/package.nix        | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 17 --------------
 2 files changed, 22 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/no/noto-fonts-lgc-plus/package.nix

diff --git a/pkgs/by-name/no/noto-fonts-lgc-plus/package.nix b/pkgs/by-name/no/noto-fonts-lgc-plus/package.nix
new file mode 100644
index 000000000000..d72405157a0f
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-lgc-plus/package.nix
@@ -0,0 +1,22 @@
+{
+  noto-fonts,
+}:
+
+noto-fonts.override {
+  suffix = "-lgc-plus";
+
+  variants = [
+    "Noto Sans"
+    "Noto Serif"
+    "Noto Sans Mono"
+    "Noto Music"
+    "Noto Sans Symbols"
+    "Noto Sans Symbols 2"
+    "Noto Sans Math"
+  ];
+
+  longDescription = ''
+    This package provides the Noto Fonts, but only for latin, greek
+    and cyrillic scripts, as well as some extra fonts.
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccd5f8d4ad4b..03e4969a34ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9051,23 +9051,6 @@ with pkgs;
     static = true;
   };
 
-  noto-fonts-lgc-plus = callPackage ../by-name/no/noto-fonts/package.nix {
-    suffix = "-lgc-plus";
-    variants = [
-      "Noto Sans"
-      "Noto Serif"
-      "Noto Sans Mono"
-      "Noto Music"
-      "Noto Sans Symbols"
-      "Noto Sans Symbols 2"
-      "Noto Sans Math"
-    ];
-    longDescription = ''
-      This package provides the Noto Fonts, but only for latin, greek
-      and cyrillic scripts, as well as some extra fonts.
-    '';
-  };
-
   openmoji-color = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf_colr_0" ]; };
 
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
