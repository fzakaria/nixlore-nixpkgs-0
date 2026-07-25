From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volpeon_ink: init
Date: Sat, 25 Jul 2026 19:28:26 +0000
Message-ID: <545719.patch.7fabb102b6c6@nixpkgs.nixlore.dev>
In-Reply-To: <545719@nixpkgs.nixlore.dev>
References: <545719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545719/commits/7fabb102b6c6548054551ce33c3fd87806ae7f74
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the [Volpeon Emojis](https://volpeon.ink/emojis) to
nixpkgs, similar to the already existing `blobs_gg` emoji package.

These emojis are quite popular on the fediverse and include things
like "neocat", "neofox", and many others; hence why the inclusion
into nixpkgs is useful, as it allows for easier integration into
services such as `services.akkoma`.

The package takes a `pleroma.json` meta file taken from:
https://volpeon.ink/emojis/pleroma.json

It then parses it and creates an output for every output defined in the
respective manifest file, allowing for build targets such as
`volpeon_ink.neocat` or `volpeon_ink.neofox`.
---
 pkgs/by-name/vo/volpeon_ink/package.nix  | 87 ++++++++++++++++++++++++
 pkgs/by-name/vo/volpeon_ink/pleroma.json |  1 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/vo/volpeon_ink/package.nix
 create mode 100644 pkgs/by-name/vo/volpeon_ink/pleroma.json

diff --git a/pkgs/by-name/vo/volpeon_ink/package.nix b/pkgs/by-name/vo/volpeon_ink/package.nix
new file mode 100644
index 000000000000..ec29d60fc306
--- /dev/null
+++ b/pkgs/by-name/vo/volpeon_ink/package.nix
@@ -0,0 +1,87 @@
+{
+  fetchurl,
+  lib,
+  stdenvNoCC,
+  unzip,
+  manifestPath ? ./pleroma.json,
+}:
+let
+  # Extract various information from the manifest file.
+  manifestSrcs = lib.mapAttrs (
+    name: value:
+    # We have to use fetchurl instead of fetchzip because we only know the
+    # hash of the .zip archive and not the result.
+    fetchurl {
+      inherit name;
+      url = value."src";
+
+      # Convert the provided SHA-256 to SRI.
+      hash = lib.convertHash {
+        hash = value."src_sha256";
+        toHashFormat = "sri";
+        hashAlgo = "sha256";
+      };
+    }
+  ) (lib.fromJSON (builtins.readFile manifestPath));
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "volpeon_ink";
+  version = "unstable-${lib.substring 0 7 (lib.hashFile "sha256" manifestPath)}";
+  srcs = lib.mapAttrsToList (_: value: value) manifestSrcs;
+
+  nativeBuildInputs = [ unzip ];
+
+  outputs = [ "out" ] ++ (lib.mapAttrsToList (name: _: name) manifestSrcs);
+
+  # Make srcs and outputs available as shell variables.
+  env = {
+    srcPaths = lib.concatStringsSep " " finalAttrs.srcs;
+    outputNames = lib.concatStringsSep " " finalAttrs.outputs;
+  };
+
+  # We need a manual unpack phase because the default unzip basically works
+  # similar to fetchzip's stripRoot=true, which we do not want.
+  # Also, some emojis here have overlapping names, which is avoided by this.
+  unpackPhase = ''
+    runHook preUnpack
+
+    for src in $srcPaths; do
+      unzip $src -d $(stripHash "$src")
+    done
+
+    runHook postUnpack
+  '';
+
+  # Go over every item in outputs and move the respective folder to it.
+  # Also, create symlink to $out, which should accumulate all other
+  # folders as it's immediate children.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    for output in $outputNames; do
+      # Handle "out" in the end.
+      if [[ "$output" == "out" ]]; then
+        continue;
+      fi
+
+      # The latter syntax is a nice hack to obtain the environment variable
+      # with the name of "output".
+      # If $output == "neofox", then ''${!output} == $neofox == <STORE PATH>.
+      mv $output ''${!output}
+      ln -sf ''${!output} $out/$output
+    done
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  meta = {
+    description = "Emojis from volpeon.ink";
+    license = lib.licenses.cc-by-nc-sa-40;
+    homepage = "https://volpeon.ink/emojis";
+    maintainers = with lib.maintainers; [ cve ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/vo/volpeon_ink/pleroma.json b/pkgs/by-name/vo/volpeon_ink/pleroma.json
new file mode 100644
index 000000000000..d6adefa58359
--- /dev/null
+++ b/pkgs/by-name/vo/volpeon_ink/pleroma.json
@@ -0,0 +1 @@
+{"wyv":{"description":"","files":"wyv/pleroma.json","homepage":"https://volpeon.ink/emojis/wyv/","src":"https://strapi.volpeon.ink/uploads/wyv_10ef1cb106.zip","src_sha256":"eb6686c2213b55d1ad0b3f4310599cbee742c46a31b8fdd2a64307324aac4e40","license":"CC-BY-NC-SA-4.0"},"brd":{"description":"","files":"brd/pleroma.json","homepage":"https://volpeon.ink/emojis/brd/","src":"https://strapi.volpeon.ink/uploads/brd_560ac976ea.zip","src_sha256":"4b28780c14ed583185b1a0b2d5e51ad4a42171f2d78be726c8b0ef2a9a7f613b","license":"CC-BY-NC-SA-4.0"},"wlf":{"description":"","files":"wlf/pleroma.json","homepage":"https://volpeon.ink/emojis/wlf/","src":"https://strapi.volpeon.ink/uploads/wlf_6b2776ad62.zip","src_sha256":"e722c99473c3ee881c9de8a7f95dab0ba34e50e94e59c4c4c0731409741f17a4","license":"CC-BY-NC-SA-4.0"},"areon2":{"description":"","files":"areon2/pleroma.json","homepage":"https://volpeon.ink/emojis/areon2/","src":"https://strapi.volpeon.ink/uploads/areon_1da1da8cee.zip","src_sha256":"dc2b5a183a141d875db9eb02d4826aa15f38e1863a71e7e4a77f766f68a02a45","license":"CC-BY-NC-SA-4.0"},"areon":{"description":"","files":"areon/pleroma.json","homepage":"https://volpeon.ink/emojis/areon/","src":"https://strapi.volpeon.ink/uploads/areon_95abc48ae1.zip","src_sha256":"9ab10a5ac69cd738550ab27d0cf8f9014a3c567b36a630f21a4e3a92dcc42b55","license":"CC-BY-NC-SA-4.0"},"drgn":{"description":"","files":"drgn/pleroma.json","homepage":"https://volpeon.ink/emojis/drgn/","src":"https://strapi.volpeon.ink/uploads/drgn_d23daa833a.zip","src_sha256":"16b10c2eb975b7106206766f3ddd4b092c406e086560babf31b73d241252efa2","license":"CC-BY-NC-SA-4.0"},"wvrn":{"description":"","files":"wvrn/pleroma.json","homepage":"https://volpeon.ink/emojis/wvrn/","src":"https://strapi.volpeon.ink/uploads/wvrn_16ac23f779.zip","src_sha256":"052ee76b55944aafbbbac0b99f846ed45b73fffc109d908281c6a7e62b87db53","license":"CC-BY-NC-SA-4.0"},"floof":{"description":"","files":"floof/pleroma.json","homepage":"https://volpeon.ink/emojis/floof/","src":"https://strapi.volpeon.ink/uploads/floof_69c69a0464.zip","src_sha256":"075dadbdcb795788e5ffa1ceb97c24f98f9183b358106b4f7f09523f96ecc9d7","license":"CC-BY-NC-SA-4.0"},"neocat":{"description":"","files":"neocat/pleroma.json","homepage":"https://volpeon.ink/emojis/neocat/","src":"https://strapi.volpeon.ink/uploads/neocat_5359f48261.zip","src_sha256":"3b3439b4aeb92da6da1432bb90cd554dda2121e01ae61a45d6a88f868aa03952","license":"CC-BY-NC-SA-4.0"},"neofox":{"description":"","files":"neofox/pleroma.json","homepage":"https://volpeon.ink/emojis/neofox/","src":"https://strapi.volpeon.ink/uploads/neofox_e17e757433.zip","src_sha256":"26a2803669d6410761ef2ab61ea9ed4e03c32b51136dbd3b0a45ac005457b918","license":"CC-BY-NC-SA-4.0"},"gphn":{"description":"","files":"gphn/pleroma.json","homepage":"https://volpeon.ink/emojis/gphn/","src":"https://strapi.volpeon.ink/uploads/gphn_85e2d8fd0b.zip","src_sha256":"810e5ce897918dd669c17a712276840562b901fc9f725383301175709442372a","license":"CC-BY-NC-SA-4.0"},"raccoon":{"description":"","files":"raccoon/pleroma.json","homepage":"https://volpeon.ink/emojis/raccoon/","src":"https://strapi.volpeon.ink/uploads/raccoon_7f3ba6baa9.zip","src_sha256":"b1986c87e44efcf08abaf2bb818f319e8d3dceb9f2f1a49d50e1c5bfc4434e64","license":"CC-BY-NC-SA-4.0"},"fox":{"description":"","files":"fox/pleroma.json","homepage":"https://volpeon.ink/emojis/fox/","src":"https://strapi.volpeon.ink/uploads/fox_4c013fd166.zip","src_sha256":"2f3e4b5ba1e74c81e7c6095c8d6054e2ed8ff99e502bce363b8ffc448e0682b6","license":"CC-BY-NC-SA-4.0"},"vlpn":{"description":"","files":"vlpn/pleroma.json","homepage":"https://volpeon.ink/emojis/vlpn/","src":"https://strapi.volpeon.ink/uploads/vlpn_04e0d8355d.zip","src_sha256":"da5ce30bbcb30e80a7cf24d1e87afe651b7785cd6f81f76cf3fdaabbe7264154","license":"Apache-2.0"},"blobfox":{"description":"","files":"blobfox/pleroma.json","homepage":"https://volpeon.ink/emojis/blobfox/","src":"https://strapi.volpeon.ink/uploads/blobfox_1703c01b78.zip","src_sha256":"6fe992c847558d795d5bf51025a5b2d9c9f4685fcd01dfd1051a16fcad2fd9b6","license":"Apache-2.0"},"bunhd":{"description":"","files":"bunhd/pleroma.json","homepage":"https://volpeon.ink/emojis/bunhd/","src":"https://strapi.volpeon.ink/uploads/bunhd_cf2a62ba99.zip","src_sha256":"5baad6792a8a032907b16f9045eab4159767aeecedd9e885d1a198e9d0b55459","license":"Apache-2.0"}}
\ No newline at end of file
