From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] bonfire: install lib to location expected by rustler
Date: Fri, 07 Aug 2026 02:45:49 +0000
Message-ID: <550073.patch.f51ad7293c79@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/f51ad7293c792a07561c2dca622d3eedb5a012be
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/generic.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index f65cfaf9b1b0..53f379b86d43 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -89,6 +89,10 @@ beamPkgs.mixRelease (
               RUSTLER_BUILD_ALL = "true";
             };
             preBuild = "";
+            # Explanation: `rustPlatform.buildRustPackage`
+            # generates `lib/lib<name>.so`
+            # but `rustler` expects `priv/native/<name>.so`
+            # hence remove the `lib` prefix.
             preConfigure = ''
               mkdir -p priv/native
               for lib in ${finalBeam.passthru.native}/lib/*
@@ -98,7 +102,7 @@ beamPkgs.mixRelease (
                 then
                   dest="''${dest%.dylib}.so"
                 fi
-                ln -s "$lib" "priv/native/$dest"
+                ln -s "$lib" "priv/native/''${dest#lib}"
               done
             '';
             passthru = previousBeam.passthru or { } // {
@@ -405,24 +409,19 @@ beamPkgs.mixRelease (
 
                   config :lumis,
                           Lumis.Native,
-                          skip_compilation?: true,
-                          load_from: {:lumis, "priv/native/liblumis_nif"}
+                          skip_compilation?: true
                   config :decent,
                           Decent.Native,
-                          skip_compilation?: true,
-                          load_from: {:decent, "priv/native/libdecent"}
+                          skip_compilation?: true
                   config :mdex_native,
                           MDExNative.Native,
-                          skip_compilation?: true,
-                          load_from: {:mdex_native, "priv/native/libmdex_native_nif"}
+                          skip_compilation?: true
                   config :mjml,
                           Mjml.Native,
-                          skip_compilation?: true,
-                          load_from: {:mjml, "priv/native/libmjml_nif"}
+                          skip_compilation?: true
                   config :tokenizers,
                           Tokenizers.Native,
-                          skip_compilation?: true,
-                          load_from: {:tokenizers, "priv/native/libex_tokenizers"}
+                          skip_compilation?: true
                   EOF
                 ''
               ]
@@ -870,7 +869,8 @@ beamPkgs.mixRelease (
         '') (lib.attrNames finalAttrs.passthru.yarnOfflineCaches))
 
         # Explanation: same but for yarn-berry assets.
-        # Note that /src is used instead of .src to be sure to have any patch applied.
+        # Note that /src is used instead of .src to be sure to have any patch applied,
+        # to replace `deps/${dep}/` which must be… writable.
         (lib.concatMapStringsSep "\n" (dep: ''
           rm -rf deps/${dep}
           cp --no-preserve=mode -r \
