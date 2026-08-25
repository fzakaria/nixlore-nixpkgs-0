From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mpv: configure fonts that comes with scripts
Date: Tue, 25 Aug 2026 20:33:59 +0000
Message-ID: <556524.patch.579a033e1061@nixpkgs.nixlore.dev>
In-Reply-To: <556524@nixpkgs.nixlore.dev>
References: <556524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556524/commits/579a033e10618622194be7b61aa2864ef03f3dc2
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
index 7d709571efb3..1b7c744d2f1f 100644
--- a/pkgs/by-name/mp/mpv/package.nix
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -3,6 +3,7 @@
   buildEnv,
   lib,
   makeBinaryWrapper,
+  makeFontsConf,
   mpvScripts,
   mpv-unwrapped,
   symlinkJoin,
@@ -15,6 +16,10 @@
   # script that would reside in the script's derivation's
   # `$out/share/mpv/scripts/`.
   #
+  # A script that comes with fonts (e.g. icon font used by OSC replacement)
+  # can provide `passthru.fontDirectories` with a list of dirs.
+  # They will be merged into fontconfig for the wrapper.
+  #
   # A script can optionally also provide `passthru.extraWrapperArgs`
   # attribute.
   scripts ? [ ],
@@ -70,6 +75,24 @@ let
       ":"
       fallbackBinPath
     ]
+    ++ (
+      let
+        fontDirectories = lib.concatMap (script: script.fontDirectories or [ ]) scripts;
+      in
+      lib.optionals (fontDirectories != [ ]) (
+        [
+          "--set"
+          "FONTCONFIG_FILE"
+          (toString (makeFontsConf {
+            inherit fontDirectories;
+          }))
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          "--add-flags"
+          "--osd-font-provider=fontconfig"
+        ]
+      )
+    )
     ++ (lib.lists.flatten (
       map
         # For every script in the `scripts` argument, add the necessary flags to the wrapper
