From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.dingtalk-stream: init at 0.24.3
Date: Thu, 25 Jun 2026 11:24:38 +0000
Message-ID: <535249.patch.28397cf3c257@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/28397cf3c257e4da78c899d486f4362fb1a66d9e
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dingtalk-stream/default.nix               | 50 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/dingtalk-stream/default.nix

diff --git a/pkgs/development/python-modules/dingtalk-stream/default.nix b/pkgs/development/python-modules/dingtalk-stream/default.nix
new file mode 100644
index 000000000000..29d3c42a76b3
--- /dev/null
+++ b/pkgs/development/python-modules/dingtalk-stream/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build system
+  setuptools,
+  # Dependencies
+  aiohttp,
+  requests,
+  websockets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dingtalk-stream";
+  version = "0.24.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "open-dingtalk";
+    repo = "dingtalk-stream-sdk-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ShJwTb+ObaewGGki9pdW7VYOBK6CBXhcsTiBj/5N0kM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+    requests
+    websockets
+  ];
+
+  pythonImportsCheck = [
+    "dingtalk_stream"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python SDK for DingTalk Stream Mode API";
+    homepage = "https://github.com/open-dingtalk/dingtalk-stream-sdk-python";
+    changelog = "https://github.com/open-dingtalk/dingtalk-stream-sdk-python/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ LodWKobku ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7d412289e4e4..8111ec80fa87 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -198,6 +198,7 @@ mapAliases {
   dictpath = throw "'dictpath' has been renamed to/replaced by 'pathable'"; # Converted to throw 2025-10-29
   diff_cover = throw "'diff_cover' has been renamed to/replaced by 'diff-cover'"; # Converted to throw 2025-10-29
   digital-ocean = throw "'digital-ocean' has been renamed to/replaced by 'python-digitalocean'"; # Converted to throw 2025-10-29
+  dingtalk-stream-sdk-python = throw "'dingtalk-stream-sdk-python' has been renamed to/replaced by 'dingtalk-stream'"; # added 2026-06-25
   discogs_client = throw "'discogs_client' has been renamed to/replaced by 'discogs-client'"; # Converted to throw 2025-10-29
   distutils_extra = throw "'distutils_extra' has been renamed to/replaced by 'distutils-extra'"; # Converted to throw 2025-10-29
   dj-stripe = throw "dj-stripe has been removed because it is unused and broken"; # added 2025-07-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e63cea755ce3..dd67429d25a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4448,6 +4448,8 @@ self: super: with self; {
 
   dinghy = callPackage ../development/python-modules/dinghy { };
 
+  dingtalk-stream = callPackage ../development/python-modules/dingtalk-stream { };
+
   dingz = callPackage ../development/python-modules/dingz { };
 
   dio-chacon-wifi-api = callPackage ../development/python-modules/dio-chacon-wifi-api { };
