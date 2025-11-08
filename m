From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomuks-web: 0.4.0-unstable-2025-04-22 -> 0.2025.11-unstable-2025-11-01
Date: Sat, 08 Nov 2025 23:00:42 +0000
Message-ID: <459895.patch.47b8be7fe543@nixpkgs.nixlore.dev>
In-Reply-To: <459895@nixpkgs.nixlore.dev>
References: <459895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459895/commits/47b8be7fe54379048eb856a07fae0172e3fb24b0
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  12 +--
 pkgs/by-name/go/gomuks-web/package.nix | 125 +++++++++++++++----------
 2 files changed, 79 insertions(+), 58 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 535ef1d43934..1213e167aa29 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5417,12 +5417,6 @@
     githubId = 202474;
     name = "Jens Reimann";
   };
-  ctucx = {
-    email = "katja@ctu.cx";
-    github = "katjakwast";
-    githubId = 176372446;
-    name = "Katja Kwast";
-  };
   cupcakearmy = {
     name = "Niccolo Borgioli";
     email = "nix@nicco.io";
@@ -29002,6 +28996,12 @@
     githubId = 450885;
     name = "Francesco Zanini";
   };
+  zaphyra = {
+    email = "katja@zaphyra.eu";
+    github = "katjakwast";
+    githubId = 176372446;
+    name = "Katja Kwast";
+  };
   zareix = {
     email = "contact@raphael-catarino.fr";
     github = "zareix";
diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index 487b90b5d8e4..f1fa466e1325 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -1,74 +1,95 @@
 {
   lib,
   fetchFromGitHub,
+  fetchNpmDeps,
   buildGoModule,
-  buildNpmPackage,
-  stdenv,
-  olm,
+  nodejs,
+  npmHooks,
   unstableGitUpdater,
-  withGoolm ? false,
 }:
 
-let
-  cppStdLib = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
+buildGoModule (
+  finalAttrs:
+  let
+    ver = "0.2025.11";
+    revDate = "2025-11-01";
+    rev = "be0d4487871c196d0c47bb1b6ac7ce9252d424de";
+    srcHash = "sha256-x7M7d8obnt8mpH1ZRev8c39PE5ZlgssgusGvrLaF/vg=";
+    vendorHash = "sha256-TDvTZ0n324pNPAPMZMhWq0LdDUqFrzBXNVNdfMlxqeQ=";
+    npmDepsHash = "sha256-4Ir4uq9Hg6Hwj21P/H7xWdVPzYrDrXiouEtjnLJj4Ko=";
 
-in
-buildGoModule (finalAttrs: {
-  pname = "gomuks-web";
-  version = "0.4.0-unstable-2025-04-22";
+  in
+  {
+    pname = "gomuks-web";
+    version = "${ver}-unstable-${revDate}";
 
-  src = fetchFromGitHub {
-    owner = "tulir";
-    repo = "gomuks";
-    rev = "fd257ed74c9df42e5b6d14d3c6a283f557f61666";
-    hash = "sha256-jMDLfiwkUme2bxE+ZEtUoNMwZ7GuGGzCV2dH1V87YtQ=";
-  };
+    inherit vendorHash;
 
-  frontend = buildNpmPackage {
-    name = "${finalAttrs.pname}_${finalAttrs.version}-frontend";
-    src = "${finalAttrs.src}/web";
-    inherit (finalAttrs) version;
+    src = fetchFromGitHub {
+      owner = "gomuks";
+      repo = "gomuks";
+      hash = srcHash;
+      inherit rev;
+    };
 
-    npmDepsHash = "sha256-Mt2gJ1lLT3oQ3RKr3XTVFXkS/Xmjy0gahbdaxxrO+6g=";
+    nativeBuildInputs = [
+      nodejs
+      npmHooks.npmConfigHook
+    ];
 
-    installPhase = ''
-      cp -r dist $out
-    '';
-  };
+    env = {
+      npmRoot = "web";
+      npmDeps = fetchNpmDeps {
+        src = "${finalAttrs.src}/web";
+        hash = npmDepsHash;
+      };
+    };
 
-  vendorHash = "sha256-qeSxxd9ml2ENAYSPkdd1OWqy2DULnwLUVkKje47uT/I=";
+    postPatch = ''
+      substituteInPlace ./web/build-wasm.sh \
+        --replace-fail 'go.mau.fi/gomuks/version.Tag=$(git describe --exact-match --tags 2>/dev/null)' "go.mau.fi/gomuks/version.Tag=v${ver}" \
+        --replace-fail 'go.mau.fi/gomuks/version.Commit=$(git rev-parse HEAD)' "go.mau.fi/gomuks/version.Commit=${rev}"
+    '';
 
-  buildInputs = [
-    (if withGoolm then stdenv.cc.cc.lib else olm)
-  ];
+    doCheck = false;
 
-  CGO_LDFLAGS = lib.optional withGoolm cppStdLib;
+    tags = [ "goolm" ];
 
-  tags = lib.optional withGoolm "goolm";
+    ldflags = [
+      "-X 'go.mau.fi/gomuks/version.Tag=v${ver}'"
+      "-X 'go.mau.fi/gomuks/version.Commit=${rev}'"
+      "-X \"go.mau.fi/gomuks/version.BuildTime=$(date -Iseconds)\""
+      "-X \"maunium.net/go/mautrix.GoModVersion=$(cat go.mod | grep 'maunium.net/go/mautrix ' | head -n1 | awk '{ print $2 })\""
+    ];
 
-  subPackages = [ "cmd/gomuks" ];
+    subPackages = [
+      "cmd/gomuks"
+      "cmd/gomuks-terminal"
+      "cmd/archivemuks"
+    ];
 
-  preBuild = ''
-    cp -r ${finalAttrs.frontend} ./web/dist
-  '';
+    preBuild = ''
+      CGO_ENABLED=0 go generate ./web
+    '';
 
-  postInstall = ''
-    mv $out/bin/gomuks $out/bin/gomuks-web
-  '';
+    postInstall = ''
+      mv $out/bin/gomuks $out/bin/gomuks-web
+    '';
 
-  passthru.updateScript = {
-    inherit (finalAttrs) frontend;
-    updateScript = unstableGitUpdater {
-      branch = "main";
+    passthru.updateScript = {
+      inherit (finalAttrs) frontend;
+      updateScript = unstableGitUpdater {
+        branch = "main";
+      };
     };
-  };
 
-  meta = {
-    mainProgram = "gomuks-web";
-    description = "Matrix client written in Go";
-    homepage = "https://github.com/tulir/gomuks";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ ctucx ];
-    platforms = lib.platforms.unix;
-  };
-})
+    meta = {
+      mainProgram = "gomuks-web";
+      description = "Matrix client written in Go";
+      homepage = "https://github.com/tulir/gomuks";
+      license = lib.licenses.agpl3Only;
+      maintainers = [ lib.maintainers.zaphyra ];
+      platforms = lib.platforms.unix;
+    };
+  }
+)
