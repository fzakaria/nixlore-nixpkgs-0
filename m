From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.elasticsearch9: init at 9.3.0
Date: Tue, 10 Nov 2026 14:22:54 +0000
Message-ID: <586139.patch.2433599016d2@nixpkgs.nixlore.dev>
In-Reply-To: <586139@nixpkgs.nixlore.dev>
References: <586139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586139/commits/2433599016d2d9635f9d4c5e99ae47fe8173014f
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elasticsearch9/default.nix | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/elasticsearch9/default.nix

diff --git a/pkgs/development/python-modules/elasticsearch9/default.nix b/pkgs/development/python-modules/elasticsearch9/default.nix
new file mode 100644
index 000000000000..fef3fec07c63
--- /dev/null
+++ b/pkgs/development/python-modules/elasticsearch9/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  aiohttp,
+  anyio,
+  buildPythonPackage,
+  elastic-transport_9,
+  fetchPypi,
+  hatchling,
+  orjson,
+  python-dateutil,
+  requests,
+  sniffio,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "elasticsearch9";
+  version = "9.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-WPj2PfqPLHXm2HVM6avl0noLL+35OHNW0z9zaKMvAXo=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    anyio
+    elastic-transport_9
+    python-dateutil
+    sniffio
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    async = [ aiohttp ];
+    requests = [ requests ];
+    orjson = [ orjson ];
+  };
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "elasticsearch9" ];
+
+  meta = {
+    description = "Official low-level client for Elasticsearch";
+    homepage = "https://github.com/elastic/elasticsearch-py";
+    changelog = "https://github.com/elastic/elasticsearch-py/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba64c5f60830..eae851138b1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5543,6 +5543,8 @@ self: super: with self; {
 
   elasticsearch8 = callPackage ../development/python-modules/elasticsearch8 { };
 
+  elasticsearch9 = callPackage ../development/python-modules/elasticsearch9 { };
+
   elasticsearchdsl = self.elasticsearch-dsl;
 
   electrickiwi-api = callPackage ../development/python-modules/electrickiwi-api { };
