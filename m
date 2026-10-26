From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stalwart_1_0.webui: 1.0.11 -> 2.0.0
Date: Mon, 26 Oct 2026 20:21:36 +0000
Message-ID: <579380.patch.82369a4d8c3c@nixpkgs.nixlore.dev>
In-Reply-To: <579380@nixpkgs.nixlore.dev>
References: <579380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579380/commits/82369a4d8c3c4ae91616b16b507e07045fc39bef
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream moved tests to private repository [1]

* diff: stalwartlabs/webui@v1.0.11...v2.0.0
* changelog: https://github.com/stalwartlabs/webui/releases/tag/v2.0.0
* remove `VITE_OAUTH_CLIENT_ID`
  https://github.com/NixOS/nixpkgs/pull/579380#discussion_r4396010249

[1] https://stalw.art/blog/protecting-stalwart/
---
 pkgs/by-name/st/stalwart_1_0/package.nix |  4 +-
 pkgs/by-name/st/stalwart_1_0/webui.nix   | 68 ++++++++++++++++++++++++
 2 files changed, 70 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/st/stalwart_1_0/webui.nix

diff --git a/pkgs/by-name/st/stalwart_1_0/package.nix b/pkgs/by-name/st/stalwart_1_0/package.nix
index 4422a5cb71f9..66310a514cbd 100644
--- a/pkgs/by-name/st/stalwart_1_0/package.nix
+++ b/pkgs/by-name/st/stalwart_1_0/package.nix
@@ -247,11 +247,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
-    webui = callPackage ../stalwart_0_16/webui.nix { };
-    spam-filter = callPackage ../stalwart_0_16/spam-filter.nix { };
+    webui = callPackage ./webui.nix { };
     # subpackages have distinct version numbers, so we can't use nix-update's `--subpackage`
     updateScript = _experimental-update-script-combinators.sequence [
       (nix-update-script { })
+      (nix-update-script { attrPath = "stalwart_1_0.webui"; })
     ];
   };
 
diff --git a/pkgs/by-name/st/stalwart_1_0/webui.nix b/pkgs/by-name/st/stalwart_1_0/webui.nix
new file mode 100644
index 000000000000..1f897bd16127
--- /dev/null
+++ b/pkgs/by-name/st/stalwart_1_0/webui.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildNpmPackage,
+  zip,
+  stalwart_1_0,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "webui";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "webui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aV88bOi9zInbxm0dttDWW+2R44QvqeG/NnNwlurbZjY=";
+  };
+
+  npmDepsHash = "sha256-OUnppxKgBmTmzwc4VKuzcYQR7K3aLE3hTbl3zEPyr9Q=";
+  __structuredAttrs = true;
+
+  env = {
+    # https://github.com/stalwartlabs/webui/tree/main#environment-variables
+    # https://github.com/stalwartlabs/webui/blob/main/.env.development
+    VITE_API_BASE_URL = "";
+  };
+
+  nativeBuildInputs = [ zip ];
+  preBuild = ''
+    rm .env.development
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cd dist
+    zip -r $out/webui.zip *
+    cd ..
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Stalwart WebUI";
+    longDescription = ''
+      Stalwart WebUI is schema-driven single-page application for administering Stalwart.
+
+      After authentication the panel fetches a JSON schema from the server and dynamically
+      generates all forms, lists, navigation, and layouts from that schema. Nothing is hardcoded.
+    '';
+    homepage = "https://github.com/stalwartlabs/webui";
+    changelog = "https://github.com/stalwartlabs/webui/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.OR [
+      lib.licenses.agpl3Only
+      {
+        fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";
+        url = "https://github.com/stalwartlabs/webui/blob/main/LICENSES/LicenseRef-SEL.txt";
+        free = false;
+        redistributable = false;
+      }
+    ];
+    inherit (stalwart_1_0.meta) maintainers;
+  };
+})
