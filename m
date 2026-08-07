From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: fork at 2.66.7
Date: Fri, 07 Aug 2026 01:47:26 +0000
Message-ID: <550067.patch.3e79bab2f227@nixpkgs.nixlore.dev>
In-Reply-To: <550067@nixpkgs.nixlore.dev>
References: <550067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550067/commits/3e79bab2f227f846d5bf99c75ef06011d769e473
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fork/package.nix | 82 ++++++++++++++++++++++++++++++++
 pkgs/by-name/fo/fork/update.nix  | 52 ++++++++++++++++++++
 2 files changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/fo/fork/package.nix
 create mode 100644 pkgs/by-name/fo/fork/update.nix

diff --git a/pkgs/by-name/fo/fork/package.nix b/pkgs/by-name/fo/fork/package.nix
new file mode 100644
index 000000000000..9e493bca86f6
--- /dev/null
+++ b/pkgs/by-name/fo/fork/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  callPackage,
+  testers,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fork";
+  version = "2.66.7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://cdn.fork.dev/mac/Fork-${finalAttrs.version}.dmg";
+    hash = "sha256-80T545Q80J+Dri62bj42CxUExO7HC/ihhf9tgU9i8Q0=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r Fork.app $out/Applications/
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s "$out/Applications/Fork.app/Contents/Resources/fork_cli" "$out/bin/fork"
+  '';
+
+  passthru = {
+    updateScript = lib.getExe (callPackage ./update.nix { });
+
+    tests = {
+      help = testers.runCommand {
+        name = "fork-help-test";
+        buildInputs = [ finalAttrs.finalPackage ];
+        script = ''
+          fork --help | grep "Fork Command Line Tools"
+          touch $out
+        '';
+      };
+    };
+  };
+
+  meta = {
+    mainProgram = "fork";
+    description = "A fast and friendly Git client";
+    longDescription = ''
+      Fork is a GUI Git client for macOS and Windows aimed at making everyday
+      Git workflows easier to reason about. It provides an interactive rebase
+      editor, a built-in merge tool, side-by-side diffs, commit search, Git
+      LFS locking support, and a CLI companion (`fork`) for opening
+      repositories straight from the terminal.
+    '';
+    homepage = "https://fork.dev";
+    downloadPage = "https://fork.dev";
+    changelog = "https://fork.dev/releasenotes";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    identifiers = {
+      cpeParts = {
+        vendor = "danilpristupov";
+        product = "fork";
+        version = finalAttrs.version;
+        target_sw = "macos";
+      };
+      purlParts = {
+        type = "generic";
+        spec = "danilpristupov/fork@${finalAttrs.version}?download_url=https://cdn.fork.dev/mac/Fork-${finalAttrs.version}.dmg";
+      };
+    };
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
diff --git a/pkgs/by-name/fo/fork/update.nix b/pkgs/by-name/fo/fork/update.nix
new file mode 100644
index 000000000000..1852c74a56d2
--- /dev/null
+++ b/pkgs/by-name/fo/fork/update.nix
@@ -0,0 +1,52 @@
+{
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  jq,
+  nix,
+}:
+
+let
+  packageName = "fork";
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
+      cask_json=$(curl -sL https://formulae.brew.sh/api/cask/fork.json)
+
+      version=$(echo "$cask_json" | jq -r '.version')
+
+      if [[ ! "$version" =~ ^[0-9]+(\.[0-9]+)*$ ]]; then
+        exit 1
+      fi
+
+      echo "$version"
+    }
+
+    main
+  '';
+}
