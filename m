From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lxgw-fonts: init
Date: Thu, 18 Dec 2025 03:55:23 +0000
Message-ID: <471872.patch.52d99df64f3e@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872/commits/52d99df64f3eacb3a17a7d0f8f1288ddb38bc5a7
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/lxgw-fonts/default.nix        |  69 ++++++
 pkgs/data/fonts/lxgw-fonts/others/default.nix | 154 ++++++++++++
 .../data/fonts/lxgw-fonts/others/sources.json | 130 ++++++++++
 pkgs/data/fonts/lxgw-fonts/others/update.sh   |  83 +++++++
 .../lxgw-fonts/wenkai-series/default.nix      | 227 ++++++++++++++++++
 .../lxgw-fonts/wenkai-series/sources.json     | 221 +++++++++++++++++
 .../fonts/lxgw-fonts/wenkai-series/update.sh  |  34 +++
 .../fonts/lxgw-fonts/xizhi-series/default.nix |  97 ++++++++
 .../lxgw-fonts/xizhi-series/sources.json      |  84 +++++++
 .../fonts/lxgw-fonts/xizhi-series/update.sh   |  52 ++++
 pkgs/top-level/all-packages.nix               |   2 +
 11 files changed, 1153 insertions(+)
 create mode 100644 pkgs/data/fonts/lxgw-fonts/default.nix
 create mode 100644 pkgs/data/fonts/lxgw-fonts/others/default.nix
 create mode 100644 pkgs/data/fonts/lxgw-fonts/others/sources.json
 create mode 100755 pkgs/data/fonts/lxgw-fonts/others/update.sh
 create mode 100644 pkgs/data/fonts/lxgw-fonts/wenkai-series/default.nix
 create mode 100644 pkgs/data/fonts/lxgw-fonts/wenkai-series/sources.json
 create mode 100755 pkgs/data/fonts/lxgw-fonts/wenkai-series/update.sh
 create mode 100644 pkgs/data/fonts/lxgw-fonts/xizhi-series/default.nix
 create mode 100644 pkgs/data/fonts/lxgw-fonts/xizhi-series/sources.json
 create mode 100755 pkgs/data/fonts/lxgw-fonts/xizhi-series/update.sh

diff --git a/pkgs/data/fonts/lxgw-fonts/default.nix b/pkgs/data/fonts/lxgw-fonts/default.nix
new file mode 100644
index 000000000000..8def48797854
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  callPackage,
+  stdenvNoCC,
+  installFonts,
+}:
+
+let
+  root = ./.;
+
+  mkLxgwFont =
+    args@{
+      name,
+      fontName,
+      repoName,
+      suffix ? "ttf",
+      ...
+    }:
+    stdenvNoCC.mkDerivation (
+      {
+        pname = "lxgw-${name}";
+
+        dontUnpack = suffix == "ttf";
+        dontPatch = true;
+        dontConfigure = true;
+        dontBuild = true;
+        dontFixup = true;
+
+        nativeBuildInputs = [ installFonts ] ++ (args.nativeBuildInputs or [ ]);
+
+        dontInstallFonts = true;
+
+        # installFont does not support single font file
+        installPhase = ''
+          runHook preInstall
+          ${
+            if suffix == "ttf" then
+              "install -Dm644 $src $out/share/fonts/truetype/${fontName}.ttf"
+            else
+              "installFont ttf $out/share/fonts/truetype/${fontName}"
+          }
+          runHook postInstall
+        '';
+
+        meta = {
+          homepage = "https://github.com/lxgw/${repoName}";
+          platforms = lib.platforms.all;
+          maintainers = with lib.maintainers; [ chillcicada ];
+        }
+        // (args.meta or { });
+      }
+      // (removeAttrs args [
+        "name"
+        "suffix"
+        "fontName"
+        "repoName"
+      ])
+    );
+
+  call = name: callPackage (root + "/${name}") { inherit mkLxgwFont; };
+in
+
+builtins.foldl' (acc: name: acc // (call name)) { } (
+  lib.pipe root [
+    builtins.readDir
+    (lib.filterAttrs (_: type: type == "directory"))
+    builtins.attrNames
+  ]
+)
diff --git a/pkgs/data/fonts/lxgw-fonts/others/default.nix b/pkgs/data/fonts/lxgw-fonts/others/default.nix
new file mode 100644
index 000000000000..e2b5f89aa73e
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/others/default.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  mkLxgwFont,
+  fetchurl,
+  p7zip,
+}:
+
+let
+  srcs = lib.importJSON ./sources.json;
+
+  fonts = {
+    pengli-wenkai = {
+      fontName = "PengliWenKai-Regular";
+      repoName = "Pengli";
+      meta.description = "Open-source Chinese font derived from LXGW WenKai font based on GB/Z 40637-2021 Standard";
+    };
+    zhenkai-gb = {
+      fontName = "LXGWZhenKaiGB-Regular";
+      repoName = "LxgwZhenKai";
+      meta.description = "LXGW WenKai font bold derivative open-source Simplified Chinese font";
+    };
+    zhenkai-slab-gb = {
+      fontName = "LXGWZhenKaiSlabGB-Regular";
+      repoName = "LxgwZhenKai";
+      meta.description = "LXGW WenKai font bold derivative open-source Simplified Chinese font (slab)";
+    };
+    zhenkai-gbk = {
+      fontName = "ZhenKai_GBK-Regular";
+      repoName = "LxgwZhenKai";
+      meta.description = "LXGW WenKai font bold derivative open-source Simplified Chinese font (GBK)";
+    };
+    xiaolai = {
+      fontName = "Xiaolai-Regular";
+      repoName = "kose-font";
+      meta.description = "Open-source Chinese Font derived from SetoFont";
+    };
+    xiaolai-mono = {
+      fontName = "XiaolaiMono-Regular";
+      repoName = "kose-font";
+      meta.description = "Open-source Chinese Font derived from SetoFont";
+    };
+    yozai = {
+      fontName = "Yozai-Regular";
+      repoName = "yozai-font";
+      meta.description = "Open-source Chinese font derived from Y.OzFont";
+    };
+    yozai-light = {
+      fontName = "Yozai-Light";
+      repoName = "yozai-font";
+      meta.description = "Open-source Chinese font derived from Y.OzFont";
+    };
+    yozai-medium = {
+      fontName = "Yozai-Medium";
+      repoName = "yozai-font";
+      meta.description = "Open-source Chinese font derived from Y.OzFont";
+    };
+    bright = {
+      fontName = "LXGWBright";
+      repoName = "LxgwBright";
+      suffix = "7z";
+      meta.description = "LXGW WenKai font merged with Ysabeau font";
+    };
+    bright-gb = {
+      fontName = "LXGWBrightGB";
+      repoName = "LxgwBright";
+      suffix = "7z";
+      meta.description = "LXGW WenKai font merged with Ysabeau font (GB Edition)";
+    };
+    bright-tc = {
+      fontName = "LXGWBrightTC";
+      repoName = "LxgwBright";
+      suffix = "7z";
+      meta.description = "LXGW WenKai font merged with Ysabeau font (TC Edition)";
+    };
+    bright-code = {
+      fontName = "LxgwBrightCode";
+      repoName = "LxgwBright-Code";
+      suffix = "7z";
+      meta.description = "LXGW WenKai font merged with Monaspace Argon font";
+    };
+    bright-code-gb = {
+      fontName = "LxgwBrightCodeGB";
+      repoName = "LxgwBright-Code";
+      suffix = "7z";
+      meta.description = "LXGW WenKai font merged with Monaspace Argon font (GB Edition)";
+    };
+    bright-code-tc = {
+      fontName = "LxgwBrightCodeTC";
+      repoName = "LxgwBright-Code";
+      suffix = "7z";
+      meta.description = "LXGW WenKai font merged with Monaspace Argon font (TC Edition)";
+    };
+    bright-code-nf = {
+      fontName = "LxgwBrightCodeNF";
+      repoName = "LxgwBright-Code";
+      suffix = "7z";
+      meta.description = "LXGW WenKai font merged with Monaspace Argon font (Nerd Font Edition)";
+    };
+    bright-code-nf-gb = {
+      fontName = "LxgwBrightCodeNFGB";
+      repoName = "LxgwBright-Code";
+      suffix = "7z";
+      meta.description = "LXGW WenKai font merged with Monaspace Argon font (Nerd Font Edition, GB Edition)";
+    };
+    bright-code-nf-tc = {
+      fontName = "LxgwBrightCodeNFTC";
+      repoName = "LxgwBright-Code";
+      suffix = "7z";
+      meta.description = "LXGW WenKai font merged with Monaspace Argon font (Nerd Font Edition, TC Edition)";
+    };
+    fusionkai = {
+      fontName = "FusionKai";
+      repoName = "FusionKai";
+      suffix = "tar.gz";
+      meta.description = "Open-source Chinese font derived from LXGW WenKai, iansui and Klee One";
+    };
+    fusionkai-jp = {
+      fontName = "FusionKaiJ-Regular";
+      repoName = "FusionKai";
+      meta.description = "Open-source Chinese font derived from LXGW WenKai TC and Klee One (JP Priority)";
+    };
+    fusionkai-tc = {
+      fontName = "FusionKaiT-Regular";
+      repoName = "FusionKai";
+      meta.description = "Open-source Chinese font derived from LXGW WenKai GB and iansui (TC Priority)";
+    };
+    marker-gothic = {
+      fontName = "LXGWMarkerGothic-Regular";
+      repoName = "LxgwMarkerGothic";
+      meta.description = "Open-source Chinese font derived from Tanugo";
+    };
+  };
+in
+
+lib.mapAttrs (
+  name:
+  args@{
+    fontName,
+    repoName,
+    suffix ? "ttf",
+    ...
+  }:
+  mkLxgwFont (
+    {
+      inherit name fontName repoName;
+      version = lib.removePrefix "v" srcs.${repoName}.version;
+      src = fetchurl srcs.${repoName}.sources.${fontName};
+      nativeBuildInputs = lib.optionals (suffix == "7z") [ p7zip ];
+      meta.license = lib.licenses.ofl;
+      passthru.updateScript = ./update.sh;
+    }
+    // args
+  )
+) fonts
diff --git a/pkgs/data/fonts/lxgw-fonts/others/sources.json b/pkgs/data/fonts/lxgw-fonts/others/sources.json
new file mode 100644
index 000000000000..bb7997e1a752
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/others/sources.json
@@ -0,0 +1,130 @@
+{
+  "Pengli": {
+    "version": "v1.033",
+    "sources": {
+      "PengliWenKai-Regular": {
+        "url": "https://github.com/lxgw/Pengli/releases/download/v1.033/PengliWenKai-Regular.ttf",
+        "sha256": "4ef70f5ba372d2da3a6767302cca516768f8c75c5c0a9b3e455216f3a8156edc"
+      }
+    }
+  },
+  "LxgwZhenKai": {
+    "version": "v0.825",
+    "sources": {
+      "LXGWZhenKaiGB-Regular": {
+        "url": "https://github.com/lxgw/LxgwZhenKai/releases/download/v0.825/LXGWZhenKaiGB-Regular.ttf",
+        "sha256": "40876902a7ce25268ab710ad8fe6e2b63bc002aa4b68d22fd45fc1243726ced5"
+      },
+      "LXGWZhenKaiSlabGB-Regular": {
+        "url": "https://github.com/lxgw/LxgwZhenKai/releases/download/v0.825/LXGWZhenKaiSlabGB-Regular.ttf",
+        "sha256": "086fa66af57b7a0d7a007067097cd1ac27eb8b8db810fb83ac3de620be1eb3a1"
+      },
+      "ZhenKai_GBK-Regular": {
+        "url": "https://github.com/lxgw/LxgwZhenKai/releases/download/v0.825/ZhenKai_GBK-Regular.ttf",
+        "sha256": "8217851ebde124aa84ae754a4c1d56f418da62447667a86a4ab4b8b62b657b1b"
+      }
+    }
+  },
+  "kose-font": {
+    "version": "v3.126",
+    "sources": {
+      "Xiaolai-Regular": {
+        "url": "https://github.com/lxgw/kose-font/releases/download/v3.126/Xiaolai-Regular.ttf",
+        "sha256": "e2f68daf0e72777a8cf58bc83de1b98634b251e537ddbfca24b0ae50d1802da2"
+      },
+      "XiaolaiMono-Regular": {
+        "url": "https://github.com/lxgw/kose-font/releases/download/v3.126/XiaolaiMono-Regular.ttf",
+        "sha256": "802b658db492e02ae5b659f5b56d7d4ef8f77609515bdcc82f462ae912888c33"
+      }
+    }
+  },
+  "yozai-font": {
+    "version": "v0.868",
+    "sources": {
+      "Yozai-Light": {
+        "url": "https://github.com/lxgw/yozai-font/releases/download/v0.868/Yozai-Light.ttf",
+        "sha256": "0efc843308810c04ec394d8af27d0871ada3a9cc4860a226abde88a1bc67b3bd"
+      },
+      "Yozai-Medium": {
+        "url": "https://github.com/lxgw/yozai-font/releases/download/v0.868/Yozai-Medium.ttf",
+        "sha256": "05f50f252b45197d0d6148a4abc3e37c7cd4cfdf03c955b57c25d53d924f835f"
+      },
+      "Yozai-Regular": {
+        "url": "https://github.com/lxgw/yozai-font/releases/download/v0.868/Yozai-Regular.ttf",
+        "sha256": "25071998a0fe6a72f54c235e714986d259633e5ff670b1a2b5e264387f3316ac"
+      }
+    }
+  },
+  "LxgwBright": {
+    "version": "v5.528",
+    "sources": {
+      "LXGWBright": {
+        "url": "https://github.com/lxgw/LxgwBright/releases/download/v5.528/LXGWBright.7z",
+        "sha256": "a476ba9620dce0fbba7522fe578ed5cc7ba14518363612af583fe07ea33973ea"
+      },
+      "LXGWBrightGB": {
+        "url": "https://github.com/lxgw/LxgwBright/releases/download/v5.528/LXGWBrightGB.7z",
+        "sha256": "c0b23b1338b06166b8f4ba9b3319b0dc49fc0ca25603fe8ea1f4b8cd6f7bed9a"
+      },
+      "LXGWBrightTC": {
+        "url": "https://github.com/lxgw/LxgwBright/releases/download/v5.528/LXGWBrightTC.7z",
+        "sha256": "8e484d1a9d857bcad4f187ec619d34019b4df80e14f3eb9ffff157ab54aa6549"
+      }
+    }
+  },
+  "LxgwBright-Code": {
+    "version": "v2.922",
+    "sources": {
+      "LxgwBrightCode": {
+        "url": "https://github.com/lxgw/LxgwBright-Code/releases/download/v2.922/LxgwBrightCode.7z",
+        "sha256": "bfefc5f32132bf284a039011deabea40ba350eaab0d8629e1aa160232897d3dd"
+      },
+      "LxgwBrightCodeGB": {
+        "url": "https://github.com/lxgw/LxgwBright-Code/releases/download/v2.922/LxgwBrightCodeGB.7z",
+        "sha256": "316774d770b3387ef797f469402e0460b1f8a6c35cab0f261ae0ecb8c9b3892b"
+      },
+      "LxgwBrightCodeNF": {
+        "url": "https://github.com/lxgw/LxgwBright-Code/releases/download/v2.922/LxgwBrightCodeNF.7z",
+        "sha256": "21bcbb488f6511ca29627be6924f0d62bb09d744d4f9424b6a65979171c4d192"
+      },
+      "LxgwBrightCodeNFGB": {
+        "url": "https://github.com/lxgw/LxgwBright-Code/releases/download/v2.922/LxgwBrightCodeNFGB.7z",
+        "sha256": "21d7791bc67b24f9ba6d3220054c88d195df7e312a118f1812db0769ac45892f"
+      },
+      "LxgwBrightCodeNFTC": {
+        "url": "https://github.com/lxgw/LxgwBright-Code/releases/download/v2.922/LxgwBrightCodeNFTC.7z",
+        "sha256": "eee88c84ad55a266e0b6a0690a1df213178cb92640d61f97cc44927ff11c8a07"
+      },
+      "LxgwBrightCodeTC": {
+        "url": "https://github.com/lxgw/LxgwBright-Code/releases/download/v2.922/LxgwBrightCodeTC.7z",
+        "sha256": "97bf718053e01f6cfc238bcf225d2ca3f11d7bb871773771ac8eb01d733eb059"
+      }
+    }
+  },
+  "FusionKai": {
+    "version": "v24.134",
+    "sources": {
+      "FusionKai": {
+        "url": "https://github.com/lxgw/FusionKai/archive/refs/tags/v24.134.tar.gz",
+        "hash": "sha256-Xmiuog04fxQjAPBOq1kc+lyX2WsfNWDCCeG6eE2FMno="
+      },
+      "FusionKaiJ-Regular": {
+        "url": "https://raw.githubusercontent.com/lxgw/FusionKai/refs/tags/v24.134/FusionKaiJ-Regular.ttf",
+        "hash": "sha256-/U6wWorhSAlXv+A3Jyi/3hFxAVx0saw0nIia50B1EBg="
+      },
+      "FusionKaiT-Regular": {
+        "url": "https://raw.githubusercontent.com/lxgw/FusionKai/refs/tags/v24.134/FusionKaiT-Regular.ttf",
+        "hash": "sha256-MEOnY3/dXjrh1V7mggtBOWx9ct4FdbiknCTQkFP19UI="
+      }
+    }
+  },
+  "LxgwMarkerGothic": {
+    "version": "v1.003",
+    "sources": {
+      "LXGWMarkerGothic-Regular": {
+        "url": "https://raw.githubusercontent.com/lxgw/LxgwMarkerGothic/refs/tags/v1.003/fonts/ttf/LXGWMarkerGothic-Regular.ttf",
+        "hash": "sha256-387yB0/NZpWovRKP4aGpbDdrY2Fxp5hbaDZEgiG1qHo="
+      }
+    }
+  }
+}
diff --git a/pkgs/data/fonts/lxgw-fonts/others/update.sh b/pkgs/data/fonts/lxgw-fonts/others/update.sh
new file mode 100755
index 000000000000..2be152afc2e0
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/others/update.sh
@@ -0,0 +1,83 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash --keep GITHUB_TOKEN -p curl jq
+
+set -euo pipefail
+
+cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+
+repos=("Pengli" "LxgwZhenKai" "kose-font" "yozai-font" "LxgwBright" "LxgwBright-Code")
+
+{
+  for repo in "${repos[@]}"; do
+    latest_release_info=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/lxgw/$repo/releases/latest)
+
+    jq --arg repo "$repo" '
+      {
+        ($repo): {
+          version: .tag_name,
+          sources: (
+            .assets
+            | map(
+                select(.name | (endswith(".ttf") or endswith(".7z")))
+                | {
+                    key: .name | split(".")[0],
+                    value: { url: .browser_download_url, sha256: (.digest | split(":")[1]) }
+                  }
+              )
+            | from_entries
+          )
+        }
+      }
+    ' <<<"$latest_release_info"
+  done
+
+  fusionkai_version=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/lxgw/FusionKai/releases/latest | jq -r '.tag_name')
+
+  fusionkai_url="https://github.com/lxgw/FusionKai/archive/refs/tags/${fusionkai_version}.tar.gz"
+  fusionkai_hash=$(nix-prefetch-url --name "FusionKai-${fusionkai_version}" "$fusionkai_url")
+  fusionkai_hash=$(nix-hash --to-sri --type sha256 "$fusionkai_hash")
+
+  fusionkai_jp_url="https://raw.githubusercontent.com/lxgw/FusionKai/refs/tags/${fusionkai_version}/FusionKaiJ-Regular.ttf"
+  fusionkai_jp_hash=$(nix-prefetch-url --name "FusionKaiJ-Regular-${fusionkai_version}" "$fusionkai_jp_url")
+  fusionkai_jp_hash=$(nix-hash --to-sri --type sha256 "$fusionkai_jp_hash")
+
+  fusionkai_tc_url="https://raw.githubusercontent.com/lxgw/FusionKai/refs/tags/${fusionkai_version}/FusionKaiT-Regular.ttf"
+  fusionkai_tc_hash=$(nix-prefetch-url --name "FusionKaiT-Regular-${fusionkai_version}" "$fusionkai_tc_url")
+  fusionkai_tc_hash=$(nix-hash --to-sri --type sha256 "$fusionkai_tc_hash")
+
+  marker_gothic_version=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/lxgw/LxgwMarkerGothic/releases/latest | jq -r '.tag_name')
+  marker_gothic_url="https://raw.githubusercontent.com/lxgw/LxgwMarkerGothic/refs/tags/${marker_gothic_version}/fonts/ttf/LXGWMarkerGothic-Regular.ttf"
+  marker_gothic_hash=$(nix-prefetch-url --name "LXGWMarkerGothic-Regular-${marker_gothic_version}" "$marker_gothic_url")
+  marker_gothic_hash=$(nix-hash --to-sri --type sha256 "$marker_gothic_hash")
+
+  cat <<EOF
+{
+  "FusionKai": {
+    "version": "$fusionkai_version",
+    "sources": {
+      "FusionKai": {
+        "url": "$fusionkai_url",
+        "hash": "$fusionkai_hash"
+      },
+      "FusionKaiJ-Regular": {
+        "url": "$fusionkai_jp_url",
+        "hash": "$fusionkai_jp_hash"
+      },
+      "FusionKaiT-Regular": {
+        "url": "$fusionkai_tc_url",
+        "hash": "$fusionkai_tc_hash"
+      }
+    }
+  },
+  "LxgwMarkerGothic": {
+    "version": "$marker_gothic_version",
+    "sources": {
+      "LXGWMarkerGothic-Regular": {
+        "url": "$marker_gothic_url",
+        "hash": "$marker_gothic_hash"
+      }
+    }
+  }
+}
+EOF
+} | jq -s 'add' > "sources.json"
diff --git a/pkgs/data/fonts/lxgw-fonts/wenkai-series/default.nix b/pkgs/data/fonts/lxgw-fonts/wenkai-series/default.nix
new file mode 100644
index 000000000000..8a01f7a3bd92
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/wenkai-series/default.nix
@@ -0,0 +1,227 @@
+{
+  lib,
+  mkLxgwFont,
+  fetchurl,
+}:
+
+let
+  srcs = lib.importJSON ./sources.json;
+
+  fonts = {
+    wenkai = {
+      fontName = "LXGWWenKai-Regular";
+      repoName = "LXGWWenKai";
+    };
+    wenkai-light = {
+      fontName = "LXGWWenKai-Light";
+      repoName = "LXGWWenKai";
+    };
+    wenkai-medium = {
+      fontName = "LXGWWenKai-Medium";
+      repoName = "LXGWWenKai";
+    };
+    wenkai-mono = {
+      fontName = "LXGWWenKaiMono-Regular";
+      repoName = "LXGWWenKai";
+    };
+    wenkai-mono-light = {
+      fontName = "LXGWWenKaiMono-Light";
+      repoName = "LXGWWenKai";
+    };
+    wenkai-mono-medium = {
+      fontName = "LXGWWenKaiMono-Medium";
+      repoName = "LXGWWenKai";
+    };
+    wenkai-full = {
+      fontName = "LXGWWenKai";
+      repoName = "LXGWWenKai";
+      suffix = "tar.gz";
+    };
+    wenkai-gb = {
+      fontName = "LXGWWenKaiGB-Regular";
+      repoName = "LXGWWenKaiGB";
+    };
+    wenkai-gb-light = {
+      fontName = "LXGWWenKaiGB-Light";
+      repoName = "LXGWWenKaiGB";
+    };
+    wenkai-gb-medium = {
+      fontName = "LXGWWenKaiGB-Medium";
+      repoName = "LXGWWenKaiGB";
+    };
+    wenkai-mono-gb = {
+      fontName = "LXGWWenKaiMonoGB-Regular";
+      repoName = "LXGWWenKaiGB";
+    };
+    wenkai-mono-gb-light = {
+      fontName = "LXGWWenKaiMonoGB-Light";
+      repoName = "LXGWWenKaiGB";
+    };
+    wenkai-mono-gb-medium = {
+      fontName = "LXGWWenKaiMonoGB-Medium";
+      repoName = "LXGWWenKaiGB";
+    };
+    wenkai-gb-full = {
+      fontName = "LXGWWenKaiGB";
+      repoName = "LXGWWenKaiGB";
+      suffix = "tar.gz";
+    };
+    wenkai-screen = {
+      fontName = "LXGWWenKaiScreen";
+      repoName = "LXGWWenKai-Screen";
+    };
+    wenkai-gb-screen = {
+      fontName = "LXGWWenKaiGBScreen";
+      repoName = "LXGWWenKai-Screen";
+    };
+    wenkai-mono-screen = {
+      fontName = "LXGWWenKaiMonoScreen";
+      repoName = "LXGWWenKai-Screen";
+    };
+    wenkai-mono-gb-screen = {
+      fontName = "LXGWWenKaiMonoGBScreen";
+      repoName = "LXGWWenKai-Screen";
+    };
+    wenkai-tc = {
+      fontName = "LXGWWenKaiTC-Regular";
+      repoName = "LXGWWenKaiTC";
+    };
+    wenkai-tc-light = {
+      fontName = "LXGWWenKaiTC-Light";
+      repoName = "LXGWWenKaiTC";
+    };
+    wenkai-tc-medium = {
+      fontName = "LXGWWenKaiTC-Medium";
+      repoName = "LXGWWenKaiTC";
+    };
+    wenkai-mono-tc = {
+      fontName = "LXGWWenKaiMonoTC-Regular";
+      repoName = "LXGWWenKaiTC";
+    };
+    wenkai-mono-tc-light = {
+      fontName = "LXGWWenKaiMonoTC-Light";
+      repoName = "LXGWWenKaiTC";
+    };
+    wenkai-mono-tc-medium = {
+      fontName = "LXGWWenKaiMonoTC-Medium";
+      repoName = "LXGWWenKaiTC";
+    };
+    wenkai-tc-full = {
+      fontName = "LXGWWenKaiTC";
+      repoName = "LXGWWenKaiTC";
+      suffix = "tar.gz";
+    };
+    wenkai-kr = {
+      fontName = "LXGWWenKaiKR-Regular";
+      repoName = "LXGWWenKaiKR";
+    };
+    wenkai-kr-light = {
+      fontName = "LXGWWenKaiKR-Light";
+      repoName = "LXGWWenKaiKR";
+    };
+    wenkai-kr-medium = {
+      fontName = "LXGWWenKaiKR-Medium";
+      repoName = "LXGWWenKaiKR";
+    };
+    wenkai-mono-kr = {
+      fontName = "LXGWWenKaiMonoKR-Regular";
+      repoName = "LXGWWenKaiKR";
+    };
+    wenkai-mono-kr-light = {
+      fontName = "LXGWWenKaiMonoKR-Light";
+      repoName = "LXGWWenKaiKR";
+    };
+    wenkai-mono-kr-medium = {
+      fontName = "LXGWWenKaiMonoKR-Medium";
+      repoName = "LXGWWenKaiKR";
+    };
+    wenkai-kr-full = {
+      fontName = "LXGWWenKaiKR";
+      repoName = "LXGWWenKaiKR";
+      suffix = "tar.gz";
+    };
+    wenkai-lite = {
+      fontName = "LXGWWenKaiLite-Regular";
+      repoName = "LXGWWenKai-Lite";
+    };
+    wenkai-lite-light = {
+      fontName = "LXGWWenKaiLite-Light";
+      repoName = "LXGWWenKai-Lite";
+    };
+    wenkai-lite-medium = {
+      fontName = "LXGWWenKaiLite-Medium";
+      repoName = "LXGWWenKai-Lite";
+    };
+    wenkai-mono-lite = {
+      fontName = "LXGWWenKaiMonoLite-Regular";
+      repoName = "LXGWWenKai-Lite";
+    };
+    wenkai-mono-lite-light = {
+      fontName = "LXGWWenKaiMonoLite-Light";
+      repoName = "LXGWWenKai-Lite";
+    };
+    wenkai-mono-lite-medium = {
+      fontName = "LXGWWenKaiMonoLite-Medium";
+      repoName = "LXGWWenKai-Lite";
+    };
+    wenkai-lite-full = {
+      fontName = "LXGWWenKai-Lite";
+      repoName = "LXGWWenKai-Lite";
+      suffix = "tar.gz";
+    };
+    wenkai-gb-lite = {
+      fontName = "LXGWWenKaiGBLite-Regular";
+      repoName = "LXGWWenKaiGB-Lite";
+    };
+    wenkai-gb-lite-light = {
+      fontName = "LXGWWenKaiGBLite-Light";
+      repoName = "LXGWWenKaiGB-Lite";
+    };
+    wenkai-gb-lite-medium = {
+      fontName = "LXGWWenKaiGBLite-Medium";
+      repoName = "LXGWWenKaiGB-Lite";
+    };
+    wenkai-mono-gb-lite = {
+      fontName = "LXGWWenKaiMonoGBLite-Regular";
+      repoName = "LXGWWenKaiGB-Lite";
+    };
+    wenkai-mono-gb-lite-light = {
+      fontName = "LXGWWenKaiMonoGBLite-Light";
+      repoName = "LXGWWenKaiGB-Lite";
+    };
+    wenkai-mono-gb-lite-medium = {
+      fontName = "LXGWWenKaiMonoGBLite-Medium";
+      repoName = "LXGWWenKaiGB-Lite";
+    };
+    wenkai-gb-lite-full = {
+      fontName = "LXGWWenKaiGB-Lite";
+      repoName = "LXGWWenKaiGB-Lite";
+      suffix = "tar.gz";
+    };
+  };
+in
+
+lib.mapAttrs (
+  name:
+  args@{ fontName, repoName, ... }:
+  let
+    ext = lib.strings.trim (
+      lib.replaceStrings [ "wenkai" "mono" "light" "medium" "full" "-" ] [ "" "" "" "" "" " " ] name
+    );
+  in
+  mkLxgwFont (
+    {
+      inherit name fontName repoName;
+      version = lib.removePrefix "v" srcs.${repoName}.version;
+      src = fetchurl srcs.${repoName}.sources.${fontName};
+      meta.license = lib.licenses.ofl;
+      meta.description =
+        if ext == "" then
+          "Open-source Chinese font derived from Fontworks' Klee One"
+        else
+          "Open-source Chinese font derived from Fontworks' Klee One (${lib.strings.toUpper ext} Edition)";
+      passthru.updateScript = ./update.sh;
+    }
+    // args
+  )
+) fonts
diff --git a/pkgs/data/fonts/lxgw-fonts/wenkai-series/sources.json b/pkgs/data/fonts/lxgw-fonts/wenkai-series/sources.json
new file mode 100644
index 000000000000..53caa2936477
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/wenkai-series/sources.json
@@ -0,0 +1,221 @@
+{
+  "LXGWWenKai": {
+    "version": "v1.522",
+    "sources": {
+      "LXGWWenKai": {
+        "url": "https://github.com/lxgw/LxgwWenKai/releases/download/v1.522/lxgw-wenkai-v1.522.tar.gz",
+        "sha256": "681a77d5d002175e3a9e1af0fc6fa220164cc9ad6c14f1e842a539878e7ce1a4"
+      },
+      "LXGWWenKai-Light": {
+        "url": "https://github.com/lxgw/LxgwWenKai/releases/download/v1.522/LXGWWenKai-Light.ttf",
+        "sha256": "526ec70cbb0118e871d481f8179e03ff045f0e4d72d080dcca87950c4ab27cca"
+      },
+      "LXGWWenKai-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenKai/releases/download/v1.522/LXGWWenKai-Medium.ttf",
+        "sha256": "d4bdeb38a39151d74d084cba5090f8cb7d20bf83eedb78c35939ae70b9f4e3f6"
+      },
+      "LXGWWenKai-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenKai/releases/download/v1.522/LXGWWenKai-Regular.ttf",
+        "sha256": "39ad71264b588165b469e35e6afb162a378dacd1f95348160240ba9038ac3009"
+      },
+      "LXGWWenKaiMono-Light": {
+        "url": "https://github.com/lxgw/LxgwWenKai/releases/download/v1.522/LXGWWenKaiMono-Light.ttf",
+        "sha256": "e4d22716a148d4ee820b9a4f63886a1d52dd68b4fa5826cc5e2dec55977f7930"
+      },
+      "LXGWWenKaiMono-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenKai/releases/download/v1.522/LXGWWenKaiMono-Medium.ttf",
+        "sha256": "7a674f448b15a1b3df781c3498973d77f71d270788f7f921080c1344e9d739e1"
+      },
+      "LXGWWenKaiMono-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenKai/releases/download/v1.522/LXGWWenKaiMono-Regular.ttf",
+        "sha256": "bc068e4e395c396f2909ffdfac3a3751578b73ed3d64a79c9c31bfa84e43debe"
+      }
+    }
+  },
+  "LXGWWenKaiGB": {
+    "version": "v1.522",
+    "sources": {
+      "LXGWWenKaiGB": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB/releases/download/v1.522/lxgw-wenkai-gb-v1.522.tar.gz",
+        "sha256": "6ab7077f0bb2e462b71708a4cc98bb428d029fffba4a1c4b0a81e29fc453a70c"
+      },
+      "LXGWWenKaiGB-Light": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB/releases/download/v1.522/LXGWWenKaiGB-Light.ttf",
+        "sha256": "1cc41da57587fe1b2c72e237237b272521e0b7aeda0af3513dcc879ad6c2bebc"
+      },
+      "LXGWWenKaiGB-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB/releases/download/v1.522/LXGWWenKaiGB-Medium.ttf",
+        "sha256": "b885c51ec0d3f325974013801dfcefda1a9ba0bf385c607cf5f2582dafa2e5ab"
+      },
+      "LXGWWenKaiGB-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB/releases/download/v1.522/LXGWWenKaiGB-Regular.ttf",
+        "sha256": "295568c131648062107543aa159c97dd49564be791136c2abf74cad83eba3f7f"
+      },
+      "LXGWWenKaiMonoGB-Light": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB/releases/download/v1.522/LXGWWenKaiMonoGB-Light.ttf",
+        "sha256": "bf505b58ee5ee1e6e18c2eaa634c1fc394997b01618636fb07887c3d4c6852a4"
+      },
+      "LXGWWenKaiMonoGB-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB/releases/download/v1.522/LXGWWenKaiMonoGB-Medium.ttf",
+        "sha256": "a34d9f1d2ea8e90363ac52f33ca9445e6be59e3be1298f605731673fb19c8f49"
+      },
+      "LXGWWenKaiMonoGB-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB/releases/download/v1.522/LXGWWenKaiMonoGB-Regular.ttf",
+        "sha256": "fb82a0d6b9c0a1a3c83ad303eab1cc998e6a52c1028027fc3527455bdadb4ecb"
+      }
+    }
+  },
+  "LXGWWenKaiTC": {
+    "version": "v1.522",
+    "sources": {
+      "LXGWWenKaiTC": {
+        "url": "https://github.com/lxgw/LxgwWenkaiTC/releases/download/v1.522/lxgw-wenkai-tc-v1.522.tar.gz",
+        "sha256": "136675dc839a5b076c00f9c716c610d81fddddd8573f876ebdd6983bfe0f09f8"
+      },
+      "LXGWWenKaiMonoTC-Light": {
+        "url": "https://github.com/lxgw/LxgwWenkaiTC/releases/download/v1.522/LXGWWenKaiMonoTC-Light.ttf",
+        "sha256": "3d2e2dba34cfdd0d10ba3cc9a50c67c5e2384b94748461518d0799560708a865"
+      },
+      "LXGWWenKaiMonoTC-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenkaiTC/releases/download/v1.522/LXGWWenKaiMonoTC-Medium.ttf",
+        "sha256": "31ed72b9d4f3d78e602ad47e3ea334cb9ec110db9bf4c3ad844618e91f62659b"
+      },
+      "LXGWWenKaiMonoTC-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenkaiTC/releases/download/v1.522/LXGWWenKaiMonoTC-Regular.ttf",
+        "sha256": "04f1e24faab8108075a74fb27ad81de4a3f80b1510fe993993c19b00eb1b3945"
+      },
+      "LXGWWenKaiTC-Light": {
+        "url": "https://github.com/lxgw/LxgwWenkaiTC/releases/download/v1.522/LXGWWenKaiTC-Light.ttf",
+        "sha256": "dca5b82a847c7a419bfd0a9ddb97a90fa198848ef6c3f15ab72b6909738cb820"
+      },
+      "LXGWWenKaiTC-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenkaiTC/releases/download/v1.522/LXGWWenKaiTC-Medium.ttf",
+        "sha256": "94ca2870022fb8e4f90e2887524603690598142d17b620dfae318f1818ba8e17"
+      },
+      "LXGWWenKaiTC-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenkaiTC/releases/download/v1.522/LXGWWenKaiTC-Regular.ttf",
+        "sha256": "b1a0795862c1415bf3f393ea50b2a4ea6275012cf5bad3f94feeb1222f555731"
+      }
+    }
+  },
+  "LXGWWenKaiKR": {
+    "version": "v0.901",
+    "sources": {
+      "LXGWWenKaiKR": {
+        "url": "https://github.com/lxgw/LxgwWenkaiKR/releases/download/v0.901/lxgw-wenkai-kr-v0.901.tar.gz",
+        "sha256": "848bb9517e7dde856b85cab778820e235273c1e3bd79e9dc8905f13c20526d33"
+      },
+      "LXGWWenKaiKR-Light": {
+        "url": "https://github.com/lxgw/LxgwWenkaiKR/releases/download/v0.901/LXGWWenKaiKR-Light.ttf",
+        "sha256": "8efb3790062802ef7503ce47e6a6402f84a0ff8eac238189b6c5d0d8959ecc07"
+      },
+      "LXGWWenKaiKR-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenkaiKR/releases/download/v0.901/LXGWWenKaiKR-Medium.ttf",
+        "sha256": "33bd42346be15070d76a572e2109a5fbc781c41ba686b48a44c0576a77c77e8b"
+      },
+      "LXGWWenKaiKR-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenkaiKR/releases/download/v0.901/LXGWWenKaiKR-Regular.ttf",
+        "sha256": "53f4000736b832d0716e8189af6b0dd8e91c5e244f5218a97583d5564d672b59"
+      },
+      "LXGWWenKaiMonoKR-Light": {
+        "url": "https://github.com/lxgw/LxgwWenkaiKR/releases/download/v0.901/LXGWWenKaiMonoKR-Light.ttf",
+        "sha256": "01c1cb3a27596bf6b453f741f62794cd1aa9f92581be9d83b5135b0d493b1147"
+      },
+      "LXGWWenKaiMonoKR-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenkaiKR/releases/download/v0.901/LXGWWenKaiMonoKR-Medium.ttf",
+        "sha256": "99539f620839682bee92b576730ee43fb1c00c36c5c29b145ea8ef73bd8b7b1e"
+      },
+      "LXGWWenKaiMonoKR-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenkaiKR/releases/download/v0.901/LXGWWenKaiMonoKR-Regular.ttf",
+        "sha256": "9be52ae96d0c0f7f9e7ff35895dbb8d6b6919483c7923e2f3306f3f33b9cb9d5"
+      }
+    }
+  },
+  "LXGWWenKai-Lite": {
+    "version": "v1.522",
+    "sources": {
+      "LXGWWenKai-Lite": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Lite/releases/download/v1.522/lxgw-wenkai-lite-v1.522.tar.gz",
+        "sha256": "e724c8d540ebd525fd783931872a82a1a8a2202765672655957e4f1de1001543"
+      },
+      "LXGWWenKaiLite-Light": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Lite/releases/download/v1.522/LXGWWenKaiLite-Light.ttf",
+        "sha256": "b57d46de1db72c500a7f2ee374a66615f308e541627ec3623e9b9087e88d392e"
+      },
+      "LXGWWenKaiLite-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Lite/releases/download/v1.522/LXGWWenKaiLite-Medium.ttf",
+        "sha256": "02eb0f8deed11b00481393f5720630ae1a44424f37f4157ea160a69a1c72a0b6"
+      },
+      "LXGWWenKaiLite-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Lite/releases/download/v1.522/LXGWWenKaiLite-Regular.ttf",
+        "sha256": "140c99ba4e28e817cec49bf82a0c5fcdc4fe633fb9dfda16d0ee8d59a8545f15"
+      },
+      "LXGWWenKaiMonoLite-Light": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Lite/releases/download/v1.522/LXGWWenKaiMonoLite-Light.ttf",
+        "sha256": "454c49982d8fde937a45651bbcbcfe9e91cd1eb0cdd243008c6864240c0a99e0"
+      },
+      "LXGWWenKaiMonoLite-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Lite/releases/download/v1.522/LXGWWenKaiMonoLite-Medium.ttf",
+        "sha256": "5cd816c815fd4f6358db0f8610da387d854b0e2ffca1b38a4c91440c12da715a"
+      },
+      "LXGWWenKaiMonoLite-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Lite/releases/download/v1.522/LXGWWenKaiMonoLite-Regular.ttf",
+        "sha256": "5f60e1f071ad1a15869da7e02e995b332243ef4c6ec575bad5bbef827d015ce5"
+      }
+    }
+  },
+  "LXGWWenKaiGB-Lite": {
+    "version": "v1.522",
+    "sources": {
+      "LXGWWenKaiGB-Lite": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB-Lite/releases/download/v1.522/lxgw-wenkai-gb-lite-v1.522.tar.gz",
+        "sha256": "6eaf2008dfdbe6eaffecd6a4bca56e28d25e91356c5d237489fc3005a34b4254"
+      },
+      "LXGWWenKaiGBLite-Light": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB-Lite/releases/download/v1.522/LXGWWenKaiGBLite-Light.ttf",
+        "sha256": "66f1105694ab2387b77326fe70a1031d3008abece640fe66fbdfb24c97abe07a"
+      },
+      "LXGWWenKaiGBLite-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB-Lite/releases/download/v1.522/LXGWWenKaiGBLite-Medium.ttf",
+        "sha256": "161b7cbfb3400e10e3825d93548ae09209cd4f666be652a5f49e4d792c5459c0"
+      },
+      "LXGWWenKaiGBLite-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB-Lite/releases/download/v1.522/LXGWWenKaiGBLite-Regular.ttf",
+        "sha256": "1675c708cce181871d9a8adc987f35a0cabc6ff980685cd99f05d2655ea08c4c"
+      },
+      "LXGWWenKaiMonoGBLite-Light": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB-Lite/releases/download/v1.522/LXGWWenKaiMonoGBLite-Light.ttf",
+        "sha256": "9f2a866946a94a204e760edc440451de1b23a099df3eef9b9bf4a1d67ca7323b"
+      },
+      "LXGWWenKaiMonoGBLite-Medium": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB-Lite/releases/download/v1.522/LXGWWenKaiMonoGBLite-Medium.ttf",
+        "sha256": "7ff485f8c27ed74109bf3929849756017c443330ed8d0821487e38dad3bd2591"
+      },
+      "LXGWWenKaiMonoGBLite-Regular": {
+        "url": "https://github.com/lxgw/LxgwWenkaiGB-Lite/releases/download/v1.522/LXGWWenKaiMonoGBLite-Regular.ttf",
+        "sha256": "3d239c940113ac6a1a90b41a1e7a246a4820958814d71d50a938953fb5a39923"
+      }
+    }
+  },
+  "LXGWWenKai-Screen": {
+    "version": "v1.522",
+    "sources": {
+      "LXGWWenKaiGBScreen": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Screen/releases/download/v1.522/LXGWWenKaiGBScreen.ttf",
+        "sha256": "23ec023913e1851925eb94462c4b0ccd1d78bb89533745aaa8cc682ccd339dc0"
+      },
+      "LXGWWenKaiMonoGBScreen": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Screen/releases/download/v1.522/LXGWWenKaiMonoGBScreen.ttf",
+        "sha256": "294ad0fcc597f93c555cb866bb827f38acd0479c0372c42b18bc0e93bd6434e4"
+      },
+      "LXGWWenKaiMonoScreen": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Screen/releases/download/v1.522/LXGWWenKaiMonoScreen.ttf",
+        "sha256": "758bf0e7fceddeae425fa3f5b792aa3e80428856b9f37d21355e0e4295135e9d"
+      },
+      "LXGWWenKaiScreen": {
+        "url": "https://github.com/lxgw/LxgwWenKai-Screen/releases/download/v1.522/LXGWWenKaiScreen.ttf",
+        "sha256": "cd1a6fa39c4ea42fd8f4e289945789b0e510cf7016435640f8893cdad9b220f3"
+      }
+    }
+  }
+}
diff --git a/pkgs/data/fonts/lxgw-fonts/wenkai-series/update.sh b/pkgs/data/fonts/lxgw-fonts/wenkai-series/update.sh
new file mode 100755
index 000000000000..600389c329aa
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/wenkai-series/update.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash --keep GITHUB_TOKEN -p curl jq
+
+set -euo pipefail
+
+cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+
+repos=("LXGWWenKai" "LXGWWenKaiGB" "LXGWWenKaiTC" "LXGWWenKaiKR" "LXGWWenKai-Lite" "LXGWWenKaiGB-Lite" "LXGWWenKai-Screen")
+
+{
+  for repo in "${repos[@]}"; do
+    latest_release_info=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/lxgw/$repo/releases/latest)
+
+    jq --arg repo "$repo" '
+      {
+        ($repo): {
+          version: .tag_name,
+          sources: (
+            .assets
+            | map(
+                select(.name | (endswith(".ttf") or endswith(".tar.gz")))
+                | .name as $name
+                | {
+                    key: (if $name | endswith(".ttf") then $name | rtrimstr(".ttf") else $repo end),
+                    value: { url: .browser_download_url, sha256: (.digest | split(":")[1]) }
+                  }
+              )
+            | from_entries
+          )
+        }
+      }
+    ' <<<"$latest_release_info"
+  done
+} | jq -s 'add' > "sources.json"
diff --git a/pkgs/data/fonts/lxgw-fonts/xizhi-series/default.nix b/pkgs/data/fonts/lxgw-fonts/xizhi-series/default.nix
new file mode 100644
index 000000000000..958e4f2b6420
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/xizhi-series/default.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  mkLxgwFont,
+  fetchurl,
+}:
+
+let
+  srcs = lib.importJSON ./sources.json;
+
+  fonts = {
+    neozhisong = {
+      fontName = "LXGWNeoZhiSong";
+      repoName = "LxgwNeoZhiSong";
+      meta.description = "Chinese serif font derived from IPAmj Mincho";
+    };
+    neozhisong-plus = {
+      fontName = "LXGWNeoZhiSongPlus";
+      repoName = "LxgwNeoZhiSong";
+      meta.description = "Chinese serif font derived from IPAmj Mincho with full Chinese character extended";
+    };
+
+    neoxihei = {
+      fontName = "LXGWNeoXiHei";
+      repoName = "LxgwNeoXiHei";
+      meta.description = "Chinese sans-serif font derived from IPAex Gothic";
+    };
+    neoxihei-plus = {
+      fontName = "LXGWNeoXiHeiPlus";
+      repoName = "LxgwNeoXiHei";
+      meta.description = "Chinese sans-serif font derived from IPAex Gothic with full Chinese character extended";
+    };
+
+    neoxihei-screen = {
+      fontName = "LXGWNeoXiHeiScreen";
+      repoName = "LxgwNeoXiZhi-Screen";
+      meta.description = "Chinese sans-serif font derived from IPAex Gothic, optimized for screen use";
+    };
+    neoxihei-screen-full = {
+      fontName = "LXGWNeoXiHeiScreenFull";
+      repoName = "LxgwNeoXiZhi-Screen";
+      meta.description = "Chinese sans-serif font derived from IPAex Gothic with full Chinese character extended, optimized for screen use";
+    };
+    neozhisong-screen = {
+      fontName = "LXGWNeoZhiSongScreen";
+      repoName = "LxgwNeoXiZhi-Screen";
+      meta.description = "Chinese serif font derived from IPAmj Mincho, optimized for screen use";
+    };
+    neozhisong-screen-full = {
+      fontName = "LXGWNeoZhiSongScreenFull";
+      repoName = "LxgwNeoXiZhi-Screen";
+      meta.description = "Chinese serif font derived from IPAmj Mincho with full Chinese character extended, optimized for screen use";
+    };
+
+    xihei-classic = {
+      fontName = "LXGWXiHeiCL";
+      repoName = "LxgwXiHei";
+      meta.description = "Chinese sans-serif font derived from IPAex Gothic (classic style)";
+    };
+    xihei-modern = {
+      fontName = "LXGWXiHeiMN";
+      repoName = "LxgwXiHei";
+      meta.description = "Chinese sans-serif font derived from IPAex Gothic (modern style)";
+    };
+
+    zhisong-classic = {
+      fontName = "LXGWZhiSongCL";
+      repoName = "LxgwZhiSong";
+      meta.description = "Chinese serif font derived from IPAmj Mincho (classic style)";
+    };
+    zhisong-modern = {
+      fontName = "LXGWZhiSongMN";
+      repoName = "LxgwZhiSong";
+      meta.description = "Chinese serif font derived from IPAmj Mincho (modern style)";
+    };
+
+    neoxihei-code = {
+      fontName = "NeoXiHeiCode-Regular";
+      repoName = "NeoXiHei-Code";
+      meta.description = "NeoXiHei font merged with M+ 1m for programming use";
+    };
+  };
+in
+
+lib.mapAttrs (
+  name:
+  args@{ fontName, repoName, ... }:
+  mkLxgwFont (
+    {
+      inherit name fontName repoName;
+      version = lib.removePrefix "v" srcs.${repoName}.version;
+      src = fetchurl srcs.${repoName}.sources.${fontName};
+      meta.license = lib.licenses.ipa;
+      passthru.updateScript = ./update.sh;
+    }
+    // args
+  )
+) fonts
diff --git a/pkgs/data/fonts/lxgw-fonts/xizhi-series/sources.json b/pkgs/data/fonts/lxgw-fonts/xizhi-series/sources.json
new file mode 100644
index 000000000000..30ae3faa8d2b
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/xizhi-series/sources.json
@@ -0,0 +1,84 @@
+{
+  "LxgwNeoZhiSong": {
+    "version": "v1.063",
+    "sources": {
+      "LXGWNeoZhiSong": {
+        "url": "https://github.com/lxgw/LxgwNeoZhiSong/releases/download/v1.063/LXGWNeoZhiSong.ttf",
+        "sha256": "bfd54d7899976bd6f8dede885ed69e4ce89a5b6d95221d0451cf3ab8a84ce97b"
+      },
+      "LXGWNeoZhiSongPlus": {
+        "url": "https://github.com/lxgw/LxgwNeoZhiSong/releases/download/v1.063/LXGWNeoZhiSongPlus.ttf",
+        "sha256": "eedf175adec92404db8b542af0fb0e81b52ee9109f0660d940c68f75dbaf7bda"
+      }
+    }
+  },
+  "LxgwNeoXiHei": {
+    "version": "v1.301",
+    "sources": {
+      "LXGWNeoXiHei": {
+        "url": "https://github.com/lxgw/LxgwNeoXiHei/releases/download/v1.301/LXGWNeoXiHei.ttf",
+        "sha256": "0bf3390e5f782fcdef07b4f3444771e9d066b3d6873d07e07561328efb6f4b4d"
+      },
+      "LXGWNeoXiHeiPlus": {
+        "url": "https://github.com/lxgw/LxgwNeoXiHei/releases/download/v1.301/LXGWNeoXiHeiPlus.ttf",
+        "sha256": "fb6c6339277843d2f9d857411e144bca9a3f93b68898cedf5928b7ab2d055d8e"
+      }
+    }
+  },
+  "LxgwNeoXiZhi-Screen": {
+    "version": "26.05.05",
+    "sources": {
+      "LXGWNeoXiHeiScreen": {
+        "url": "https://github.com/lxgw/LxgwNeoXiZhi-Screen/releases/download/26.05.05/LXGWNeoXiHeiScreen.ttf",
+        "sha256": "1d1817c2f9f6dcb689ab49c1509f8f9e907eadbb99f17f075489be9984a78a1e"
+      },
+      "LXGWNeoXiHeiScreenFull": {
+        "url": "https://github.com/lxgw/LxgwNeoXiZhi-Screen/releases/download/26.05.05/LXGWNeoXiHeiScreenFull.ttf",
+        "sha256": "11242bee05c3644ff670be9e31dd31760f8a3b7e6c7c79ec91b8543412cc1f4a"
+      },
+      "LXGWNeoZhiSongScreen": {
+        "url": "https://github.com/lxgw/LxgwNeoXiZhi-Screen/releases/download/26.05.05/LXGWNeoZhiSongScreen.ttf",
+        "sha256": "a600b6f779370913d799c45ec58f22355022ef762b0ea7c1af2a1c4735bd0530"
+      },
+      "LXGWNeoZhiSongScreenFull": {
+        "url": "https://github.com/lxgw/LxgwNeoXiZhi-Screen/releases/download/26.05.05/LXGWNeoZhiSongScreenFull.ttf",
+        "sha256": "698193ae63fa980d234222f75c6ce1dfabffce6ea251b03babfd83ee08e11869"
+      }
+    }
+  },
+  "LxgwXiHei": {
+    "version": "v0.530",
+    "sources": {
+      "LXGWXiHeiCL": {
+        "url": "https://github.com/lxgw/LxgwXiHei/releases/download/v0.530/LXGWXiHeiCL.ttf",
+        "sha256": "ee7b68a356bf8eb65521c6476073e63eef04ebea606a586f1f09918c2147f884"
+      },
+      "LXGWXiHeiMN": {
+        "url": "https://github.com/lxgw/LxgwXiHei/releases/download/v0.530/LXGWXiHeiMN.ttf",
+        "sha256": "d538299f4da67689026c576a1ac0ef889eece5ee020aeefca4bbd4e8c5c4e6a1"
+      }
+    }
+  },
+  "LxgwZhiSong": {
+    "version": "v0.530",
+    "sources": {
+      "LXGWZhiSongCL": {
+        "url": "https://github.com/lxgw/LxgwZhiSong/releases/download/v0.530/LXGWZhiSongCL.ttf",
+        "sha256": "96f7e0f66f098f2e79af06d77d71efb05197e68d64c9acf480af07dc628dbc94"
+      },
+      "LXGWZhiSongMN": {
+        "url": "https://github.com/lxgw/LxgwZhiSong/releases/download/v0.530/LXGWZhiSongMN.ttf",
+        "sha256": "54e21cbc34df90335fb6571837faa87dd52bc0d0b6b92e8f3d68ba3c4e507fd5"
+      }
+    }
+  },
+  "NeoXiHei-Code": {
+    "version": "v1.300",
+    "sources": {
+      "NeoXiHeiCode-Regular": {
+        "url": "https://raw.githubusercontent.com/lxgw/NeoXiHei-Code/refs/tags/v1.300/NeoXiHeiCode-Regular.ttf",
+        "hash": "sha256-DaXMWJkIBw05DNWXiubwTlfq2+xr08HFpItnzVkGCxY="
+      }
+    }
+  }
+}
diff --git a/pkgs/data/fonts/lxgw-fonts/xizhi-series/update.sh b/pkgs/data/fonts/lxgw-fonts/xizhi-series/update.sh
new file mode 100755
index 000000000000..5acef85b6dcd
--- /dev/null
+++ b/pkgs/data/fonts/lxgw-fonts/xizhi-series/update.sh
@@ -0,0 +1,52 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash --keep GITHUB_TOKEN -p curl jq nix
+
+set -euo pipefail
+
+cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+
+repos=("LxgwNeoZhiSong" "LxgwNeoXiHei" "LxgwNeoXiZhi-Screen" "LxgwXiHei" "LxgwZhiSong")
+
+{
+  for repo in "${repos[@]}"; do
+    latest_release_info=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/lxgw/$repo/releases/latest)
+
+    jq --arg repo "$repo" '
+      {
+        ($repo): {
+          version: .tag_name,
+          sources: (
+            .assets
+            | map(
+                select(.name | endswith(".ttf"))
+                | {
+                    key: .name | rtrimstr(".ttf"),
+                    value: { url: .browser_download_url, sha256: (.digest | split(":")[1]) }
+                  }
+              )
+            | from_entries
+          )
+        }
+      }
+    ' <<<"$latest_release_info"
+  done
+
+  neoxihei_code_version=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/lxgw/NeoXiHei-Code/releases/latest | jq -r '.tag_name')
+  neoxihei_code_url="https://raw.githubusercontent.com/lxgw/NeoXiHei-Code/refs/tags/${neoxihei_code_version}/NeoXiHeiCode-Regular.ttf"
+  neoxihei_code_hash=$(nix-prefetch-url --name "NeoXiHeiCode-Regular-${neoxihei_code_version}" "$neoxihei_code_url")
+  neoxihei_code_hash=$(nix-hash --to-sri --type sha256 "$neoxihei_code_hash")
+
+  cat <<EOF
+{
+  "NeoXiHei-Code": {
+    "version": "$neoxihei_code_version",
+    "sources": {
+      "NeoXiHeiCode-Regular": {
+        "url": "$neoxihei_code_url",
+        "hash": "$neoxihei_code_hash"
+      }
+    }
+  }
+}
+EOF
+} | jq -s 'add' > "sources.json"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ec4a15282aa..9db830682e60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2851,6 +2851,8 @@ with pkgs;
 
   mytetra = libsForQt5.callPackage ../applications/office/mytetra { };
 
+  lxgw-fonts = recurseIntoAttrs (callPackage ../data/fonts/lxgw-fonts { });
+
   nerd-fonts = recurseIntoAttrs (callPackage ../data/fonts/nerd-fonts { });
 
   maple-mono = recurseIntoAttrs (callPackage ../data/fonts/maple-font { });
