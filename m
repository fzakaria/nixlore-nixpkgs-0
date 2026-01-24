From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mkFont: init builder
Date: Sat, 24 Jan 2026 23:09:25 +0000
Message-ID: <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493/commits/a553f0af7a83ef0532d97fdebd9f8b154843add9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/mkfont/default.nix | 52 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/build-support/mkfont/default.nix

diff --git a/pkgs/build-support/mkfont/default.nix b/pkgs/build-support/mkfont/default.nix
new file mode 100644
index 000000000000..11da19f3c600
--- /dev/null
+++ b/pkgs/build-support/mkfont/default.nix
@@ -0,0 +1,52 @@
+{ lib, stdenvNoCC }:
+
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+  excludeDrvArgNames = [
+    "installWebfonts"
+    "noUnpackFonts"
+  ];
+  extendDrvArgs =
+    finalAttrs:
+    {
+      noUnpackFonts ? false,
+      installWebfonts ? false,
+      ...
+    }@args:
+    {
+      strictDeps = true;
+      __structuredAttrs = true;
+
+      sourceRoot = args.sourceRoot or lib.optionalString (noUnpackFonts || lib.hasAttr "srcs" args) ".";
+
+      unpackCmd = args.unpackCmd or lib.optionalString noUnpackFonts ''
+        filename="$(basename "$(stripHash "$curSrc")")"
+        cp "$curSrc" "./$filename"
+      '';
+
+      outputs = args.outputs or [ "out" ] ++ lib.optionals installWebfonts [ "webfont" ];
+
+      installPhase =
+        args.installPhase or ''
+          runHook preInstall
+
+          # these come up in some source trees, but are never useful to us
+          find -iname __MACOSX -type d -print0 | xargs -0 rm -rf
+
+          find -iname '*.ttf' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/truetype
+          find -iname '*.ttc' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/truetype
+          find -iname '*.otf' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/opentype
+          find -iname '*.svg' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/svg
+          find -iname '*.bdf' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/misc
+          find -iname '*.otb' -print0 | xargs -0 -r install -m644 -D -t $out/share/fonts/misc
+          find -iname '*.psf' -print0 | xargs -0 -r install -m644 -D -t $out/share/consolefonts
+
+          ${lib.optionalString installWebfonts ''
+            find -iname '*.woff' -print0 | xargs -0 -r install -m644 -D -t $webfont/share/fonts/woff
+            find -iname '*.woff2' -print0 | xargs -0 -r install -m644 -D -t $webfont/share/fonts/woff2
+          ''}
+
+          runHook postInstall
+        '';
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a33d745bd105..05dd9056398f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -748,6 +748,8 @@ with pkgs;
 
   mkBinaryCache = callPackage ../build-support/binary-cache { };
 
+  mkFont = callPackage ../build-support/mkfont { };
+
   mkShell = callPackage ../build-support/mkshell { };
   mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
 
