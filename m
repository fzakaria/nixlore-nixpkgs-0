From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rex-terminal: init at 1.0.0.2275
Date: Thu, 03 Dec 2026 19:40:42 +0000
Message-ID: <597185.patch.d1f80c233a99@nixpkgs.nixlore.dev>
In-Reply-To: <597185@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185/commits/d1f80c233a9985b4d7c632d8585c311b2d479d8d
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (openai-codex/gpt-6.2-astra)
---
 pkgs/by-name/re/rex-terminal/package.nix | 86 ++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/re/rex-terminal/package.nix

diff --git a/pkgs/by-name/re/rex-terminal/package.nix b/pkgs/by-name/re/rex-terminal/package.nix
new file mode 100644
index 000000000000..e8c659232d2e
--- /dev/null
+++ b/pkgs/by-name/re/rex-terminal/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  rex-server,
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  gitMinimal,
+  xmlstarlet,
+}:
+
+let
+  dmgVersion = version: "${lib.versions.pad 3 version}-${lib.last (lib.splitVersion version)}";
+  releaseBase = "https://blob.superlogical.com/public/rex-app/stable";
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rex-terminal";
+  version = "1.0.0.2275";
+
+  src = fetchurl {
+    url = "${releaseBase}/Rex-${dmgVersion finalAttrs.version}.dmg";
+    hash = "sha256-bDkZ7sG1zKglqY/LvMSTadlmOuCRzz7IHbShTUCkbb0=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  nativeBuildInputs = [ undmg ];
+  sourceRoot = finalAttrs.meta.mainDarwinApp;
+
+  dontConfigure = true;
+  dontBuild = true;
+  # Keep the application and its embedded server signed as shipped
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    app="$out/Applications/${finalAttrs.meta.mainDarwinApp}"
+    mkdir -p "$app" "$out/bin" "$out/share"
+    cp -R . "$app"
+    ln -s "${finalAttrs.passthru.terminfo}/share/terminfo" "$out/share/terminfo"
+
+    cat > "$out/bin/rex-terminal" <<EOF
+    #!${stdenvNoCC.shell}
+    exec /usr/bin/open -a "$app" --args "\$@"
+    EOF
+    chmod +x "$out/bin/rex-terminal"
+
+    runHook postInstall
+  '';
+
+  passthru.terminfo = rex-server.terminfo;
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "rex-terminal-update";
+    runtimeInputs = [
+      common-updater-scripts
+      curl
+      gitMinimal
+      xmlstarlet
+    ];
+    text = ''
+      cd "$(git rev-parse --show-toplevel)"
+      url=$(curl -fsSL --proto '=https' '${releaseBase}/appcast.xml' |
+        xmlstarlet sel -t -v '/rss/channel/item[1]/enclosure/@url')
+      if [[ ! "$url" =~ ^"${releaseBase}/Rex-"([0-9]+\.[0-9]+\.[0-9]+)-([0-9]+)\.dmg$ ]]; then
+        printf 'Unexpected Rex DMG URL: %s\n' "$url" >&2
+        exit 1
+      fi
+      update-source-version rex-terminal "''${BASH_REMATCH[1]}.''${BASH_REMATCH[2]}" --system=aarch64-darwin
+    '';
+  });
+
+  meta = {
+    description = "Native terminal emulator and multiplexer client for macOS";
+    homepage = "https://www.superlogical.com/rex";
+    changelog = "${finalAttrs.meta.homepage}/changelog";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ _4evy ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "rex-terminal";
+    mainDarwinApp = "Rex.app";
+  };
+})
