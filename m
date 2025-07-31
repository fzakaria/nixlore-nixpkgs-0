From: "Siege" <15473103+Siegema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] supafunc: init at 0.10.1
Date: Thu, 31 Jul 2025 14:49:06 +0000
Message-ID: <429864.patch.c27e35cb91dc@nixpkgs.nixlore.dev>
In-Reply-To: <429864@nixpkgs.nixlore.dev>
References: <429864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429864/commits/c27e35cb91dc93a6f1e37818934a14f3b745a298
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 636ab3caccdc16194f64fa805b6e4963063996cb)
---
 .../python-modules/supafunc/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/supafunc/default.nix

diff --git a/pkgs/development/python-modules/supafunc/default.nix b/pkgs/development/python-modules/supafunc/default.nix
new file mode 100644
index 000000000000..8ecce5f94487
--- /dev/null
+++ b/pkgs/development/python-modules/supafunc/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  strenum,
+  httpx,
+  h2,
+}:
+
+buildPythonPackage rec {
+  pname = "supafunc";
+  version = "0.10.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-pbM8i67La1KX0l2imiUD4uxn7mmG89RME35lG4pZoX0=";
+  };
+
+  dependencies = [
+    strenum
+    httpx
+    h2
+  ];
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "supafunc" ];
+
+  # tests are not in pypi package
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/supabase/functions-py";
+    license = lib.licenses.mit;
+    description = "Library for Supabase Functions";
+    maintainers = with lib.maintainers; [ siegema ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28caa93f7d5a..fa6453bf8a0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16902,6 +16902,10 @@ self: super: with self; {
 
   sunweg = callPackage ../development/python-modules/sunweg { };
 
+  supabase-functions = self.supafunc;
+
+  supafunc = callPackage ../development/python-modules/supafunc { };
+
   superqt = callPackage ../development/python-modules/superqt { };
 
   supervise-api = callPackage ../development/python-modules/supervise-api { };
