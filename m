From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] space-rabbit: init at 2.1.5
Date: Sat, 08 Aug 2026 18:00:30 +0000
Message-ID: <550543.patch.74cc184924ab@nixpkgs.nixlore.dev>
In-Reply-To: <550543@nixpkgs.nixlore.dev>
References: <550543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550543/commits/74cc184924abb2ca6622b419f89137ee7a6e411f
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/sp/space-rabbit/package.nix | 91 ++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/sp/space-rabbit/package.nix

diff --git a/pkgs/by-name/sp/space-rabbit/package.nix b/pkgs/by-name/sp/space-rabbit/package.nix
new file mode 100644
index 000000000000..a978613825c5
--- /dev/null
+++ b/pkgs/by-name/sp/space-rabbit/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  swiftPackages,
+}:
+
+let
+  inherit (swiftPackages) stdenv swift;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "space-rabbit";
+  version = "2.1.5";
+
+  src = fetchFromGitHub {
+    owner = "tahul";
+    repo = "space-rabbit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RGA0/BiMoDnIqD3gr+jxBthny1+BKlVUC6hs7rrApyY=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    swift
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    # The upstream icon is generated at build time by an AppKit script that
+    # needs a graphical session, so it cannot run in the headless sandbox.
+    # Remove the icon reference; the app is a menu bar agent (LSUIElement)
+    # and needs no bundle icon.
+    sed --in-place \
+      '/<key>CFBundleIconFile<\/key>/,+1d' \
+      App/Info.plist
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    swiftTarget=${stdenv.hostPlatform.darwinArch}-apple-macosx15.0
+
+    make \
+      VERSION=${finalAttrs.version} \
+      SWIFT_TARGET="$swiftTarget" \
+      spacerabbit verify-macos-min
+
+    swiftc -O -target "$swiftTarget" \
+      -o validate-localizations \
+      Tools/Localization/Validate.swift
+    ./validate-localizations App/Resources App
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    app="$out/Applications/Space Rabbit.app"
+
+    mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources" "$out/bin"
+    install -Dm755 spacerabbit "$app/Contents/MacOS/spacerabbit"
+    cp -R App/Resources/*.lproj "$app/Contents/Resources/"
+
+    substitute App/Info.plist "$app/Contents/Info.plist" \
+      --replace-fail "__VERSION__" "${finalAttrs.version}" \
+      --replace-fail "__MACOS_MIN__" "15.0"
+
+    printf 'APPL????' > "$app/Contents/PkgInfo"
+
+    # Launch through a wrapper that execs the bundle executable, so
+    # `Bundle.main` resolves to the .app. A bare symlink into $out/bin would
+    # make `Bundle.main` the bin directory, which has no .lproj resources, so
+    # every localized string would fall back to its raw key.
+    makeWrapper "$app/Contents/MacOS/spacerabbit" "$out/bin/space-rabbit"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Instant space switching on macOS";
+    homepage = "https://github.com/tahul/space-rabbit";
+    changelog = "https://github.com/tahul/space-rabbit/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    mainProgram = "space-rabbit";
+    maintainers = with lib.maintainers; [ sheeeng ];
+    platforms = lib.platforms.darwin;
+  };
+})
