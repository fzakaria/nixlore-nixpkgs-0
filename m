From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.uv-dynamic-versioning: add setup hook
Date: Mon, 01 Sep 2025 09:45:08 +0000
Message-ID: <439126.patch.52338b9539ab@nixpkgs.nixlore.dev>
In-Reply-To: <439126@nixpkgs.nixlore.dev>
References: <439126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439126/commits/52338b9539ab6c0519fbd374c2680729446b6af3
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uv-dynamic-versioning/default.nix      | 2 ++
 .../python-modules/uv-dynamic-versioning/setup-hook.sh    | 8 ++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/development/python-modules/uv-dynamic-versioning/setup-hook.sh

diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
index d76baa765f01..e4148893980b 100644
--- a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  setupHook = ./setup-hook.sh;
+
   meta = {
     description = "Dynamic versioning based on VCS tags for uv/hatch project";
     homepage = "https://github.com/ninoseki/uv-dynamic-versioning";
diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/setup-hook.sh b/pkgs/development/python-modules/uv-dynamic-versioning/setup-hook.sh
new file mode 100644
index 000000000000..a347fced2959
--- /dev/null
+++ b/pkgs/development/python-modules/uv-dynamic-versioning/setup-hook.sh
@@ -0,0 +1,8 @@
+uv-version-pretend-hook() {
+  echo "Setting UV_DYNAMIC_VERSIONING_BYPASS to $version"
+  export UV_DYNAMIC_VERSIONING_BYPASS=$version
+}
+
+if [ -z "${dontBypassUvDynamicVersioning-}" ]; then
+  preBuildHooks+=(uv-version-pretend-hook)
+fi
