From: "Terrance Kennedy" <terrance@missingtoken.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s_1_37: add missing embedded gateway-api-crd helm chart
Date: Thu, 22 Oct 2026 22:38:43 +0000
Message-ID: <577556.patch.ae6bf4e0d702@nixpkgs.nixlore.dev>
In-Reply-To: <577556@nixpkgs.nixlore.dev>
References: <577556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577556/commits/ae6bf4e0d70263a2e8f476a0fc870acc27bdff77
X-GitHub-Login: teekennedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s 1.37 added a gateway-api-crd HelmChart manifest, but the builder
only embeds the traefik and traefik-crd charts. On startup, the k3s
helm-install job would try and fail to install gateway-api-crd:

> failed to fetch https://10.43.0.1:443/static/charts/gateway-api-crd-1.6.103.tgz : 404 Not Found

This commit adds the missing manifest, and updates the builders such
that they include other HelmChart manifests that k3s adds in the future.
It uses the same logic that the upstream k3s build script uses to find
and embed the manifests.

Assisted-by: Claude Opus 5.5
---
 .../cluster/k3s/1_37/chart-versions.nix       |  4 ++
 .../networking/cluster/k3s/builder.nix        | 23 +++++------
 .../networking/cluster/k3s/update-script.sh   | 39 +++++++++----------
 3 files changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix
index 6c42c59cb24f..8589f6e39539 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix
@@ -1,4 +1,8 @@
 {
+  gateway-api-crd = {
+    url = "https://k3s.io/k3s-charts/assets/gateway-api-crd/gateway-api-crd-1.6.103.tgz";
+    sha256 = "0z38082gzh8llw2w6abxv12z2gf4k6wkcqv8i85rl7y87v7qp3wn";
+  };
   traefik-crd = {
     url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-41.4.2+up41.4.0.tgz";
     sha256 = "0dfvh65gilw4z3cyia8gq0hqgcp09cbdihq6g6n93af9lbpwysnf";
diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index 9ca056a19d54..3ec057db93fa 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -9,8 +9,8 @@ lib:
   # taken from ./scripts/version.sh VERSION_ROOT
   k3sRootVersion,
   k3sRootSha256 ? lib.fakeHash,
-  # Based on the traefik charts here: https://github.com/k3s-io/k3s/blob/d71ab6317e22dd34673faa307a412a37a16767f6/scripts/download#L29-L32
-  # see also https://github.com/k3s-io/k3s/blob/d71ab6317e22dd34673faa307a412a37a16767f6/manifests/traefik.yaml#L8
+  # Charts referenced by HelmChart manifests, embedded as static files. Mirrors
+  # https://github.com/k3s-io/k3s/blob/v1.37.0%2Bk3s1/scripts/download
   chartVersions,
   # Air gap container images that are released as assets with every k3s release
   imagesVersions,
@@ -174,15 +174,11 @@ let
       "-X ${PKG_HELM_CONTROLLER}/pkg/controllers/chart.DefaultJobImage=rancher/klipper-helm:${helmJobVersion}"
     ];
 
-  # bundled into the k3s binary
-  traefik = {
-    chart = fetchurl chartVersions.traefik;
-    name = baseNameOf chartVersions.traefik.url;
-  };
-  traefik-crd = {
-    chart = fetchurl chartVersions.traefik-crd;
-    name = baseNameOf chartVersions.traefik-crd.url;
-  };
+  # bundled into the k3s binary, one chart per HelmChart in k3s's manifests
+  staticCharts = lib.mapAttrsToList (_: chart: {
+    src = fetchurl chart;
+    name = baseNameOf chart.url;
+  }) chartVersions;
 
   # a shortcut that provides the images archive for the host platform. Currently only supports
   # aarch64 (arm64) and x86_64 (amd64), throws on other architectures.
@@ -326,8 +322,9 @@ let
         cp -av manifests/* ./pkg/deploy/embed/
 
         mkdir -p ./pkg/static/embed/charts/
-        cp -v ${traefik.chart} ./pkg/static/embed/charts/${traefik.name}
-        cp -v ${traefik-crd.chart} ./pkg/static/embed/charts/${traefik-crd.name}
+        ${lib.concatMapStringsSep "\n" (
+          chart: "cp -v ${chart.src} ./pkg/static/embed/charts/${chart.name}"
+        ) staticCharts}
       '';
 
       # create the multicall symlinks for k3s
diff --git a/pkgs/applications/networking/cluster/k3s/update-script.sh b/pkgs/applications/networking/cluster/k3s/update-script.sh
index 73c9b7348629..19dd818cac79 100755
--- a/pkgs/applications/networking/cluster/k3s/update-script.sh
+++ b/pkgs/applications/networking/cluster/k3s/update-script.sh
@@ -47,36 +47,35 @@ CNIPLUGINS_SHA256=$(nix-prefetch-url --quiet --unpack \
 CONTAINERD_SHA256=$(nix-prefetch-url --quiet --unpack \
     "https://github.com/k3s-io/containerd/archive/refs/tags/${VERSION_CONTAINERD}.tar.gz")
 
-CHART_FILES=( $(yq eval --no-doc .spec.chart "${K3S_STORE_PATH}/manifests/traefik.yaml" | xargs -n1 basename) )
-# These files are:
-#   1. traefik-crd-20.3.1+up20.3.0.tgz
-#   2. traefik-20.3.1+up20.3.0.tgz
-# at the time of writing
-
-if [[ "${#CHART_FILES[@]}" != "2" ]]; then
-    echo "New manifest charts added, the packaging scripts will need to be updated: ${CHART_FILES}"
+# Every chart referenced by a HelmChart manifest must be embedded as a static
+# file, otherwise its helm-install job fails with a 404. Discovery mirrors
+# k3s's own scripts/download.
+CHART_FILES=( $(grep -rlF HelmChart "${K3S_STORE_PATH}/manifests/" | xargs yq eval --no-doc .spec.chart | xargs -n1 basename) )
+
+if [[ "${#CHART_FILES[@]}" == "0" ]]; then
+    echo "No HelmChart manifests found in ${K3S_STORE_PATH}/manifests"
     exit 1
 fi
 
 cd "${NIXPKGS_K3S_PATH}/${MAJOR_VERSION}_${MINOR_VERSION}"
 
 CHARTS_URL=https://k3s.io/k3s-charts/assets
-TRAEFIK_CRD_CHART_SHA256=$(nix-hash --type sha256 --base32 --flat <(curl -o - "${CHARTS_URL}/traefik-crd/${CHART_FILES[0]}"))
-TRAEFIK_CHART_SHA256=$(nix-hash --type sha256 --base32 --flat <(curl -o - "${CHARTS_URL}/traefik/${CHART_FILES[1]}"))
-# Get metadata for both files
 rm -f chart-versions.nix.update
-cat > chart-versions.nix.update <<EOF
 {
-  traefik-crd = {
-    url = "${CHARTS_URL}/traefik-crd/${CHART_FILES[0]}";
-    sha256 = "$TRAEFIK_CRD_CHART_SHA256";
-  };
-  traefik = {
-    url = "${CHARTS_URL}/traefik/${CHART_FILES[1]}";
-    sha256 = "$TRAEFIK_CHART_SHA256";
+    echo "{"
+    for CHART_FILE in "${CHART_FILES[@]}"; do
+        CHART_NAME=$(echo "${CHART_FILE}" | grep -oE '^(-*[a-z])+')
+        CHART_URL="${CHARTS_URL}/${CHART_NAME}/${CHART_FILE}"
+        CHART_SHA256=$(nix-prefetch-url --quiet "${CHART_URL}")
+        cat <<EOF
+  ${CHART_NAME} = {
+    url = "${CHART_URL}";
+    sha256 = "${CHART_SHA256}";
   };
-}
 EOF
+    done
+    echo "}"
+} > chart-versions.nix.update
 mv chart-versions.nix.update chart-versions.nix
 
 # Concatenate all sha256sums, one entry per line
