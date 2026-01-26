From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bokeh-sampledata: don't use setuptools-git-versioning
Date: Mon, 26 Jan 2026 20:56:35 +0000
Message-ID: <484147.patch.001f6c68061d@nixpkgs.nixlore.dev>
In-Reply-To: <484147@nixpkgs.nixlore.dev>
References: <484147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484147/commits/001f6c68061d8e143bd693dc6a34e01404b3e231
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bokeh-sampledata/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh-sampledata/default.nix b/pkgs/development/python-modules/bokeh-sampledata/default.nix
index 200fa20c4588..aed05725d247 100644
--- a/pkgs/development/python-modules/bokeh-sampledata/default.nix
+++ b/pkgs/development/python-modules/bokeh-sampledata/default.nix
@@ -5,7 +5,6 @@
 
   # build-system
   setuptools,
-  setuptools-git-versioning,
 
   # dependencies
   icalendar,
@@ -23,9 +22,14 @@ buildPythonPackage rec {
     hash = "sha256-a4dK9bh45w8WEzaVrAfhXeOGQvqfrf33I/fUIzOWevQ=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "setuptools-git-versioning"' "" \
+      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
+  '';
+
   build-system = [
     setuptools
-    setuptools-git-versioning
   ];
 
   dependencies = [
