From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] wanderer: init at 0.21.0
Date: Thu, 22 Oct 2026 11:20:31 +0000
Message-ID: <577289.patch.fba87d975320@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/fba87d975320ce6c73837ffea48be76109197c0c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Maarten Behn <nixpkgs@stroby.org>
---
 pkgs/by-name/wa/wanderer/package.nix | 65 ++++++++++++++++++++++++++++
 pkgs/by-name/wa/wanderer/plugin.nix  | 50 +++++++++++++++++++++
 pkgs/by-name/wa/wanderer/web.nix     | 51 ++++++++++++++++++++++
 3 files changed, 166 insertions(+)
 create mode 100644 pkgs/by-name/wa/wanderer/package.nix
 create mode 100644 pkgs/by-name/wa/wanderer/plugin.nix
 create mode 100644 pkgs/by-name/wa/wanderer/web.nix

diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
new file mode 100644
index 000000000000..d4216e14e0eb
--- /dev/null
+++ b/pkgs/by-name/wa/wanderer/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  callPackage,
+  nixosTests,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "wanderer";
+  version = "0.21.0";
+
+  src = fetchFromGitHub {
+    owner = "open-wanderer";
+    repo = "wanderer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FaHWJwHpITt1AWVMykZNtPHXdmwpBVrkzzEBNQcwZRg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/db";
+
+  vendorHash = "sha256-70tr+t7R1B0maLuu01HaFgANSbN6Rr2PUxcFjc/5xw0=";
+
+  postInstall = ''
+    mv $out/bin/pocketbase $out/bin/wanderer
+
+    mkdir -p $out/share/wanderer
+    cp -r migrations/initial_data $out/share/wanderer/initial_data
+  '';
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    web = callPackage ./web.nix { wanderer = finalAttrs.finalPackage; };
+    plugins = lib.genAttrs [ "hammerhead" "komoot" "strava" ] (
+      id:
+      callPackage ./plugin.nix {
+        inherit id;
+        wanderer = finalAttrs.finalPackage;
+      }
+    );
+    tests = { inherit (nixosTests) wanderer; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "web"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Self-hosted trail database for storing and managing GPS tracking data";
+    mainProgram = "wanderer";
+    homepage = "https://wanderer.to";
+    changelog = "https://github.com/open-wanderer/wanderer/releases/tag/${finalAttrs.src.tag}";
+    downloadPage = "https://github.com/open-wanderer/wanderer";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      charludo
+      maartenbehn
+    ];
+  };
+})
diff --git a/pkgs/by-name/wa/wanderer/plugin.nix b/pkgs/by-name/wa/wanderer/plugin.nix
new file mode 100644
index 000000000000..fcfb67ace621
--- /dev/null
+++ b/pkgs/by-name/wa/wanderer/plugin.nix
@@ -0,0 +1,50 @@
+{
+  buildGoModule,
+  tinygo,
+  wanderer,
+  id,
+}:
+
+buildGoModule {
+  pname = "wanderer-plugin-${id}";
+  inherit (wanderer) version src;
+
+  sourceRoot = "${wanderer.src.name}/plugins";
+  modRoot = id;
+
+  vendorHash =
+    {
+      hammerhead = "sha256-1UwPWrwj45ssG6mty5oUy3GSZE28YiSFeMaCQvLCDmY=";
+      komoot = "sha256-CzjlunRIbGdnHLdD4+Ht0dQedFI2NIi62w4fztI80EI=";
+      strava = "sha256-CzjlunRIbGdnHLdD4+Ht0dQedFI2NIi62w4fztI80EI=";
+    }
+    .${id};
+
+  nativeBuildInputs = [ tinygo ];
+
+  # mirrors plugins/<id>/Makefile
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$TMPDIR
+    tinygo build -target=wasi -scheduler=none -no-debug -o plugin.wasm .
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/${id} plugin.json plugin.wasm assets/*
+
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  __structuredAttrs = true;
+
+  meta = removeAttrs wanderer.meta [ "mainProgram" ] // {
+    description = "${id} plugin for wanderer, a self-hosted trail database";
+  };
+}
diff --git a/pkgs/by-name/wa/wanderer/web.nix b/pkgs/by-name/wa/wanderer/web.nix
new file mode 100644
index 000000000000..b32ab664f6ee
--- /dev/null
+++ b/pkgs/by-name/wa/wanderer/web.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildNpmPackage,
+  makeWrapper,
+  nodejs,
+  wanderer,
+
+  # Markdown file replacing the "About" section shown to visitors who are not logged in
+  aboutFile ? null,
+}:
+
+buildNpmPackage {
+  pname = "wanderer-web";
+  inherit (wanderer) version src;
+
+  sourceRoot = "${wanderer.src.name}/web";
+
+  npmDepsHash = "sha256-b+0dIq0lb6FbSvR/FutHUSU4Rvt72O/ddJ7ltvpOUVI=";
+  npmDepsFetcherVersion = 2;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch =
+    lib.optionalString (aboutFile != null) # bash
+      ''
+        if [ ! -f static/md/about.md ]; then
+          echo "static/md/about.md does not exist anymore, aboutFile needs to be updated" >&2
+          exit 1
+        fi
+        cp ${aboutFile} static/md/about.md
+      '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/wanderer-web
+    cp -r build package.json node_modules $out/share/wanderer-web/
+
+    makeWrapper ${nodejs}/bin/node $out/bin/wanderer-web \
+      --add-flags $out/share/wanderer-web/build/index.js
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = wanderer.meta // {
+    description = "Web frontend of wanderer, a self-hosted trail database";
+    mainProgram = "wanderer-web";
+  };
+}
