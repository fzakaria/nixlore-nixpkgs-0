From: "Matt Robenolt" <m@robenolt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jinja2-cli: 0.8.2 -> 1.0.0
Date: Thu, 08 Jan 2026 07:56:52 +0000
Message-ID: <477993.patch.21a27bb6b699@nixpkgs.nixlore.dev>
In-Reply-To: <477993@nixpkgs.nixlore.dev>
References: <477993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477993/commits/21a27bb6b699f2ed444c42b8d5c3afb40dc6f42a
X-GitHub-Login: mattrobenolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 ++++++
 pkgs/by-name/ji/jinja2-cli/package.nix | 24 ++++++++++++------------
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 875df5df80be..ffb876765648 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16490,6 +16490,12 @@
     githubId = 2075353;
     name = "Matt Polzin";
   };
+  mattrobenolt = {
+    email = "m@robenolt.com";
+    github = "mattrobenolt";
+    githubId = 375744;
+    name = "Matt Robenolt";
+  };
   MattSturgeon = {
     email = "matt@sturgeon.me.uk";
     github = "MattSturgeon";
diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
index 70f3a2bea768..39dd080cbac8 100644
--- a/pkgs/by-name/ji/jinja2-cli/package.nix
+++ b/pkgs/by-name/ji/jinja2-cli/package.nix
@@ -5,7 +5,6 @@
   extras ? [
     "hjson"
     "json5"
-    "toml"
     "xml"
     "yaml"
   ],
@@ -13,20 +12,22 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "jinja2-cli";
-  version = "0.8.2";
-  format = "pyproject";
+  version = "1.0.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mattrobenolt";
     repo = "jinja2-cli";
-    rev = version;
-    hash = "sha256-67gYt0nZX+VTVaoSxVXGzbRiXD7EMsVBFWC8wHo+Vw0=";
+    rev = "v${version}";
+    hash = "sha256-m7auOnk618sXet4paRJmQKVEp0LLi+7PIWx8P8IUQf0=";
   };
 
-  nativeBuildInputs = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.9.21,<0.10.0' 'uv_build>=0.9.9,<0.10.0'
+  '';
+
+  build-system = [ python3.pkgs.uv-build ];
 
   nativeCheckInputs = [
     python3.pkgs.pytestCheckHook
@@ -44,16 +45,15 @@ python3.pkgs.buildPythonApplication rec {
   optional-dependencies = with python3.pkgs; {
     hjson = [ hjson ];
     json5 = [ json5 ];
-    toml = [ toml ];
     xml = [ xmltodict ];
     yaml = [ pyyaml ];
   };
 
   meta = {
-    description = "CLI for Jinja2";
+    description = "The CLI for Jinja2";
     homepage = "https://github.com/mattrobenolt/jinja2-cli";
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.mattrobenolt ];
     mainProgram = "jinja2";
   };
 }
