From: "conao3" <conao3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pierrejo: init at 0-unstable-2026-05-25
Date: Tue, 26 May 2026 09:34:54 +0000
Message-ID: <524378.patch.e690b4e80c80@nixpkgs.nixlore.dev>
In-Reply-To: <524378@nixpkgs.nixlore.dev>
References: <524378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524378/commits/e690b4e80c80bafe3f60ebbf6438520ac1a01e45
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |   6 ++
 pkgs/by-name/pi/pierrejo/package.nix | 105 +++++++++++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/pi/pierrejo/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a3649faceb2d..f8ee46052c4a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5461,6 +5461,12 @@
     githubId = 6487079;
     name = "Dane Rieber";
   };
+  conao3 = {
+    email = "conao3@gmail.com";
+    github = "conao3";
+    githubId = 4703128;
+    name = "Naoya Yamashita";
+  };
   conduktorbot = {
     email = "automation@conduktor.io";
     github = "conduktorbot";
diff --git a/pkgs/by-name/pi/pierrejo/package.nix b/pkgs/by-name/pi/pierrejo/package.nix
new file mode 100644
index 000000000000..c2e623f2ecf2
--- /dev/null
+++ b/pkgs/by-name/pi/pierrejo/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs,
+  runCommand,
+}:
+
+let
+  src = fetchFromGitHub {
+    owner = "harivansh-afk";
+    repo = "pierrejo";
+    rev = "a1960a6ae2d4d933394f245ae679f7e1fcc7ad70";
+    hash = "sha256-gj0Z32iV3bTXEx+VE3P6iGLr7vmN6D7aLCgLHEVnOOc=";
+  };
+
+  version = "0-unstable-2026-05-25";
+
+  ssrPackage = buildNpmPackage {
+    pname = "pierrejo-ssr";
+    inherit version;
+
+    __structuredAttrs = true;
+
+    src = "${src}/ssr";
+
+    npmDepsHash = "sha256-fIj9bUjAYvnIe2o1IT9l9wr8tn1MtomNKb/dvLYfiGQ=";
+
+    dontNpmBuild = true;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/lib/pierrejo-ssr
+      cp -R . $out/lib/pierrejo-ssr
+      makeWrapper ${lib.getExe nodejs} $out/bin/pierre-ssr --add-flags $out/lib/pierrejo-ssr/server.js
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Server-side rendering sidecar for Pierre diffs in Forgejo";
+      homepage = "https://github.com/harivansh-afk/pierrejo";
+      license = lib.licenses.unfree;
+      maintainers = with lib.maintainers; [ conao3 ];
+      mainProgram = "pierre-ssr";
+      platforms = lib.platforms.all;
+    };
+  };
+
+  assets = runCommand "pierrejo-forgejo-assets-${version}" { } ''
+    mkdir -p $out/css
+    cp ${src}/assets/css/pierre-forgejo.css $out/css/pierre-forgejo.css
+  '';
+in
+buildNpmPackage {
+  pname = "pierrejo";
+  inherit version;
+
+  __structuredAttrs = true;
+
+  src = "${src}/frontend";
+
+  npmDepsHash = "sha256-wIyJ3Af65p615GqhbxUbvetOlOTe1Rg75oYAsQnLvPA=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/js
+    cp -R dist/. $out/js/
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit assets ssrPackage;
+
+    patches = [
+      "${src}/patches/forgejo-15.0.2/0001-pierre-ssr-highlighting.patch"
+      "${src}/patches/forgejo-15.0.2/0002-expose-init-globals.patch"
+    ];
+
+    templates = "${src}/templates";
+
+    mkForgejoWithPierre =
+      forgejoPackage:
+      forgejoPackage.overrideAttrs (oldAttrs: {
+        patches = (oldAttrs.patches or [ ]) ++ [
+          "${src}/patches/forgejo-15.0.2/0001-pierre-ssr-highlighting.patch"
+          "${src}/patches/forgejo-15.0.2/0002-expose-init-globals.patch"
+        ];
+      });
+  };
+
+  meta = {
+    description = "Pierre diffs integration layer for Forgejo";
+    homepage = "https://github.com/harivansh-afk/pierrejo";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ conao3 ];
+    platforms = lib.platforms.all;
+  };
+}
