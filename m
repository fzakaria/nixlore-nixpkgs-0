From: "vomba" <hani.harzallah@elastisys.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kubernetes-helmPlugins: add helm-secrets-getter and post-renderer
Date: Sat, 08 Aug 2026 09:19:21 +0000
Message-ID: <550436.patch.057c6a6bc0b1@nixpkgs.nixlore.dev>
In-Reply-To: <550436@nixpkgs.nixlore.dev>
References: <550436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550436/commits/057c6a6bc0b1f91b7980fa4779f7331ae71726e7
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/helm/plugins/default.nix          |  4 ++
 .../helm/plugins/helm-secrets-getter.nix      | 67 +++++++++++++++++++
 .../plugins/helm-secrets-post-renderer.nix    | 67 +++++++++++++++++++
 .../cluster/helm/plugins/helm-secrets.nix     | 22 +++---
 4 files changed, 149 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/helm-secrets-getter.nix
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix

diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
index ebb1f42cedcf..363a835daf30 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/default.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/default.nix
@@ -15,6 +15,10 @@
 
   helm-secrets = callPackage ./helm-secrets.nix { };
 
+  helm-secrets-getter = callPackage ./helm-secrets-getter.nix { };
+
+  helm-secrets-post-renderer = callPackage ./helm-secrets-post-renderer.nix { };
+
   helm-schema = callPackage ./helm-schema.nix { };
 
   helm-unittest = callPackage ./helm-unittest.nix { };
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-getter.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-getter.nix
new file mode 100644
index 000000000000..1bb49a93b378
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-getter.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  coreutils,
+  findutils,
+  getopt,
+  gnugrep,
+  gnused,
+  sops,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "helm-secrets-getter";
+  version = "4.7.7";
+
+  src = fetchFromGitHub {
+    owner = "jkroepke";
+    repo = "helm-secrets";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-TfVKrSkr5kAwGZ6HR6m6sX3VN9LEPQYvjshYpD+R6XI=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    getopt
+    sops
+  ];
+
+  # NOTE: helm-secrets is comprised of shell scripts.
+  dontBuild = true;
+
+  # NOTE: Fix version string in the Helm 4 getter plugin manifest.
+  postPatch = ''
+    sed -i 's/^version:.*/version: "${finalAttrs.version}"/' plugins/helm-secrets-getter/plugin.yaml
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -dm755 $out/${finalAttrs.pname} $out/${finalAttrs.pname}/scripts
+    install -m644 -Dt $out/${finalAttrs.pname} plugins/helm-secrets-getter/plugin.yaml
+    cp -rL scripts/* $out/${finalAttrs.pname}/scripts
+    wrapProgram $out/${finalAttrs.pname}/scripts/run.sh \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            findutils
+            getopt
+            gnugrep
+            gnused
+            sops
+          ]
+        }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Helm secrets getter plugin for secrets:// protocol support";
+    homepage = "https://github.com/jkroepke/helm-secrets";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yurrriq ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix
new file mode 100644
index 000000000000..23b50e6af2af
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  coreutils,
+  findutils,
+  getopt,
+  gnugrep,
+  gnused,
+  sops,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "helm-secrets-post-renderer";
+  version = "4.7.7";
+
+  src = fetchFromGitHub {
+    owner = "jkroepke";
+    repo = "helm-secrets";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-TfVKrSkr5kAwGZ6HR6m6sX3VN9LEPQYvjshYpD+R6XI=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    getopt
+    sops
+  ];
+
+  # NOTE: helm-secrets is comprised of shell scripts.
+  dontBuild = true;
+
+  # NOTE: Fix version string in the Helm 4 post-renderer plugin manifest.
+  postPatch = ''
+    sed -i 's/^version:.*/version: "${finalAttrs.version}"/' plugins/helm-secrets-post-renderer/plugin.yaml
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -dm755 $out/${finalAttrs.pname} $out/${finalAttrs.pname}/scripts
+    install -m644 -Dt $out/${finalAttrs.pname} plugins/helm-secrets-post-renderer/plugin.yaml
+    cp -rL scripts/* $out/${finalAttrs.pname}/scripts
+    wrapProgram $out/${finalAttrs.pname}/scripts/run.sh \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            findutils
+            getopt
+            gnugrep
+            gnused
+            sops
+          ]
+        }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Helm secrets post-renderer plugin for evaluate-templates support";
+    homepage = "https://github.com/jkroepke/helm-secrets";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yurrriq ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
index 7b23822646e0..0a72cad9277f 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
@@ -11,15 +11,15 @@
   sops,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "helm-secrets";
-  version = "4.7.6";
+  version = "4.7.7";
 
   src = fetchFromGitHub {
     owner = "jkroepke";
     repo = "helm-secrets";
-    rev = "v${version}";
-    hash = "sha256-gCsXnZCvQqc5PIQGheOdzZ1YSUNDhbMvJIROMGA65Jg=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-TfVKrSkr5kAwGZ6HR6m6sX3VN9LEPQYvjshYpD+R6XI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -31,18 +31,18 @@ stdenv.mkDerivation rec {
   # NOTE: helm-secrets is comprised of shell scripts.
   dontBuild = true;
 
-  # NOTE: Fix version string
+  # NOTE: Fix version string in the Helm 4 CLI plugin manifest.
   postPatch = ''
-    sed -i 's/^version:.*/version: "${version}"/' plugin.yaml
+    sed -i 's/^version:.*/version: "${finalAttrs.version}"/' plugins/helm-secrets-cli/plugin.yaml
   '';
 
   installPhase = ''
     runHook preInstall
 
-    install -dm755 $out/helm-secrets $out/helm-secrets/scripts
-    install -m644 -Dt $out/helm-secrets plugins/helm-secrets-cli/plugin.yaml
-    cp -r plugins/helm-secrets-cli/scripts/* $out/helm-secrets/scripts
-    wrapProgram $out/helm-secrets/scripts/run.sh \
+    install -dm755 $out/${finalAttrs.pname} $out/${finalAttrs.pname}/scripts
+    install -m644 -Dt $out/${finalAttrs.pname} plugins/helm-secrets-cli/plugin.yaml
+    cp -rL scripts/* $out/${finalAttrs.pname}/scripts
+    wrapProgram $out/${finalAttrs.pname}/scripts/run.sh \
         --prefix PATH : ${
           lib.makeBinPath [
             coreutils
@@ -64,4 +64,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ yurrriq ];
     platforms = lib.platforms.unix;
   };
-}
+})
