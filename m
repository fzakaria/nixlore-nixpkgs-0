From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luxtorpeda: init at 76.2.0
Date: Mon, 02 Nov 2026 18:50:15 +0000
Message-ID: <504250.r5741659502@nixpkgs.nixlore.dev>
In-Reply-To: <504250@nixpkgs.nixlore.dev>
References: <504250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504250#pullrequestreview-5741659502
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please bump your branch and apply this diff, then rebase and I'll get it merged.

Renamed the package. Changed the source. Modernized it a bit. Also changed the display name override to do this instead: `pkgs.luxtorpeda.overrideAttrs { steamDisplayName = "Lux Custom"; }`

``` diff
diff --git a/pkgs/by-name/lu/luxtorpeda-bin/package.nix b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
new file mode 100644
index 000000000000..fcdec9c75f0e
--- /dev/null
+++ b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "luxtorpeda-bin";
+  version = "77.1.0";
+
+  src = fetchzip {
+    url = "https://codeberg.org/luxtorpeda/luxtorpeda/releases/download/v${finalAttrs.version}/luxtorpeda-v${finalAttrs.version}.tar.xz";
+    hash = "sha256-9UR+VRDvyUIBHr9j0+pdi3qtK6M878QsaDhwb2oe7ow=";
+  };
+
+  outputs = [
+    "out"
+    "steamcompattool"
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    echo "${finalAttrs.pname} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out
+
+    mkdir $steamcompattool
+    ln -s $src/* $steamcompattool
+    rm $steamcompattool/compatibilitytool.vdf
+    cp $src/compatibilitytool.vdf $steamcompattool
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
+      --replace-fail "Luxtorpeda" "$steamDisplayName"
+  '';
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontUnpack = true;
+
+  # Can be overridden to alter the display name in Steam
+  steamDisplayName = "Luxtorpeda";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Steam Play compatibility tool to run games using native Linux engines (for use with programs.steam.extraCompatPackages)";
+    homepage = "https://luxtorpeda.org";
+    changelog = "https://codeberg.org/luxtorpeda/luxtorpeda/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ neovim-btw ];
+    platforms = [ "x86_64-linux" ];
+    downloadPage = "https://codeberg.org/luxtorpeda/luxtorpeda";
+  };
+})
diff --git a/pkgs/by-name/lu/luxtorpeda/package.nix b/pkgs/by-name/lu/luxtorpeda/package.nix
deleted file mode 100644
index 7ac66f3f606b..000000000000
--- a/pkgs/by-name/lu/luxtorpeda/package.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  writeScript,
-  autoPatchelfHook,
-  xz,
-  libGL,
-  libx11,
-  libxcursor,
-  libxinerama,
-  libxext,
-  libxrandr,
-  libxrender,
-  libxi,
-  libxfixes,
-  libxkbcommon,
-  vulkan-loader,
-  alsa-lib,
-  libpulseaudio,
-  udev,
-  dbus,
-  speechd,
-  fontconfig,
-  steamDisplayName ? "Luxtorpeda",
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "luxtorpeda";
-  version = "76.2.0";
-
-  src = fetchzip {
-    url = "https://github.com/luxtorpeda-dev/luxtorpeda/releases/download/v${finalAttrs.version}/luxtorpeda-v${finalAttrs.version}.tar.xz";
-    hash = "sha256-l1q+/+5TvSIvyEkVGNRKnGWygRjqXzj4bKfZfk9Zrd4=";
-  };
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
-  buildInputs = [
-    xz
-    libGL
-    libx11
-    libxcursor
-    libxinerama
-    libxext
-    libxrandr
-    libxrender
-    libxi
-    libxfixes
-    libxkbcommon
-    vulkan-loader
-    alsa-lib
-    libpulseaudio
-    udev
-    dbus
-    speechd
-    fontconfig
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  outputs = [
-    "out"
-    "steamcompattool"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    echo "${finalAttrs.pname} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out
-
-    mkdir -p $steamcompattool
-    cp -r . $steamcompattool/
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
-      --replace-fail "Luxtorpeda" "${steamDisplayName}"
-  '';
-
-  passthru.updateScript = writeScript "update-luxtorpeda" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl jq common-updater-scripts
-    repo="https://api.github.com/repos/luxtorpeda-dev/luxtorpeda/releases"
-    version="$(curl -sL ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$repo" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output | sed 's/^v//')"
-    update-source-version luxtorpeda "$version"
-  '';
-
-  meta = {
-    description = "Steam Play compatibility tool to run games using native Linux engines (for use with programs.steam.extraCompatPackages)";
-    homepage = "https://luxtorpeda.org";
-    downloadPage = "https://codeberg.org/luxtorpeda/luxtorpeda";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ neovim-btw ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-})
```
