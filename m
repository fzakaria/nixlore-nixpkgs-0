From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pianoteq: migrate to by-name
Date: Thu, 23 Jul 2026 21:17:33 +0000
Message-ID: <545036.patch.6b757ef98cf0@nixpkgs.nixlore.dev>
In-Reply-To: <545036@nixpkgs.nixlore.dev>
References: <545036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545036/commits/6b757ef98cf01512b90d4644b8290717e648f810
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/applications/audio/pianoteq/default.nix  | 348 -----------------
 pkgs/applications/audio/pianoteq/pianoteq.svg | 116 ------
 pkgs/by-name/pi/pianoteq/package.nix          | 366 ++++++++++++++++++
 pkgs/by-name/pi/pianoteq/pianoteq.svg         | 116 ++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 482 insertions(+), 466 deletions(-)
 delete mode 100644 pkgs/applications/audio/pianoteq/default.nix
 delete mode 100644 pkgs/applications/audio/pianoteq/pianoteq.svg
 create mode 100644 pkgs/by-name/pi/pianoteq/package.nix
 create mode 100644 pkgs/by-name/pi/pianoteq/pianoteq.svg

diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
deleted file mode 100644
index d596c8b20be0..000000000000
--- a/pkgs/applications/audio/pianoteq/default.nix
+++ /dev/null
@@ -1,348 +0,0 @@
-{
-  lib,
-  stdenv,
-  alsa-lib,
-  autoPatchelfHook,
-  copyDesktopItems,
-  curl,
-  freetype,
-  htmlq,
-  jq,
-  libglvnd,
-  librsvg,
-  makeDesktopItem,
-  makeWrapper,
-  p7zip,
-  gnutar,
-  writeShellScript,
-}:
-let
-  versionForFile = v: builtins.replaceStrings [ "." ] [ "" ] v;
-
-  archdirs =
-    if stdenv.hostPlatform.isx86_64 then
-      [
-        "x86-64bit"
-        "amd64"
-      ]
-    else if stdenv.hostPlatform.isAarch64 then
-      [
-        "arm-64bit"
-        "arm"
-      ]
-    else
-      throw "unsupported platform";
-
-  mkPianoteq =
-    {
-      name,
-      mainProgram,
-      startupWMClass,
-      src,
-      version,
-      ...
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      inherit src version;
-
-      pname = "pianoteq-${name}";
-
-      unpackPhase =
-        if lib.hasSuffix ".7z" src then
-          ''
-            ${p7zip}/bin/7z x $src
-          ''
-        else if lib.hasSuffix ".tar.xz" src then
-          ''
-            ${gnutar}/bin/tar -xf $src
-          ''
-        else
-          throw "unexpected file format";
-
-      nativeBuildInputs = [
-        autoPatchelfHook
-        copyDesktopItems
-        makeWrapper
-        librsvg
-      ];
-
-      buildInputs = [
-        (lib.getLib stdenv.cc.cc) # libgcc_s.so.1, libstdc++.so.6
-        alsa-lib # libasound.so.2
-        freetype # libfreetype.so.6
-        libglvnd # libGL.so.1
-      ];
-
-      desktopItems = [
-        (makeDesktopItem {
-          name = finalAttrs.pname;
-          exec = ''"${mainProgram}"'';
-          desktopName = mainProgram;
-          icon = "pianoteq";
-          comment = finalAttrs.meta.description;
-          categories = [
-            "AudioVideo"
-            "Audio"
-            "Recorder"
-          ];
-          startupNotify = false;
-          inherit startupWMClass;
-        })
-      ];
-
-      installPhase = ''
-        runHook preInstall
-        mkdir -p $out/bin
-        mv -t $out/bin ${builtins.concatStringsSep " " (map (dir: "Pianoteq*/${dir}/*") archdirs)}
-        install -Dm644 ${./pianoteq.svg} $out/share/icons/hicolor/scalable/apps/pianoteq.svg
-        for size in 16 22 32 48 64 128 256; do
-          dir=$out/share/icons/hicolor/"$size"x"$size"/apps
-          mkdir -p $dir
-          rsvg-convert \
-            --keep-aspect-ratio \
-            --width $size \
-            --height $size \
-            --output $dir/pianoteq.png \
-            ${./pianoteq.svg}
-        done
-        runHook postInstall
-      '';
-
-      meta = {
-        homepage = "https://www.modartt.com/pianoteq";
-        description = "Software synthesizer that features real-time MIDI-control of digital physically modeled pianos and related instruments";
-        license = lib.licenses.unfree;
-        inherit mainProgram;
-        platforms = [
-          "x86_64-linux"
-          "aarch64-linux"
-        ];
-        maintainers = with lib.maintainers; [
-          mausch
-          ners
-        ];
-        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-      };
-    });
-
-  fetchWithCurlScript =
-    {
-      name,
-      hash,
-      script,
-      impureEnvVars ? [ ],
-    }:
-    stdenv.mkDerivation {
-      inherit name;
-      builder = writeShellScript "builder.sh" ''
-        curlVersion=$(${curl}/bin/curl -V | head -1 | cut -d' ' -f2)
-
-        # Curl flags to handle redirects, not use EPSV, handle cookies for
-        # servers to need them during redirects, and work on SSL without a
-        # certificate (this isn't a security problem because we check the
-        # cryptographic hash of the output anyway).
-        curl=(
-            ${curl}/bin/curl
-            --location
-            --max-redirs 20
-            --retry 3
-            --disable-epsv
-            --cookie-jar cookies
-            --insecure
-            --user-agent "curl/$curlVersion Nixpkgs/${lib.trivial.release}"
-            $NIX_CURL_FLAGS
-        )
-
-        ${script}
-
-      '';
-      nativeBuildInputs = [ curl ];
-      outputHashAlgo = "sha256";
-      outputHash = hash;
-
-      impureEnvVars =
-        lib.fetchers.proxyImpureEnvVars
-        ++ impureEnvVars
-        ++ [
-          # This variable allows the user to pass additional options to curl
-          "NIX_CURL_FLAGS"
-        ];
-    };
-
-  fetchPianoteqTrial =
-    { name, hash }:
-    fetchWithCurlScript {
-      inherit name hash;
-      script = ''
-        html=$(
-          "''${curl[@]}" --silent --request GET \
-            --cookie cookies \
-            --header "accept: */*" \
-            'https://www.modartt.com/try?file=${name}'
-        )
-
-        signature="$(echo "$html" | ${htmlq}/bin/htmlq '#download-form' --attribute action | cut -f2 -d'&' | cut -f2 -d=)"
-
-        json=$(
-          "''${curl[@]}" --silent --request POST \
-          --cookie cookies \
-          --header "modartt-json: request" \
-          --header "origin: https://www.modartt.com" \
-          --header "content-type: application/json; charset=UTF-8" \
-          --header "accept: application/json, text/javascript, */*" \
-          --data-raw '{"file": "${name}", "get": "url", "signature": "'"$signature"'"}' \
-          https://www.modartt.com/api/0/download
-        )
-
-        url=$(echo $json | ${jq}/bin/jq -r .url)
-        if [ "$url" == "null"  ]; then
-          echo "Could not get download URL, open an issue on https://github.com/NixOS/nixpkgs"
-          return 1
-        fi
-        "''${curl[@]}" --progress-bar --cookie cookies -o $out "$url"
-      '';
-    };
-
-  fetchPianoteqWithLogin =
-    { name, hash }:
-    fetchWithCurlScript {
-      inherit name hash;
-
-      impureEnvVars = [
-        "NIX_MODARTT_USERNAME"
-        "NIX_MODARTT_PASSWORD"
-      ];
-
-      script = ''
-        if [ -z "''${NIX_MODARTT_USERNAME}" -o -z "''${NIX_MODARTT_PASSWORD}" ]; then
-          echo "Error: Downloading a personal Pianoteq instance requires the nix building process (nix-daemon in multi user mode) to have the NIX_MODARTT_USERNAME and NIX_MODARTT_PASSWORD env vars set." >&2
-          exit 1
-        fi
-
-        "''${curl[@]}" -s -o /dev/null "https://www.modartt.com/user_area"
-
-        ${jq}/bin/jq -n "{connect: 1, login: \"''${NIX_MODARTT_USERNAME}\", password: \"''${NIX_MODARTT_PASSWORD}\"}" > login.json
-
-        "''${curl[@]}" --silent --request POST \
-          --cookie cookies \
-          --referer "https://www.modartt.com/user_area" \
-          --header "modartt-json: request" \
-          --header "origin: https://www.modartt.com" \
-          --header "content-type: application/json; charset=UTF-8" \
-          --header "accept: application/json, text/javascript, */*" \
-          --data @login.json \
-          https://www.modartt.com/api/0/session
-
-        json=$(
-          "''${curl[@]}" --silent --request POST \
-          --cookie cookies \
-          --header "modartt-json: request" \
-          --header "origin: https://www.modartt.com" \
-          --header "content-type: application/json; charset=UTF-8" \
-          --header "accept: application/json, text/javascript, */*" \
-          --data-raw '{"file": "${name}", "get": "url"}' \
-          https://www.modartt.com/api/0/download
-        )
-
-        url=$(echo $json | ${jq}/bin/jq -r .url)
-        "''${curl[@]}" --progress-bar --cookie cookies -o $out "$url"
-      '';
-    };
-
-  version6 = "6.7.3";
-  version7 = "7.5.4";
-  version8 = "8.4.0";
-  version9 = "9.1.2";
-
-  mkStandard =
-    version: hash:
-    mkPianoteq {
-      name = "standard";
-      mainProgram = "Pianoteq ${lib.versions.major version}";
-      startupWMClass = "Pianoteq";
-      inherit version;
-      src = fetchPianoteqWithLogin {
-        name = "pianoteq_linux_v${versionForFile version}.7z";
-        inherit hash;
-      };
-    };
-  mkStage =
-    version: hash:
-    mkPianoteq {
-      name = "stage";
-      mainProgram = "Pianoteq ${lib.versions.major version} STAGE";
-      startupWMClass = "Pianoteq STAGE";
-      inherit version;
-      src = fetchPianoteqWithLogin {
-        name = "pianoteq_stage_linux_v${versionForFile version}.7z";
-        inherit hash;
-      };
-    };
-  mkStandardTrial =
-    version: hash:
-    mkPianoteq {
-      name = "standard-trial";
-      mainProgram = "Pianoteq ${lib.versions.major version}";
-      startupWMClass = "Pianoteq Trial";
-      inherit version;
-      src = fetchPianoteqTrial {
-        name = "pianoteq_linux_trial_v${versionForFile version}.7z";
-        inherit hash;
-      };
-    };
-  mkStageTrial =
-    version: hash:
-    mkPianoteq {
-      name = "stage-trial";
-      mainProgram = "Pianoteq ${lib.versions.major version} STAGE";
-      startupWMClass = "Pianoteq STAGE Trial";
-      inherit version;
-      src = fetchPianoteqTrial {
-        name = "pianoteq_stage_linux_trial_v${versionForFile version}.7z";
-        inherit hash;
-      };
-    };
-  mkTrial9 =
-    hash:
-    mkPianoteq {
-      name = "trial";
-      version = version9;
-      mainProgram = "Pianoteq 9";
-      startupWMClass = "Pianoteq Trial";
-      src = fetchPianoteqTrial {
-        name = "pianoteq_trial_v${versionForFile version9}.tar.xz";
-        inherit hash;
-      };
-    };
-  mkStage9 =
-    hash:
-    mkPianoteq {
-      name = "stage";
-      version = version9;
-      mainProgram = "Pianoteq 9 STAGE";
-      startupWMClass = "Pianoteq STAGE";
-      src = fetchPianoteqWithLogin {
-        name = "pianoteq_setup_v${versionForFile version9}.tar.xz";
-        inherit hash;
-      };
-    };
-in
-{
-  trial_9 = mkTrial9 "sha256-1ofPL6F12Gv+k2rZBadOa5Iyukuji6vdww87ufdKjM8=";
-  stage_9 = mkStage9 "sha256-Jvm/AhBwgj5INW8U48rJjgDB7j/Z1VnYKczvtrpl/AY=";
-
-  standard_8 = mkStandard version8 "sha256-ZDGB/SOOz+sWz7P+sNzyaipEH452n8zq5LleO3ztSXc=";
-  stage_8 = mkStage version8 "";
-  standard-trial_8 = mkStandardTrial version8 "sha256-K3LbAWxciXt9hVAyRayxSoE/IYJ38Fd03+j0s7ZsMuw=";
-  stage-trial_8 = mkStageTrial version8 "sha256-k0p7SnkEq90bqIlT7PTYAQuhKEDVi+srHwYrpMUtIbM=";
-
-  standard_7 = mkStandard version7 "sha256-TA9CiuT21fQedlMUGz7bNNxYun5ArmRjvIxjOGqXDCs=";
-  stage_7 = mkStage version7 "";
-  standard-trial_7 = mkStandardTrial version7 "sha256-3a3+SKTEhvDtqK5Kg4E6KiLvn5+j6JN6ntIb72u2bdQ=";
-  stage-trial_7 = mkStageTrial version7 "sha256-ybtq+hjnaQxpLxv2KE0ZcbQXtn5DJJsnMwCmh3rlrIc=";
-
-  standard_6 = mkStandard version6 "sha256-u6ZNpmHFVOk+r+6Q8OURSfAi41cxMoDvaEXrTtHEAVY=";
-  stage_6 = mkStage version6 "";
-  standard-trial_6 = mkStandardTrial version6 "sha256-nHTAqosOJqC0VnRw2/xVpZ6y02vvau6CgfNmgiN/AHs=";
-  stage-trial_6 = mkStageTrial version6 "sha256-zrv0c/Mxt1EysR7ZvmxtksXAF5MyXTFMNj4KAdO3QnE=";
-}
diff --git a/pkgs/applications/audio/pianoteq/pianoteq.svg b/pkgs/applications/audio/pianoteq/pianoteq.svg
deleted file mode 100644
index 0e410d0ff8d0..000000000000
--- a/pkgs/applications/audio/pianoteq/pianoteq.svg
+++ /dev/null
@@ -1,116 +0,0 @@
-<?xml version="1.0" encoding="UTF-8" standalone="no"?>
-<!-- Created with Inkscape (http://www.inkscape.org/) -->
-
-<svg
-   width="1000"
-   height="1000"
-   viewBox="0 0 264.58333 264.58334"
-   version="1.1"
-   id="svg5"
-   inkscape:version="1.1 (c4e8f9e, 2021-05-24)"
-   sodipodi:docname="Pianoteq macOS app icon.svg"
-   xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
-   xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
-   xmlns:xlink="http://www.w3.org/1999/xlink"
-   xmlns="http://www.w3.org/2000/svg"
-   xmlns:svg="http://www.w3.org/2000/svg">
-  <sodipodi:namedview
-     id="namedview7"
-     pagecolor="#ffffff"
-     bordercolor="#666666"
-     borderopacity="1.0"
-     inkscape:pageshadow="2"
-     inkscape:pageopacity="0.0"
-     inkscape:pagecheckerboard="0"
-     inkscape:document-units="mm"
-     showgrid="false"
-     units="px"
-     inkscape:snap-global="false"
-     inkscape:zoom="0.55678311"
-     inkscape:cx="387.04479"
-     inkscape:cy="561.25984"
-     inkscape:window-width="1960"
-     inkscape:window-height="1125"
-     inkscape:window-x="780"
-     inkscape:window-y="181"
-     inkscape:window-maximized="0"
-     inkscape:current-layer="layer1" />
-  <defs
-     id="defs2">
-    <linearGradient
-       inkscape:collect="always"
-       id="linearGradient79">
-      <stop
-         style="stop-color:#1b579e;stop-opacity:1"
-         offset="0"
-         id="stop75" />
-      <stop
-         style="stop-color:#002146;stop-opacity:1"
-         offset="1"
-         id="stop77" />
-    </linearGradient>
-    <linearGradient
-       inkscape:collect="always"
-       xlink:href="#linearGradient79"
-       id="linearGradient81"
-       x1="-73.180801"
-       y1="67.478401"
-       x2="103.1184"
-       y2="264.6864"
-       gradientUnits="userSpaceOnUse"
-       gradientTransform="translate(117.76853,-32.76193)" />
-    <filter
-       style="color-interpolation-filters:sRGB;"
-       inkscape:label="Drop Shadow"
-       id="filter9691"
-       x="-0.019462447"
-       y="-0.019425019"
-       width="1.0486367"
-       height="1.0497548">
-      <feFlood
-         flood-opacity="0.27451"
-         flood-color="rgb(0,0,0)"
-         result="flood"
-         id="feFlood9681" />
-      <feComposite
-         in="flood"
-         in2="SourceGraphic"
-         operator="in"
-         result="composite1"
-         id="feComposite9683" />
-      <feGaussianBlur
-         in="composite1"
-         stdDeviation="2"
-         result="blur"
-         id="feGaussianBlur9685" />
-      <feOffset
-         dx="2.39521"
-         dy="2.69461"
-         result="offset"
-         id="feOffset9687" />
-      <feComposite
-         in="SourceGraphic"
-         in2="offset"
-         operator="over"
-         result="composite2"
-         id="feComposite9689" />
-    </filter>
-  </defs>
-  <g
-     inkscape:label="Calque 1"
-     inkscape:groupmode="layer"
-     id="layer1">
-    <rect
-       style="fill:url(#linearGradient81);fill-opacity:1;stroke-width:0.264583;filter:url(#filter9691)"
-       id="rect43"
-       width="246.6288"
-       height="247.104"
-       x="8.9477348"
-       y="8.5804749"
-       ry="55.5984" />
-    <path
-       style="display:inline;fill:#ffffff;fill-opacity:1;fill-rule:nonzero;stroke:#f2f2f2;stroke-width:0.79375;stroke-miterlimit:4;stroke-dasharray:none"
-       d="m 57.571897,38.584169 -0.432206,49.706154 c -0.01643,2.541563 0.73098,6.308484 1.728908,8.644552 l 29.823694,70.020845 c 0.997959,2.33702 1.728905,6.103 1.728905,8.64457 v 42.7905 5.18674 h 13.399052 v -9.07678 -41.49384 c 0,-2.5425 -0.74515,-6.73408 -1.72891,-9.07677 L 73.132109,94.773742 c -0.983783,-2.342684 -1.702961,-6.534987 -1.728908,-9.07678 L 70.538748,38.584169 Z m 54.028433,0 v 49.706154 c -0.0122,2.541804 0.73091,6.307531 1.72892,8.644552 l 29.82369,70.020845 c 0.99555,2.33702 1.7289,6.10182 1.7289,8.64457 v 42.7905 5.18674 h 13.39904 v -9.07678 -41.49384 c 0,-2.54085 -0.74504,-6.73314 -1.7289,-9.07677 L 127.16051,94.773742 c -0.98371,-2.342684 -1.69823,-6.535929 -1.7289,-9.07678 l -0.4322,-47.112793 z m 51.43506,0 -0.4322,49.706154 c -0.0145,2.541804 0.73092,6.307531 1.72892,8.644552 l 29.8237,70.020845 c 0.99796,2.33702 1.72892,6.10182 1.72892,8.64457 v 42.7905 5.18674 h 13.39904 v -9.07678 -41.49384 c 0,-2.54085 -0.74734,-6.73314 -1.7289,-9.07677 L 178.5956,94.773742 c -0.98382,-2.342684 -1.70296,-6.535929 -1.72892,-9.07678 L 176.00224,38.584169 Z M 82.208865,78.349097 c -4.992071,0 -8.644549,4.079046 -8.644549,9.076769 0,4.999387 3.652478,9.076791 8.644549,9.076791 4.980272,0 9.07678,-4.077404 9.07678,-9.076791 0,-4.997723 -4.096508,-9.076769 -9.07678,-9.076769 z m 54.460655,0 c -4.98969,0 -9.07677,4.079287 -9.07677,9.076769 0,4.994908 4.08708,9.076791 9.07677,9.076791 4.98263,0 9.07678,-4.081883 9.07678,-9.076791 0,-4.997482 -4.09415,-9.076769 -9.07678,-9.076769 z m 51.00284,0 c -4.98971,0 -8.64455,4.079287 -8.64455,9.076769 0,4.994908 3.65484,9.076791 8.64455,9.076791 4.98498,0 9.07678,-4.081883 9.07678,-9.076791 0,-4.997482 -4.0918,-9.076769 -9.07678,-9.076769 z M 79.183276,164.79459 c -4.982626,0 -8.644557,4.0781 -8.644557,9.07679 0,4.99393 3.661931,9.07676 8.644557,9.07676 4.992059,0 9.07677,-4.08283 9.07677,-9.07676 0,-4.99869 -4.084711,-9.07679 -9.07677,-9.07679 z m 54.460654,0 c -4.97556,0 -9.07677,4.07622 -9.07677,9.07679 0,4.99748 4.10121,9.07676 9.07677,9.07676 4.99207,0 9.07678,-4.07928 9.07678,-9.07676 0,-5.00057 -4.08471,-9.07679 -9.07678,-9.07679 z m 51.00285,0 c -4.99208,0 -8.64456,4.07622 -8.64456,9.07679 0,4.99748 3.65248,9.07676 8.64456,9.07676 4.98734,0 9.07677,-4.07928 9.07677,-9.07676 0,-5.00057 -4.08943,-9.07679 -9.07677,-9.07679 z"
-       id="path2997-3-6" />
-  </g>
-</svg>
diff --git a/pkgs/by-name/pi/pianoteq/package.nix b/pkgs/by-name/pi/pianoteq/package.nix
new file mode 100644
index 000000000000..539ec5765df6
--- /dev/null
+++ b/pkgs/by-name/pi/pianoteq/package.nix
@@ -0,0 +1,366 @@
+{
+  lib,
+  stdenv,
+  alsa-lib,
+  autoPatchelfHook,
+  copyDesktopItems,
+  curl,
+  freetype,
+  htmlq,
+  jq,
+  libglvnd,
+  librsvg,
+  makeDesktopItem,
+  makeWrapper,
+  p7zip,
+  gnutar,
+  writeShellScript,
+}:
+let
+  versionForFile = v: builtins.replaceStrings [ "." ] [ "" ] v;
+
+  archdirs =
+    if stdenv.hostPlatform.isx86_64 then
+      [
+        "x86-64bit"
+        "amd64"
+      ]
+    else if stdenv.hostPlatform.isAarch64 then
+      [
+        "arm-64bit"
+        "arm"
+      ]
+    else
+      throw "unsupported platform";
+
+  mkPianoteq =
+    {
+      name,
+      mainProgram,
+      startupWMClass,
+      src,
+      version,
+      ...
+    }:
+    stdenv.mkDerivation (finalAttrs: {
+      inherit src version;
+
+      pname = "pianoteq-${name}";
+
+      unpackPhase =
+        if lib.hasSuffix ".7z" src then
+          ''
+            ${p7zip}/bin/7z x $src
+          ''
+        else if lib.hasSuffix ".tar.xz" src then
+          ''
+            ${gnutar}/bin/tar -xf $src
+          ''
+        else
+          throw "unexpected file format";
+
+      nativeBuildInputs = [
+        autoPatchelfHook
+        copyDesktopItems
+        makeWrapper
+        librsvg
+      ];
+
+      buildInputs = [
+        (lib.getLib stdenv.cc.cc) # libgcc_s.so.1, libstdc++.so.6
+        alsa-lib # libasound.so.2
+        freetype # libfreetype.so.6
+        libglvnd # libGL.so.1
+      ];
+
+      desktopItems = [
+        (makeDesktopItem {
+          name = finalAttrs.pname;
+          exec = ''"${mainProgram}"'';
+          desktopName = mainProgram;
+          icon = "pianoteq";
+          comment = finalAttrs.meta.description;
+          categories = [
+            "AudioVideo"
+            "Audio"
+            "Recorder"
+          ];
+          startupNotify = false;
+          inherit startupWMClass;
+        })
+      ];
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out/bin
+        mv -t $out/bin ${builtins.concatStringsSep " " (map (dir: "Pianoteq*/${dir}/*") archdirs)}
+        install -Dm644 ${./pianoteq.svg} $out/share/icons/hicolor/scalable/apps/pianoteq.svg
+        for size in 16 22 32 48 64 128 256; do
+          dir=$out/share/icons/hicolor/"$size"x"$size"/apps
+          mkdir -p $dir
+          rsvg-convert \
+            --keep-aspect-ratio \
+            --width $size \
+            --height $size \
+            --output $dir/pianoteq.png \
+            ${./pianoteq.svg}
+        done
+        runHook postInstall
+      '';
+
+      meta = {
+        homepage = "https://www.modartt.com/pianoteq";
+        description = "Software synthesizer that features real-time MIDI-control of digital physically modeled pianos and related instruments";
+        license = lib.licenses.unfree;
+        inherit mainProgram;
+        platforms = [
+          "x86_64-linux"
+          "aarch64-linux"
+        ];
+        maintainers = with lib.maintainers; [
+          mausch
+          ners
+        ];
+        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      };
+    });
+
+  fetchWithCurlScript =
+    {
+      name,
+      hash,
+      script,
+      impureEnvVars ? [ ],
+    }:
+    stdenv.mkDerivation {
+      inherit name;
+      builder = writeShellScript "builder.sh" ''
+        curlVersion=$(${curl}/bin/curl -V | head -1 | cut -d' ' -f2)
+
+        # Curl flags to handle redirects, not use EPSV, handle cookies for
+        # servers to need them during redirects, and work on SSL without a
+        # certificate (this isn't a security problem because we check the
+        # cryptographic hash of the output anyway).
+        curl=(
+            ${curl}/bin/curl
+            --location
+            --max-redirs 20
+            --retry 3
+            --disable-epsv
+            --cookie-jar cookies
+            --insecure
+            --user-agent "curl/$curlVersion Nixpkgs/${lib.trivial.release}"
+            $NIX_CURL_FLAGS
+        )
+
+        ${script}
+
+      '';
+      nativeBuildInputs = [ curl ];
+      outputHashAlgo = "sha256";
+      outputHash = hash;
+
+      impureEnvVars =
+        lib.fetchers.proxyImpureEnvVars
+        ++ impureEnvVars
+        ++ [
+          # This variable allows the user to pass additional options to curl
+          "NIX_CURL_FLAGS"
+        ];
+    };
+
+  fetchPianoteqTrial =
+    { name, hash }:
+    fetchWithCurlScript {
+      inherit name hash;
+      script = ''
+        html=$(
+          "''${curl[@]}" --silent --request GET \
+            --cookie cookies \
+            --header "accept: */*" \
+            'https://www.modartt.com/try?file=${name}'
+        )
+
+        signature="$(echo "$html" | ${htmlq}/bin/htmlq '#download-form' --attribute action | cut -f2 -d'&' | cut -f2 -d=)"
+
+        json=$(
+          "''${curl[@]}" --silent --request POST \
+          --cookie cookies \
+          --header "modartt-json: request" \
+          --header "origin: https://www.modartt.com" \
+          --header "content-type: application/json; charset=UTF-8" \
+          --header "accept: application/json, text/javascript, */*" \
+          --data-raw '{"file": "${name}", "get": "url", "signature": "'"$signature"'"}' \
+          https://www.modartt.com/api/0/download
+        )
+
+        url=$(echo $json | ${jq}/bin/jq -r .url)
+        if [ "$url" == "null"  ]; then
+          echo "Could not get download URL, open an issue on https://github.com/NixOS/nixpkgs"
+          return 1
+        fi
+        "''${curl[@]}" --progress-bar --cookie cookies -o $out "$url"
+      '';
+    };
+
+  fetchPianoteqWithLogin =
+    { name, hash }:
+    fetchWithCurlScript {
+      inherit name hash;
+
+      impureEnvVars = [
+        "NIX_MODARTT_USERNAME"
+        "NIX_MODARTT_PASSWORD"
+      ];
+
+      script = ''
+        if [ -z "''${NIX_MODARTT_USERNAME}" -o -z "''${NIX_MODARTT_PASSWORD}" ]; then
+          echo "Error: Downloading a personal Pianoteq instance requires the nix building process (nix-daemon in multi user mode) to have the NIX_MODARTT_USERNAME and NIX_MODARTT_PASSWORD env vars set." >&2
+          exit 1
+        fi
+
+        "''${curl[@]}" -s -o /dev/null "https://www.modartt.com/user_area"
+
+        ${jq}/bin/jq -n "{connect: 1, login: \"''${NIX_MODARTT_USERNAME}\", password: \"''${NIX_MODARTT_PASSWORD}\"}" > login.json
+
+        "''${curl[@]}" --silent --request POST \
+          --cookie cookies \
+          --referer "https://www.modartt.com/user_area" \
+          --header "modartt-json: request" \
+          --header "origin: https://www.modartt.com" \
+          --header "content-type: application/json; charset=UTF-8" \
+          --header "accept: application/json, text/javascript, */*" \
+          --data @login.json \
+          https://www.modartt.com/api/0/session
+
+        json=$(
+          "''${curl[@]}" --silent --request POST \
+          --cookie cookies \
+          --header "modartt-json: request" \
+          --header "origin: https://www.modartt.com" \
+          --header "content-type: application/json; charset=UTF-8" \
+          --header "accept: application/json, text/javascript, */*" \
+          --data-raw '{"file": "${name}", "get": "url"}' \
+          https://www.modartt.com/api/0/download
+        )
+
+        url=$(echo $json | ${jq}/bin/jq -r .url)
+        "''${curl[@]}" --progress-bar --cookie cookies -o $out "$url"
+      '';
+    };
+
+  version6 = "6.7.3";
+  version7 = "7.5.4";
+  version8 = "8.4.0";
+  version9 = "9.1.2";
+
+  mkStandard =
+    version: hash:
+    mkPianoteq {
+      name = "standard";
+      mainProgram = "Pianoteq ${lib.versions.major version}";
+      startupWMClass = "Pianoteq";
+      inherit version;
+      src = fetchPianoteqWithLogin {
+        name = "pianoteq_linux_v${versionForFile version}.7z";
+        inherit hash;
+      };
+    };
+  mkStage =
+    version: hash:
+    mkPianoteq {
+      name = "stage";
+      mainProgram = "Pianoteq ${lib.versions.major version} STAGE";
+      startupWMClass = "Pianoteq STAGE";
+      inherit version;
+      src = fetchPianoteqWithLogin {
+        name = "pianoteq_stage_linux_v${versionForFile version}.7z";
+        inherit hash;
+      };
+    };
+  mkStandardTrial =
+    version: hash:
+    mkPianoteq {
+      name = "standard-trial";
+      mainProgram = "Pianoteq ${lib.versions.major version}";
+      startupWMClass = "Pianoteq Trial";
+      inherit version;
+      src = fetchPianoteqTrial {
+        name = "pianoteq_linux_trial_v${versionForFile version}.7z";
+        inherit hash;
+      };
+    };
+  mkStageTrial =
+    version: hash:
+    mkPianoteq {
+      name = "stage-trial";
+      mainProgram = "Pianoteq ${lib.versions.major version} STAGE";
+      startupWMClass = "Pianoteq STAGE Trial";
+      inherit version;
+      src = fetchPianoteqTrial {
+        name = "pianoteq_stage_linux_trial_v${versionForFile version}.7z";
+        inherit hash;
+      };
+    };
+  mkTrial9 =
+    hash:
+    mkPianoteq {
+      name = "trial";
+      version = version9;
+      mainProgram = "Pianoteq 9";
+      startupWMClass = "Pianoteq Trial";
+      src = fetchPianoteqTrial {
+        name = "pianoteq_trial_v${versionForFile version9}.tar.xz";
+        inherit hash;
+      };
+    };
+  mkStage9 =
+    hash:
+    mkPianoteq {
+      name = "stage";
+      version = version9;
+      mainProgram = "Pianoteq 9 STAGE";
+      startupWMClass = "Pianoteq STAGE";
+      src = fetchPianoteqWithLogin {
+        name = "pianoteq_setup_v${versionForFile version9}.tar.xz";
+        inherit hash;
+      };
+    };
+  mkStandard9 =
+    hash:
+    mkPianoteq {
+      name = "standard";
+      version = version9;
+      mainProgram = "Pianoteq 9";
+      startupWMClass = "Pianoteq";
+      src = fetchPianoteqWithLogin {
+        name = "pianoteq_setup_v${versionForFile version9}.tar.xz";
+        inherit hash;
+      };
+    };
+in
+let
+  packages = {
+    trial_9 = mkTrial9 "sha256-1ofPL6F12Gv+k2rZBadOa5Iyukuji6vdww87ufdKjM8=";
+    stage_9 = mkStage9 "sha256-Jvm/AhBwgj5INW8U48rJjgDB7j/Z1VnYKczvtrpl/AY=";
+    standard_9 = mkStandard9 "sha256-Jvm/AhBwgj5INW8U48rJjgDB7j/Z1VnYKczvtrpl/AY=";
+
+    standard_8 = mkStandard version8 "sha256-ZDGB/SOOz+sWz7P+sNzyaipEH452n8zq5LleO3ztSXc=";
+    stage_8 = mkStage version8 "sha256-wuZvyLQ41ZlwlVu5fqGdDW+1GTQWEEXwuCWTSGvmmHY=";
+    standard-trial_8 = mkStandardTrial version8 "sha256-K3LbAWxciXt9hVAyRayxSoE/IYJ38Fd03+j0s7ZsMuw=";
+    stage-trial_8 = mkStageTrial version8 "sha256-k0p7SnkEq90bqIlT7PTYAQuhKEDVi+srHwYrpMUtIbM=";
+
+    standard_7 = mkStandard version7 "sha256-TA9CiuT21fQedlMUGz7bNNxYun5ArmRjvIxjOGqXDCs=";
+    stage_7 = mkStage version7 "sha256-s0K7bc7j5PO0EE9PRwGkP0+352wZUXvIJ64O4r7bQCE=";
+    standard-trial_7 = mkStandardTrial version7 "sha256-3a3+SKTEhvDtqK5Kg4E6KiLvn5+j6JN6ntIb72u2bdQ=";
+    stage-trial_7 = mkStageTrial version7 "sha256-ybtq+hjnaQxpLxv2KE0ZcbQXtn5DJJsnMwCmh3rlrIc=";
+
+    standard_6 = mkStandard version6 "sha256-u6ZNpmHFVOk+r+6Q8OURSfAi41cxMoDvaEXrTtHEAVY=";
+    stage_6 = mkStage version6 "sha256-XoZE/w3VqfRgJsfXzhNgrD54GwR+TZzhB5tD69uEwEs=";
+    standard-trial_6 = mkStandardTrial version6 "sha256-nHTAqosOJqC0VnRw2/xVpZ6y02vvau6CgfNmgiN/AHs=";
+    stage-trial_6 = mkStageTrial version6 "sha256-zrv0c/Mxt1EysR7ZvmxtksXAF5MyXTFMNj4KAdO3QnE=";
+  };
+in
+packages.trial_9.overrideAttrs (old: {
+  passthru = (old.passthru or { }) // packages;
+})
diff --git a/pkgs/by-name/pi/pianoteq/pianoteq.svg b/pkgs/by-name/pi/pianoteq/pianoteq.svg
new file mode 100644
index 000000000000..0e410d0ff8d0
--- /dev/null
+++ b/pkgs/by-name/pi/pianoteq/pianoteq.svg
@@ -0,0 +1,116 @@
+<?xml version="1.0" encoding="UTF-8" standalone="no"?>
+<!-- Created with Inkscape (http://www.inkscape.org/) -->
+
+<svg
+   width="1000"
+   height="1000"
+   viewBox="0 0 264.58333 264.58334"
+   version="1.1"
+   id="svg5"
+   inkscape:version="1.1 (c4e8f9e, 2021-05-24)"
+   sodipodi:docname="Pianoteq macOS app icon.svg"
+   xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
+   xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
+   xmlns:xlink="http://www.w3.org/1999/xlink"
+   xmlns="http://www.w3.org/2000/svg"
+   xmlns:svg="http://www.w3.org/2000/svg">
+  <sodipodi:namedview
+     id="namedview7"
+     pagecolor="#ffffff"
+     bordercolor="#666666"
+     borderopacity="1.0"
+     inkscape:pageshadow="2"
+     inkscape:pageopacity="0.0"
+     inkscape:pagecheckerboard="0"
+     inkscape:document-units="mm"
+     showgrid="false"
+     units="px"
+     inkscape:snap-global="false"
+     inkscape:zoom="0.55678311"
+     inkscape:cx="387.04479"
+     inkscape:cy="561.25984"
+     inkscape:window-width="1960"
+     inkscape:window-height="1125"
+     inkscape:window-x="780"
+     inkscape:window-y="181"
+     inkscape:window-maximized="0"
+     inkscape:current-layer="layer1" />
+  <defs
+     id="defs2">
+    <linearGradient
+       inkscape:collect="always"
+       id="linearGradient79">
+      <stop
+         style="stop-color:#1b579e;stop-opacity:1"
+         offset="0"
+         id="stop75" />
+      <stop
+         style="stop-color:#002146;stop-opacity:1"
+         offset="1"
+         id="stop77" />
+    </linearGradient>
+    <linearGradient
+       inkscape:collect="always"
+       xlink:href="#linearGradient79"
+       id="linearGradient81"
+       x1="-73.180801"
+       y1="67.478401"
+       x2="103.1184"
+       y2="264.6864"
+       gradientUnits="userSpaceOnUse"
+       gradientTransform="translate(117.76853,-32.76193)" />
+    <filter
+       style="color-interpolation-filters:sRGB;"
+       inkscape:label="Drop Shadow"
+       id="filter9691"
+       x="-0.019462447"
+       y="-0.019425019"
+       width="1.0486367"
+       height="1.0497548">
+      <feFlood
+         flood-opacity="0.27451"
+         flood-color="rgb(0,0,0)"
+         result="flood"
+         id="feFlood9681" />
+      <feComposite
+         in="flood"
+         in2="SourceGraphic"
+         operator="in"
+         result="composite1"
+         id="feComposite9683" />
+      <feGaussianBlur
+         in="composite1"
+         stdDeviation="2"
+         result="blur"
+         id="feGaussianBlur9685" />
+      <feOffset
+         dx="2.39521"
+         dy="2.69461"
+         result="offset"
+         id="feOffset9687" />
+      <feComposite
+         in="SourceGraphic"
+         in2="offset"
+         operator="over"
+         result="composite2"
+         id="feComposite9689" />
+    </filter>
+  </defs>
+  <g
+     inkscape:label="Calque 1"
+     inkscape:groupmode="layer"
+     id="layer1">
+    <rect
+       style="fill:url(#linearGradient81);fill-opacity:1;stroke-width:0.264583;filter:url(#filter9691)"
+       id="rect43"
+       width="246.6288"
+       height="247.104"
+       x="8.9477348"
+       y="8.5804749"
+       ry="55.5984" />
+    <path
+       style="display:inline;fill:#ffffff;fill-opacity:1;fill-rule:nonzero;stroke:#f2f2f2;stroke-width:0.79375;stroke-miterlimit:4;stroke-dasharray:none"
+       d="m 57.571897,38.584169 -0.432206,49.706154 c -0.01643,2.541563 0.73098,6.308484 1.728908,8.644552 l 29.823694,70.020845 c 0.997959,2.33702 1.728905,6.103 1.728905,8.64457 v 42.7905 5.18674 h 13.399052 v -9.07678 -41.49384 c 0,-2.5425 -0.74515,-6.73408 -1.72891,-9.07677 L 73.132109,94.773742 c -0.983783,-2.342684 -1.702961,-6.534987 -1.728908,-9.07678 L 70.538748,38.584169 Z m 54.028433,0 v 49.706154 c -0.0122,2.541804 0.73091,6.307531 1.72892,8.644552 l 29.82369,70.020845 c 0.99555,2.33702 1.7289,6.10182 1.7289,8.64457 v 42.7905 5.18674 h 13.39904 v -9.07678 -41.49384 c 0,-2.54085 -0.74504,-6.73314 -1.7289,-9.07677 L 127.16051,94.773742 c -0.98371,-2.342684 -1.69823,-6.535929 -1.7289,-9.07678 l -0.4322,-47.112793 z m 51.43506,0 -0.4322,49.706154 c -0.0145,2.541804 0.73092,6.307531 1.72892,8.644552 l 29.8237,70.020845 c 0.99796,2.33702 1.72892,6.10182 1.72892,8.64457 v 42.7905 5.18674 h 13.39904 v -9.07678 -41.49384 c 0,-2.54085 -0.74734,-6.73314 -1.7289,-9.07677 L 178.5956,94.773742 c -0.98382,-2.342684 -1.70296,-6.535929 -1.72892,-9.07678 L 176.00224,38.584169 Z M 82.208865,78.349097 c -4.992071,0 -8.644549,4.079046 -8.644549,9.076769 0,4.999387 3.652478,9.076791 8.644549,9.076791 4.980272,0 9.07678,-4.077404 9.07678,-9.076791 0,-4.997723 -4.096508,-9.076769 -9.07678,-9.076769 z m 54.460655,0 c -4.98969,0 -9.07677,4.079287 -9.07677,9.076769 0,4.994908 4.08708,9.076791 9.07677,9.076791 4.98263,0 9.07678,-4.081883 9.07678,-9.076791 0,-4.997482 -4.09415,-9.076769 -9.07678,-9.076769 z m 51.00284,0 c -4.98971,0 -8.64455,4.079287 -8.64455,9.076769 0,4.994908 3.65484,9.076791 8.64455,9.076791 4.98498,0 9.07678,-4.081883 9.07678,-9.076791 0,-4.997482 -4.0918,-9.076769 -9.07678,-9.076769 z M 79.183276,164.79459 c -4.982626,0 -8.644557,4.0781 -8.644557,9.07679 0,4.99393 3.661931,9.07676 8.644557,9.07676 4.992059,0 9.07677,-4.08283 9.07677,-9.07676 0,-4.99869 -4.084711,-9.07679 -9.07677,-9.07679 z m 54.460654,0 c -4.97556,0 -9.07677,4.07622 -9.07677,9.07679 0,4.99748 4.10121,9.07676 9.07677,9.07676 4.99207,0 9.07678,-4.07928 9.07678,-9.07676 0,-5.00057 -4.08471,-9.07679 -9.07678,-9.07679 z m 51.00285,0 c -4.99208,0 -8.64456,4.07622 -8.64456,9.07679 0,4.99748 3.65248,9.07676 8.64456,9.07676 4.98734,0 9.07677,-4.07928 9.07677,-9.07676 0,-5.00057 -4.08943,-9.07679 -9.07677,-9.07679 z"
+       id="path2997-3-6" />
+  </g>
+</svg>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2df4931b1f0e..09a289345115 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9197,8 +9197,6 @@ with pkgs;
       ;
   };
 
-  pianoteq = callPackage ../applications/audio/pianoteq { };
-
   pidginPackages = recurseIntoAttrs (
     callPackage ../applications/networking/instant-messengers/pidgin/pidgin-plugins { }
   );
