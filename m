From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.huaweicloudsdk*: init at 3.1.210
Date: Fri, 14 Aug 2026 18:14:10 +0000
Message-ID: <552726.patch.607f57b66495@nixpkgs.nixlore.dev>
In-Reply-To: <552726@nixpkgs.nixlore.dev>
References: <552726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552726/commits/607f57b6649539d613ed80d1872d1d95485cd8d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module of the Huawei Cloud Python SDK

https://github.com/huaweicloud/huaweicloud-sdk-python-core
---
 .../python-modules/huaweicloudsdk/default.nix | 233 ++++++++++++++++++
 .../python-modules/huaweicloudsdk/update.sh   | 111 +++++++++
 .../huaweicloudsdkcore/default.nix            |  60 +++++
 pkgs/top-level/python-packages.nix            | 192 +++++++++++++++
 4 files changed, 596 insertions(+)
 create mode 100644 pkgs/development/python-modules/huaweicloudsdk/default.nix
 create mode 100644 pkgs/development/python-modules/huaweicloudsdk/update.sh
 create mode 100644 pkgs/development/python-modules/huaweicloudsdkcore/default.nix

diff --git a/pkgs/development/python-modules/huaweicloudsdk/default.nix b/pkgs/development/python-modules/huaweicloudsdk/default.nix
new file mode 100644
index 000000000000..6b9bdd084a6d
--- /dev/null
+++ b/pkgs/development/python-modules/huaweicloudsdk/default.nix
@@ -0,0 +1,233 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  huaweicloudsdkcore,
+}:
+
+let
+  buildHuaweiCloudSdkPackage =
+    serviceName:
+    buildPythonPackage (finalAttrs: {
+      pname = "huaweicloudsdk${serviceName}";
+      version = "3.1.210";
+      pyproject = true;
+
+      src = fetchFromGitHub {
+        owner = "huaweicloud";
+        repo = "huaweicloud-sdk-python-v3";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-F8qJVDuGM1YD4dmdcaRaDGHkGbV/w6onAQ8dbvS8hrk=";
+      };
+
+      sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-${serviceName}";
+
+      build-system = [ hatchling ];
+
+      dependencies = [ huaweicloudsdkcore ];
+
+      # All components are stored in a mono repo
+      doCheck = false;
+
+      pythonImportsCheck = [ "huaweicloudsdk${serviceName}" ];
+
+      meta = {
+        description = "Module of Huawei Cloud Python SDK (${serviceName})";
+        homepage = "https://github.com/huaweicloud/huaweicloud-sdk-python-v3/";
+        changelog = "https://github.com/huaweicloud/huaweicloud-sdk-python-v3/releases/tag/${finalAttrs.src.tag}";
+        license = lib.licenses.asl20;
+        maintainers = with lib.maintainers; [ fab ];
+      };
+    });
+
+in
+{
+  huaweicloudsdkaad = buildHuaweiCloudSdkPackage "aad";
+  huaweicloudsdkagentarts = buildHuaweiCloudSdkPackage "agentarts";
+  huaweicloudsdkagentidentity = buildHuaweiCloudSdkPackage "agentidentity";
+  huaweicloudsdkantiddos = buildHuaweiCloudSdkPackage "antiddos";
+  huaweicloudsdkaom = buildHuaweiCloudSdkPackage "aom";
+  huaweicloudsdkaos = buildHuaweiCloudSdkPackage "aos";
+  huaweicloudsdkapig = buildHuaweiCloudSdkPackage "apig";
+  huaweicloudsdkapm = buildHuaweiCloudSdkPackage "apm";
+  huaweicloudsdkas = buildHuaweiCloudSdkPackage "as";
+  huaweicloudsdkasm = buildHuaweiCloudSdkPackage "asm";
+  huaweicloudsdkastrozero = buildHuaweiCloudSdkPackage "astrozero";
+  huaweicloudsdkbcc = buildHuaweiCloudSdkPackage "bcc";
+  huaweicloudsdkbcs = buildHuaweiCloudSdkPackage "bcs";
+  huaweicloudsdkbms = buildHuaweiCloudSdkPackage "bms";
+  huaweicloudsdkbss = buildHuaweiCloudSdkPackage "bss";
+  huaweicloudsdkbssintl = buildHuaweiCloudSdkPackage "bssintl";
+  huaweicloudsdkcae = buildHuaweiCloudSdkPackage "cae";
+  huaweicloudsdkcampusgo = buildHuaweiCloudSdkPackage "campusgo";
+  huaweicloudsdkcbh = buildHuaweiCloudSdkPackage "cbh";
+  huaweicloudsdkcbr = buildHuaweiCloudSdkPackage "cbr";
+  huaweicloudsdkcbs = buildHuaweiCloudSdkPackage "cbs";
+  huaweicloudsdkcc = buildHuaweiCloudSdkPackage "cc";
+  huaweicloudsdkcce = buildHuaweiCloudSdkPackage "cce";
+  huaweicloudsdkccm = buildHuaweiCloudSdkPackage "ccm";
+  huaweicloudsdkcdm = buildHuaweiCloudSdkPackage "cdm";
+  huaweicloudsdkcdn = buildHuaweiCloudSdkPackage "cdn";
+  huaweicloudsdkces = buildHuaweiCloudSdkPackage "ces";
+  huaweicloudsdkcfw = buildHuaweiCloudSdkPackage "cfw";
+  huaweicloudsdkclassroom = buildHuaweiCloudSdkPackage "classroom";
+  huaweicloudsdkclouddc = buildHuaweiCloudSdkPackage "clouddc";
+  huaweicloudsdkcloudide = buildHuaweiCloudSdkPackage "cloudide";
+  huaweicloudsdkcloudpond = buildHuaweiCloudSdkPackage "cloudpond";
+  huaweicloudsdkcloudrtc = buildHuaweiCloudSdkPackage "cloudrtc";
+  huaweicloudsdkcloudtable = buildHuaweiCloudSdkPackage "cloudtable";
+  huaweicloudsdkcloudtest = buildHuaweiCloudSdkPackage "cloudtest";
+  huaweicloudsdkcoc = buildHuaweiCloudSdkPackage "coc";
+  huaweicloudsdkcodeartsartifact = buildHuaweiCloudSdkPackage "codeartsartifact";
+  huaweicloudsdkcodeartsbuild = buildHuaweiCloudSdkPackage "codeartsbuild";
+  huaweicloudsdkcodeartscheck = buildHuaweiCloudSdkPackage "codeartscheck";
+  huaweicloudsdkcodeartsdeploy = buildHuaweiCloudSdkPackage "codeartsdeploy";
+  huaweicloudsdkcodeartsgovernance = buildHuaweiCloudSdkPackage "codeartsgovernance";
+  huaweicloudsdkcodeartside = buildHuaweiCloudSdkPackage "codeartside";
+  huaweicloudsdkcodeartsinspector = buildHuaweiCloudSdkPackage "codeartsinspector";
+  huaweicloudsdkcodeartspipeline = buildHuaweiCloudSdkPackage "codeartspipeline";
+  huaweicloudsdkcodeartsrepo = buildHuaweiCloudSdkPackage "codeartsrepo";
+  huaweicloudsdkcodecraft = buildHuaweiCloudSdkPackage "codecraft";
+  huaweicloudsdkconfig = buildHuaweiCloudSdkPackage "config";
+  huaweicloudsdkcpcs = buildHuaweiCloudSdkPackage "cpcs";
+  huaweicloudsdkcph = buildHuaweiCloudSdkPackage "cph";
+  huaweicloudsdkcpts = buildHuaweiCloudSdkPackage "cpts";
+  huaweicloudsdkcse = buildHuaweiCloudSdkPackage "cse";
+  huaweicloudsdkcsms = buildHuaweiCloudSdkPackage "csms";
+  huaweicloudsdkcss = buildHuaweiCloudSdkPackage "css";
+  huaweicloudsdkcts = buildHuaweiCloudSdkPackage "cts";
+  huaweicloudsdkdas = buildHuaweiCloudSdkPackage "das";
+  huaweicloudsdkdataartsfabric = buildHuaweiCloudSdkPackage "dataartsfabric";
+  huaweicloudsdkdataartsfabricep = buildHuaweiCloudSdkPackage "dataartsfabricep";
+  huaweicloudsdkdataartsstudio = buildHuaweiCloudSdkPackage "dataartsstudio";
+  huaweicloudsdkdbss = buildHuaweiCloudSdkPackage "dbss";
+  huaweicloudsdkdc = buildHuaweiCloudSdkPackage "dc";
+  huaweicloudsdkdcc = buildHuaweiCloudSdkPackage "dcc";
+  huaweicloudsdkdcos = buildHuaweiCloudSdkPackage "dcos";
+  huaweicloudsdkdcs = buildHuaweiCloudSdkPackage "dcs";
+  huaweicloudsdkddm = buildHuaweiCloudSdkPackage "ddm";
+  huaweicloudsdkdds = buildHuaweiCloudSdkPackage "dds";
+  huaweicloudsdkdeh = buildHuaweiCloudSdkPackage "deh";
+  huaweicloudsdkdevstar = buildHuaweiCloudSdkPackage "devstar";
+  huaweicloudsdkdgc = buildHuaweiCloudSdkPackage "dgc";
+  huaweicloudsdkdis = buildHuaweiCloudSdkPackage "dis";
+  huaweicloudsdkdlf = buildHuaweiCloudSdkPackage "dlf";
+  huaweicloudsdkdli = buildHuaweiCloudSdkPackage "dli";
+  huaweicloudsdkdns = buildHuaweiCloudSdkPackage "dns";
+  huaweicloudsdkdris = buildHuaweiCloudSdkPackage "dris";
+  huaweicloudsdkdrs = buildHuaweiCloudSdkPackage "drs";
+  huaweicloudsdkdsc = buildHuaweiCloudSdkPackage "dsc";
+  huaweicloudsdkdwr = buildHuaweiCloudSdkPackage "dwr";
+  huaweicloudsdkdws = buildHuaweiCloudSdkPackage "dws";
+  huaweicloudsdkec = buildHuaweiCloudSdkPackage "ec";
+  huaweicloudsdkecs = buildHuaweiCloudSdkPackage "ecs";
+  huaweicloudsdkedgesec = buildHuaweiCloudSdkPackage "edgesec";
+  huaweicloudsdkeg = buildHuaweiCloudSdkPackage "eg";
+  huaweicloudsdkeihealth = buildHuaweiCloudSdkPackage "eihealth";
+  huaweicloudsdkeip = buildHuaweiCloudSdkPackage "eip";
+  huaweicloudsdkelb = buildHuaweiCloudSdkPackage "elb";
+  huaweicloudsdkeps = buildHuaweiCloudSdkPackage "eps";
+  huaweicloudsdker = buildHuaweiCloudSdkPackage "er";
+  huaweicloudsdkesw = buildHuaweiCloudSdkPackage "esw";
+  huaweicloudsdkevs = buildHuaweiCloudSdkPackage "evs";
+  huaweicloudsdkfrs = buildHuaweiCloudSdkPackage "frs";
+  huaweicloudsdkfunctiongraph = buildHuaweiCloudSdkPackage "functiongraph";
+  huaweicloudsdkga = buildHuaweiCloudSdkPackage "ga";
+  huaweicloudsdkgaussdb = buildHuaweiCloudSdkPackage "gaussdb";
+  huaweicloudsdkgaussdbfornosql = buildHuaweiCloudSdkPackage "gaussdbfornosql";
+  huaweicloudsdkgaussdbforopengauss = buildHuaweiCloudSdkPackage "gaussdbforopengauss";
+  huaweicloudsdkgeip = buildHuaweiCloudSdkPackage "geip";
+  huaweicloudsdkges = buildHuaweiCloudSdkPackage "ges";
+  huaweicloudsdkgsl = buildHuaweiCloudSdkPackage "gsl";
+  huaweicloudsdkhilens = buildHuaweiCloudSdkPackage "hilens";
+  huaweicloudsdkhss = buildHuaweiCloudSdkPackage "hss";
+  huaweicloudsdkiam = buildHuaweiCloudSdkPackage "iam";
+  huaweicloudsdkiamaccessanalyzer = buildHuaweiCloudSdkPackage "iamaccessanalyzer";
+  huaweicloudsdkidentitycenter = buildHuaweiCloudSdkPackage "identitycenter";
+  huaweicloudsdkidentitycenteroidc = buildHuaweiCloudSdkPackage "identitycenteroidc";
+  huaweicloudsdkidentitycenterportalapi = buildHuaweiCloudSdkPackage "identitycenterportalapi";
+  huaweicloudsdkidentitycenterscim = buildHuaweiCloudSdkPackage "identitycenterscim";
+  huaweicloudsdkidentitycenterstore = buildHuaweiCloudSdkPackage "identitycenterstore";
+  huaweicloudsdkidme = buildHuaweiCloudSdkPackage "idme";
+  huaweicloudsdkidmeclassicapi = buildHuaweiCloudSdkPackage "idmeclassicapi";
+  huaweicloudsdkiec = buildHuaweiCloudSdkPackage "iec";
+  huaweicloudsdkief = buildHuaweiCloudSdkPackage "ief";
+  huaweicloudsdkimage = buildHuaweiCloudSdkPackage "image";
+  huaweicloudsdkimagesearch = buildHuaweiCloudSdkPackage "imagesearch";
+  huaweicloudsdkims = buildHuaweiCloudSdkPackage "ims";
+  huaweicloudsdkiotanalytics = buildHuaweiCloudSdkPackage "iotanalytics";
+  huaweicloudsdkiotda = buildHuaweiCloudSdkPackage "iotda";
+  huaweicloudsdkiotdm = buildHuaweiCloudSdkPackage "iotdm";
+  huaweicloudsdkiotedge = buildHuaweiCloudSdkPackage "iotedge";
+  huaweicloudsdkivs = buildHuaweiCloudSdkPackage "ivs";
+  huaweicloudsdkkafka = buildHuaweiCloudSdkPackage "kafka";
+  huaweicloudsdkkms = buildHuaweiCloudSdkPackage "kms";
+  huaweicloudsdkkoomessage = buildHuaweiCloudSdkPackage "koomessage";
+  huaweicloudsdkkps = buildHuaweiCloudSdkPackage "kps";
+  huaweicloudsdkkvs = buildHuaweiCloudSdkPackage "kvs";
+  huaweicloudsdklakeformation = buildHuaweiCloudSdkPackage "lakeformation";
+  huaweicloudsdklive = buildHuaweiCloudSdkPackage "live";
+  huaweicloudsdklts = buildHuaweiCloudSdkPackage "lts";
+  huaweicloudsdkmapds = buildHuaweiCloudSdkPackage "mapds";
+  huaweicloudsdkmas = buildHuaweiCloudSdkPackage "mas";
+  huaweicloudsdkmastudio = buildHuaweiCloudSdkPackage "mastudio";
+  huaweicloudsdkmeeting = buildHuaweiCloudSdkPackage "meeting";
+  huaweicloudsdkmetastudio = buildHuaweiCloudSdkPackage "metastudio";
+  huaweicloudsdkmodelarts = buildHuaweiCloudSdkPackage "modelarts";
+  huaweicloudsdkmoderation = buildHuaweiCloudSdkPackage "moderation";
+  huaweicloudsdkmpc = buildHuaweiCloudSdkPackage "mpc";
+  huaweicloudsdkmrs = buildHuaweiCloudSdkPackage "mrs";
+  huaweicloudsdkmsgsms = buildHuaweiCloudSdkPackage "msgsms";
+  huaweicloudsdkmssi = buildHuaweiCloudSdkPackage "mssi";
+  huaweicloudsdknat = buildHuaweiCloudSdkPackage "nat";
+  huaweicloudsdknlp = buildHuaweiCloudSdkPackage "nlp";
+  huaweicloudsdkobs = buildHuaweiCloudSdkPackage "obs";
+  huaweicloudsdkocr = buildHuaweiCloudSdkPackage "ocr";
+  huaweicloudsdkoctopus = buildHuaweiCloudSdkPackage "octopus";
+  huaweicloudsdkoms = buildHuaweiCloudSdkPackage "oms";
+  huaweicloudsdkoptverse = buildHuaweiCloudSdkPackage "optverse";
+  huaweicloudsdkorganizations = buildHuaweiCloudSdkPackage "organizations";
+  huaweicloudsdkorgid = buildHuaweiCloudSdkPackage "orgid";
+  huaweicloudsdkoroas = buildHuaweiCloudSdkPackage "oroas";
+  huaweicloudsdkosm = buildHuaweiCloudSdkPackage "osm";
+  huaweicloudsdkpangulargemodels = buildHuaweiCloudSdkPackage "pangulargemodels";
+  huaweicloudsdkprojectman = buildHuaweiCloudSdkPackage "projectman";
+  huaweicloudsdkrabbitmq = buildHuaweiCloudSdkPackage "rabbitmq";
+  huaweicloudsdkram = buildHuaweiCloudSdkPackage "ram";
+  huaweicloudsdkrc = buildHuaweiCloudSdkPackage "rc";
+  huaweicloudsdkrds = buildHuaweiCloudSdkPackage "rds";
+  huaweicloudsdkres = buildHuaweiCloudSdkPackage "res";
+  huaweicloudsdkrfs = buildHuaweiCloudSdkPackage "rfs";
+  huaweicloudsdkrgc = buildHuaweiCloudSdkPackage "rgc";
+  huaweicloudsdkrms = buildHuaweiCloudSdkPackage "rms";
+  huaweicloudsdkrocketmq = buildHuaweiCloudSdkPackage "rocketmq";
+  huaweicloudsdkroma = buildHuaweiCloudSdkPackage "roma";
+  huaweicloudsdksa = buildHuaweiCloudSdkPackage "sa";
+  huaweicloudsdkscm = buildHuaweiCloudSdkPackage "scm";
+  huaweicloudsdksdrs = buildHuaweiCloudSdkPackage "sdrs";
+  huaweicloudsdksecmaster = buildHuaweiCloudSdkPackage "secmaster";
+  huaweicloudsdkservicestage = buildHuaweiCloudSdkPackage "servicestage";
+  huaweicloudsdksfsturbo = buildHuaweiCloudSdkPackage "sfsturbo";
+  huaweicloudsdksis = buildHuaweiCloudSdkPackage "sis";
+  huaweicloudsdksmn = buildHuaweiCloudSdkPackage "smn";
+  huaweicloudsdksmnglobal = buildHuaweiCloudSdkPackage "smnglobal";
+  huaweicloudsdksms = buildHuaweiCloudSdkPackage "sms";
+  huaweicloudsdksmsapi = buildHuaweiCloudSdkPackage "smsapi";
+  huaweicloudsdksts = buildHuaweiCloudSdkPackage "sts";
+  huaweicloudsdkswr = buildHuaweiCloudSdkPackage "swr";
+  huaweicloudsdktics = buildHuaweiCloudSdkPackage "tics";
+  huaweicloudsdktms = buildHuaweiCloudSdkPackage "tms";
+  huaweicloudsdkucs = buildHuaweiCloudSdkPackage "ucs";
+  huaweicloudsdkugo = buildHuaweiCloudSdkPackage "ugo";
+  huaweicloudsdkvas = buildHuaweiCloudSdkPackage "vas";
+  huaweicloudsdkvcm = buildHuaweiCloudSdkPackage "vcm";
+  huaweicloudsdkversatile = buildHuaweiCloudSdkPackage "versatile";
+  huaweicloudsdkvod = buildHuaweiCloudSdkPackage "vod";
+  huaweicloudsdkvpc = buildHuaweiCloudSdkPackage "vpc";
+  huaweicloudsdkvpcep = buildHuaweiCloudSdkPackage "vpcep";
+  huaweicloudsdkvpn = buildHuaweiCloudSdkPackage "vpn";
+  huaweicloudsdkwaf = buildHuaweiCloudSdkPackage "waf";
+  huaweicloudsdkworkspace = buildHuaweiCloudSdkPackage "workspace";
+  huaweicloudsdkworkspaceapp = buildHuaweiCloudSdkPackage "workspaceapp";
+}
diff --git a/pkgs/development/python-modules/huaweicloudsdk/update.sh b/pkgs/development/python-modules/huaweicloudsdk/update.sh
new file mode 100644
index 000000000000..6c53e5068dc4
--- /dev/null
+++ b/pkgs/development/python-modules/huaweicloudsdk/update.sh
@@ -0,0 +1,111 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nixfmt-tree nix-update xmlstarlet
+
+set -eu -o pipefail
+
+nix-update python3Packages.huaweicloudsdkcore --commit --build
+
+source_file=pkgs/development/python-modules/huaweicloudsdk/default.nix
+
+repo=huaweicloud-sdk-python-v3
+owner=huaweicloud
+
+version=$(curl -s https://pypi.org/pypi/huaweicloudsdkcore/json | jq -r '.info.version')
+old_version=$(awk -F'"' '/version = / { print $2; exit }' "$source_file")
+
+echo "Updating ${repo} from ${old_version} to ${version}"
+
+if [ "$version" = "$old_version" ]; then
+  echo "${source_file} already at ${version}; nothing to do"
+  exit 0
+fi
+
+archive_url="https://github.com/${owner}/${repo}/archive/refs/tags/v${version}.tar.gz"
+prefetched_hash=$(nix-prefetch-url --type sha256 "$archive_url")
+sri_hash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$prefetched_hash")"
+
+tmp_dir=$(mktemp -d)
+cleanup() {
+  rm -rf "$tmp_dir"
+}
+trap cleanup EXIT
+
+archive_tar="$tmp_dir/repo.tar.gz"
+curl -L --fail --silent --show-error "$archive_url" -o "$archive_tar"
+tar -xzf "$archive_tar" -C "$tmp_dir"
+repo_root="$tmp_dir/${repo}-${version}"
+
+if [ ! -d "$repo_root" ]; then
+  echo "Unable to find extracted repository root: $repo_root" >&2
+  exit 1
+fi
+
+mapfile -t services < <(
+  find "$repo_root" -maxdepth 1 -mindepth 1 -type d -name 'huaweicloud-sdk-*' \
+    -printf '%f\n' \
+  | sed 's/^huaweicloud-sdk-//' \
+  | sort
+)
+
+if [ "${#services[@]}" -eq 0 ]; then
+  echo "No service directories found in ${repo_root}" >&2
+  exit 1
+fi
+
+entries_file="$tmp_dir/entries.nix"
+for service in "${services[@]}"; do
+  printf '  huaweicloudsdk%s = buildHuaweiCloudSdkPackage "%s";\n' "$service" "$service" >> "$entries_file"
+done
+
+awk -v version="$version" -v hash="$sri_hash" -v entries_file="$entries_file" '
+  BEGIN {
+    while ((getline line < entries_file) > 0) {
+      entries = entries line "\n"
+    }
+    close(entries_file)
+    in_attrset = 0
+    replaced_attrset = 0
+  }
+
+  {
+    if ($0 ~ /^[[:space:]]*version = /) {
+      print "      version = \"" version "\";"
+      next
+    }
+    if ($0 ~ /^[[:space:]]*hash = /) {
+      print "        hash = \"" hash "\";"
+      next
+    }
+
+    if (!replaced_attrset && $0 ~ /^in$/) {
+      print
+      in_attrset = 1
+      next
+    }
+
+    if (in_attrset && $0 ~ /^\{$/) {
+      print
+      printf "%s", entries
+      next
+    }
+
+    if (in_attrset && $0 ~ /^\}$/) {
+      print
+      in_attrset = 0
+      replaced_attrset = 1
+      next
+    }
+
+    if (in_attrset) {
+      next
+    }
+
+    print
+  }
+' "$source_file" > "$tmp_dir/default.nix"
+
+cp "$tmp_dir/default.nix" "$source_file"
+
+treefmt "$source_file"
+
+git commit "$source_file" -m "python3Packages.huaweicloudsdk: ${old_version} -> ${version}"
diff --git a/pkgs/development/python-modules/huaweicloudsdkcore/default.nix b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
new file mode 100644
index 000000000000..ef089ae6ebda
--- /dev/null
+++ b/pkgs/development/python-modules/huaweicloudsdkcore/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  certifi,
+  defusedxml,
+  fetchFromGitHub,
+  hatchling,
+  pyasn1,
+  pymongo,
+  pyyaml,
+  requests-toolbelt,
+  simplejson,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "huaweicloudsdkcore";
+  version = "3.1.210";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "huaweicloud";
+    repo = "huaweicloud-sdk-python-v3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F8qJVDuGM1YD4dmdcaRaDGHkGbV/w6onAQ8dbvS8hrk=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/huaweicloud-sdk-core";
+
+  pythonRelaxDeps = [
+    "pyasn1"
+    "pymongo"
+  ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    certifi
+    defusedxml
+    pyasn1
+    pymongo
+    pyyaml
+    requests-toolbelt
+    simplejson
+    six
+  ];
+
+  # All components are stored in a mono repo
+  doCheck = false;
+
+  pythonImportsCheck = [ "huaweicloudsdkcore" ];
+
+  meta = {
+    description = "Core module of Huawei Cloud Python SDK";
+    homepage = "https://github.com/huaweicloud/huaweicloud-sdk-python-v3";
+    changelog = "https://github.com/huaweicloud/huaweicloud-sdk-python-v3/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9cb0c73e428..24ae5c484a2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7801,6 +7801,198 @@ self: super: with self; {
 
   huawei-lte-api = callPackage ../development/python-modules/huawei-lte-api { };
 
+  inherit (callPackage ../development/python-modules/huaweicloudsdk { })
+    huaweicloudsdkaad
+    huaweicloudsdkagentarts
+    huaweicloudsdkagentidentity
+    huaweicloudsdkantiddos
+    huaweicloudsdkaom
+    huaweicloudsdkaos
+    huaweicloudsdkapig
+    huaweicloudsdkapm
+    huaweicloudsdkas
+    huaweicloudsdkasm
+    huaweicloudsdkastrozero
+    huaweicloudsdkbcc
+    huaweicloudsdkbcs
+    huaweicloudsdkbms
+    huaweicloudsdkbss
+    huaweicloudsdkbssintl
+    huaweicloudsdkcae
+    huaweicloudsdkcampusgo
+    huaweicloudsdkcbh
+    huaweicloudsdkcbr
+    huaweicloudsdkcbs
+    huaweicloudsdkcc
+    huaweicloudsdkcce
+    huaweicloudsdkccm
+    huaweicloudsdkcdm
+    huaweicloudsdkcdn
+    huaweicloudsdkces
+    huaweicloudsdkcfw
+    huaweicloudsdkclassroom
+    huaweicloudsdkclouddc
+    huaweicloudsdkcloudide
+    huaweicloudsdkcloudpond
+    huaweicloudsdkcloudrtc
+    huaweicloudsdkcloudtable
+    huaweicloudsdkcloudtest
+    huaweicloudsdkcoc
+    huaweicloudsdkcodeartsartifact
+    huaweicloudsdkcodeartsbuild
+    huaweicloudsdkcodeartscheck
+    huaweicloudsdkcodeartsdeploy
+    huaweicloudsdkcodeartsgovernance
+    huaweicloudsdkcodeartside
+    huaweicloudsdkcodeartsinspector
+    huaweicloudsdkcodeartspipeline
+    huaweicloudsdkcodeartsrepo
+    huaweicloudsdkcodecraft
+    huaweicloudsdkconfig
+    huaweicloudsdkcpcs
+    huaweicloudsdkcph
+    huaweicloudsdkcpts
+    huaweicloudsdkcse
+    huaweicloudsdkcsms
+    huaweicloudsdkcss
+    huaweicloudsdkcts
+    huaweicloudsdkdas
+    huaweicloudsdkdataartsfabric
+    huaweicloudsdkdataartsfabricep
+    huaweicloudsdkdataartsstudio
+    huaweicloudsdkdbss
+    huaweicloudsdkdc
+    huaweicloudsdkdcc
+    huaweicloudsdkdcos
+    huaweicloudsdkdcs
+    huaweicloudsdkddm
+    huaweicloudsdkdds
+    huaweicloudsdkdeh
+    huaweicloudsdkdevstar
+    huaweicloudsdkdgc
+    huaweicloudsdkdis
+    huaweicloudsdkdlf
+    huaweicloudsdkdli
+    huaweicloudsdkdns
+    huaweicloudsdkdris
+    huaweicloudsdkdrs
+    huaweicloudsdkdsc
+    huaweicloudsdkdwr
+    huaweicloudsdkdws
+    huaweicloudsdkec
+    huaweicloudsdkecs
+    huaweicloudsdkedgesec
+    huaweicloudsdkeg
+    huaweicloudsdkeihealth
+    huaweicloudsdkeip
+    huaweicloudsdkelb
+    huaweicloudsdkeps
+    huaweicloudsdker
+    huaweicloudsdkesw
+    huaweicloudsdkevs
+    huaweicloudsdkfrs
+    huaweicloudsdkfunctiongraph
+    huaweicloudsdkga
+    huaweicloudsdkgaussdb
+    huaweicloudsdkgaussdbfornosql
+    huaweicloudsdkgaussdbforopengauss
+    huaweicloudsdkgeip
+    huaweicloudsdkges
+    huaweicloudsdkgsl
+    huaweicloudsdkhilens
+    huaweicloudsdkhss
+    huaweicloudsdkiam
+    huaweicloudsdkiamaccessanalyzer
+    huaweicloudsdkidentitycenter
+    huaweicloudsdkidentitycenteroidc
+    huaweicloudsdkidentitycenterportalapi
+    huaweicloudsdkidentitycenterscim
+    huaweicloudsdkidentitycenterstore
+    huaweicloudsdkidme
+    huaweicloudsdkidmeclassicapi
+    huaweicloudsdkiec
+    huaweicloudsdkief
+    huaweicloudsdkimage
+    huaweicloudsdkimagesearch
+    huaweicloudsdkims
+    huaweicloudsdkiotanalytics
+    huaweicloudsdkiotda
+    huaweicloudsdkiotdm
+    huaweicloudsdkiotedge
+    huaweicloudsdkivs
+    huaweicloudsdkkafka
+    huaweicloudsdkkms
+    huaweicloudsdkkoomessage
+    huaweicloudsdkkps
+    huaweicloudsdkkvs
+    huaweicloudsdklakeformation
+    huaweicloudsdklive
+    huaweicloudsdklts
+    huaweicloudsdkmapds
+    huaweicloudsdkmas
+    huaweicloudsdkmastudio
+    huaweicloudsdkmeeting
+    huaweicloudsdkmetastudio
+    huaweicloudsdkmodelarts
+    huaweicloudsdkmoderation
+    huaweicloudsdkmpc
+    huaweicloudsdkmrs
+    huaweicloudsdkmsgsms
+    huaweicloudsdkmssi
+    huaweicloudsdknat
+    huaweicloudsdknlp
+    huaweicloudsdkobs
+    huaweicloudsdkocr
+    huaweicloudsdkoctopus
+    huaweicloudsdkoms
+    huaweicloudsdkoptverse
+    huaweicloudsdkorganizations
+    huaweicloudsdkorgid
+    huaweicloudsdkoroas
+    huaweicloudsdkosm
+    huaweicloudsdkpangulargemodels
+    huaweicloudsdkprojectman
+    huaweicloudsdkrabbitmq
+    huaweicloudsdkram
+    huaweicloudsdkrc
+    huaweicloudsdkrds
+    huaweicloudsdkres
+    huaweicloudsdkrfs
+    huaweicloudsdkrgc
+    huaweicloudsdkrms
+    huaweicloudsdkrocketmq
+    huaweicloudsdkroma
+    huaweicloudsdksa
+    huaweicloudsdkscm
+    huaweicloudsdksdrs
+    huaweicloudsdksecmaster
+    huaweicloudsdkservicestage
+    huaweicloudsdksfsturbo
+    huaweicloudsdksis
+    huaweicloudsdksmn
+    huaweicloudsdksmnglobal
+    huaweicloudsdksms
+    huaweicloudsdksmsapi
+    huaweicloudsdksts
+    huaweicloudsdkswr
+    huaweicloudsdktics
+    huaweicloudsdktms
+    huaweicloudsdkucs
+    huaweicloudsdkugo
+    huaweicloudsdkvas
+    huaweicloudsdkvcm
+    huaweicloudsdkversatile
+    huaweicloudsdkvod
+    huaweicloudsdkvpc
+    huaweicloudsdkvpcep
+    huaweicloudsdkvpn
+    huaweicloudsdkwaf
+    huaweicloudsdkworkspace
+    huaweicloudsdkworkspaceapp
+    ;
+
+  huaweicloudsdkcore = callPackage ../development/python-modules/huaweicloudsdkcore { };
+
   hueble = callPackage ../development/python-modules/hueble { };
 
   huepy = callPackage ../development/python-modules/huepy { };
