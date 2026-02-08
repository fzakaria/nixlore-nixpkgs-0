From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clearly-u: rename from clearlyU
Date: Sun, 08 Feb 2026 12:04:02 +0000
Message-ID: <488305.patch.67d6bfb94c29@nixpkgs.nixlore.dev>
In-Reply-To: <488305@nixpkgs.nixlore.dev>
References: <488305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488305/commits/67d6bfb94c293d3f514f277bb519a6b2e516f704
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/cl/clearly-u/package.nix | 45 +++++++++++++++++++++++++++
 pkgs/by-name/cl/clearlyU/package.nix  | 45 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 3 files changed, 46 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/cl/clearly-u/package.nix
 delete mode 100644 pkgs/by-name/cl/clearlyU/package.nix

diff --git a/pkgs/by-name/cl/clearly-u/package.nix b/pkgs/by-name/cl/clearly-u/package.nix
new file mode 100644
index 000000000000..c7d5e9dbe1cb
--- /dev/null
+++ b/pkgs/by-name/cl/clearly-u/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  mkfontscale,
+  fonttosfnt,
+  libfaketime,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clearly-u";
+  version = "12-1.9";
+
+  src = fetchurl {
+    url = "https://www.math.nmsu.edu/~mleisher/Software/cu/cu${finalAttrs.version}.tgz";
+    sha256 = "1xn14jbv3m1khy7ydvad9ydkn7yygdbhjy9wm1v000jzjwr3lv21";
+  };
+
+  nativeBuildInputs = [
+    fonttosfnt
+    mkfontscale
+    libfaketime
+  ];
+
+  buildPhase = ''
+    # convert bdf fonts to otb
+    for i in *.bdf; do
+      name=$(basename "$i" .bdf)
+      faketime -f "1970-01-01 00:00:01" fonttosfnt -g 2 -m 2 -v -o "$name.otb" "$i"
+    done
+  '';
+
+  installPhase = ''
+    # install otb and bdf fonts
+    fontDir="$out/share/fonts"
+    install -m 644 -D *.bdf *.otb -t "$fontDir"
+    mkfontdir "$fontDir"
+  '';
+
+  meta = {
+    description = "Unicode font";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.raskin ];
+  };
+})
diff --git a/pkgs/by-name/cl/clearlyU/package.nix b/pkgs/by-name/cl/clearlyU/package.nix
deleted file mode 100644
index 5d7424dd294e..000000000000
--- a/pkgs/by-name/cl/clearlyU/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  mkfontscale,
-  fonttosfnt,
-  libfaketime,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "clearlyU";
-  version = "12-1.9";
-
-  src = fetchurl {
-    url = "https://www.math.nmsu.edu/~mleisher/Software/cu/cu${finalAttrs.version}.tgz";
-    sha256 = "1xn14jbv3m1khy7ydvad9ydkn7yygdbhjy9wm1v000jzjwr3lv21";
-  };
-
-  nativeBuildInputs = [
-    fonttosfnt
-    mkfontscale
-    libfaketime
-  ];
-
-  buildPhase = ''
-    # convert bdf fonts to otb
-    for i in *.bdf; do
-      name=$(basename "$i" .bdf)
-      faketime -f "1970-01-01 00:00:01" fonttosfnt -g 2 -m 2 -v -o "$name.otb" "$i"
-    done
-  '';
-
-  installPhase = ''
-    # install otb and bdf fonts
-    fontDir="$out/share/fonts"
-    install -m 644 -D *.bdf *.otb -t "$fontDir"
-    mkfontdir "$fontDir"
-  '';
-
-  meta = {
-    description = "Unicode font";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.raskin ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..3e5f183aaf70 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -478,6 +478,7 @@ mapAliases {
   clang_17 = throw "clang_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   clashmi = throw "'clashmi' has been removed, as it is unmaintained in nixpkgs"; # Added 2026-01-31
   clasp = throw "'clasp' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
+  clearlyU = clearly-u; # Added 2026-02-08
   cli-visualizer = throw "'cli-visualizer' has been removed as the upstream repository is gone"; # Added 2025-06-05
   clima = throw "'clima' has been removed, as it has been unmaintained upstream since December 2024, use glow instead"; # Added 2026-01-01
   clipbuzz = throw "clipbuzz has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
