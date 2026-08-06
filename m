From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postico: init at 2.3.3-9804
Date: Thu, 06 Aug 2026 23:26:18 +0000
Message-ID: <550037.patch.2000f9b54f7f@nixpkgs.nixlore.dev>
In-Reply-To: <550037@nixpkgs.nixlore.dev>
References: <550037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550037/commits/2000f9b54f7f22fe30684fcdadb64e2e57bbbde8
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postico/package.nix | 80 +++++++++++++++++++++++++++++
 pkgs/by-name/po/postico/update.nix  | 50 ++++++++++++++++++
 2 files changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/po/postico/package.nix
 create mode 100644 pkgs/by-name/po/postico/update.nix

diff --git a/pkgs/by-name/po/postico/package.nix b/pkgs/by-name/po/postico/package.nix
new file mode 100644
index 000000000000..b43cf216da1e
--- /dev/null
+++ b/pkgs/by-name/po/postico/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  makeWrapper,
+  callPackage,
+}:
+
+let
+  # Upstream / Homebrew's cask feed expose this as "<version>,<build>";
+  # joined with a dash instead since commas aren't valid in Nix store names.
+  version = "2.3.3-9804";
+  releaseVersion = lib.head (lib.splitString "-" version);
+  build = lib.last (lib.splitString "-" version);
+  appNameWithMajorVersion = "Postico ${builtins.head (lib.splitString "." version)}.app";
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "postico";
+  inherit version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://downloads.eggerapps.at/postico/postico-${build}.dmg";
+    hash = "sha256-NH/gbP8b4dypMPNLWxMkK0VfjiK8hc+m80+Jrkg98R4=";
+  };
+
+  nativeBuildInputs = [
+    undmg
+    makeWrapper
+  ];
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r "${appNameWithMajorVersion}" $out/Applications/
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper "$out/Applications/Postico 2.app/Contents/MacOS/Postico" $out/bin/${finalAttrs.pname}
+  '';
+
+  passthru.updateScript = lib.getExe (callPackage ./update.nix { });
+
+  meta = {
+    mainProgram = "postico";
+    description = "A modern PostgreSQL client for macOS";
+    longDescription = ''
+      Postico 2 is a database app with a very strong focus on its core audience:
+      people who use databases. Our customers range from researchers and analysts
+      to app developers and students. Whether you want to enter data, search data,
+      or perform SQL queries, Postico has you covered.
+    '';
+    homepage = "https://eggerapps.at/postico";
+    downloadPage = "https://eggerapps.at/postico";
+    changelog = "https://eggerapps.at/postico2/changelog";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    identifiers = {
+      cpeParts = {
+        vendor = "eggerapps";
+        product = "postico";
+        version = releaseVersion;
+        update = build;
+        target_sw = "macos";
+      };
+      purlParts = {
+        type = "generic";
+        spec = "eggerapps/postico@${version}?download_url=https://downloads.eggerapps.at/postico/postico-${build}.dmg";
+      };
+    };
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
diff --git a/pkgs/by-name/po/postico/update.nix b/pkgs/by-name/po/postico/update.nix
new file mode 100644
index 000000000000..af00ca592cf0
--- /dev/null
+++ b/pkgs/by-name/po/postico/update.nix
@@ -0,0 +1,50 @@
+{
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  jq,
+  nix,
+}:
+let
+  packageName = "postico";
+in
+writeShellApplication {
+  name = "update-${packageName}";
+  runtimeInputs = [
+    common-updater-scripts
+    curl
+    jq
+    nix
+  ];
+  text = ''
+    pname="''${UPDATE_NIX_PNAME:-${packageName}}"
+
+    main() {
+      old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
+      new_version="$(get_new_version)"
+
+      if [[ "$new_version" == "$old_version" ]]; then
+        exit 0
+      fi
+
+      update-source-version "$pname" "$new_version" --print-changes
+    }
+
+    get_version() {
+      nix-instantiate --raw --eval --strict -A "$pname.version"
+    }
+
+    get_new_version() {
+      cask_json=$(curl -sL https://formulae.brew.sh/api/cask/postico.json)
+      full_version=$(echo "$cask_json" | jq -r '.version')
+
+      if [[ ! "$full_version" =~ ^[0-9.]+,[0-9]+$ ]]; then
+        exit 1
+      fi
+
+      echo "''${full_version/,/-}"
+    }
+
+    main
+  '';
+}
