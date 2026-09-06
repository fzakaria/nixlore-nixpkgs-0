From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.doujinshi-dl-nhentai: init at 1.2.1
Date: Sun, 06 Sep 2026 17:47:09 +0000
Message-ID: <560622.patch.fdc59d815b43@nixpkgs.nixlore.dev>
In-Reply-To: <560622@nixpkgs.nixlore.dev>
References: <560622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560622/commits/fdc59d815b439c937a728e8353cf0c88cb413fa3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doujinshi-dl-nhentai/default.nix          | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/doujinshi-dl-nhentai/default.nix

diff --git a/pkgs/development/python-modules/doujinshi-dl-nhentai/default.nix b/pkgs/development/python-modules/doujinshi-dl-nhentai/default.nix
new file mode 100644
index 000000000000..c097e24bb5e7
--- /dev/null
+++ b/pkgs/development/python-modules/doujinshi-dl-nhentai/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  requests,
+  beautifulsoup4,
+  tabulate,
+  iso8601,
+  httpx,
+}:
+
+buildPythonPackage rec {
+  pname = "doujinshi-dl-nhentai";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "RicterZ";
+    repo = "doujinshi-dl-nhentai";
+    tag = "v${version}";
+    hash = "sha256-PNUbl7ovl9VLAnasWG1Us6Ur68HOxLRgaWzKRzuyz3k=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    requests
+    beautifulsoup4
+    tabulate
+    iso8601
+    httpx
+  ];
+
+  pythonRemoveDeps = [
+    "doujinshi-dl"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "nhentai plugin for doujinshi-dl";
+    homepage = "https://github.com/RicterZ/doujinshi-dl-nhentai";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7903bf483d65..653c179121f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5142,6 +5142,8 @@ self: super: with self; {
 
   doubles = callPackage ../development/python-modules/doubles { };
 
+  doujinshi-dl-nhentai = callPackage ../development/python-modules/doujinshi-dl-nhentai { };
+
   dowhen = callPackage ../development/python-modules/dowhen { };
 
   downloader-cli = callPackage ../development/python-modules/downloader-cli { };
