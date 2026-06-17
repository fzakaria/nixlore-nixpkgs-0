From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] python3Packages.lacme: init at 1.0.5
Date: Wed, 17 Jun 2026 10:04:13 +0000
Message-ID: <532604.patch.26c13dd8ed58@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/26c13dd8ed58d781cfad4442cd42bab860e6cad0
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lacme/default.nix          | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/lacme/default.nix

diff --git a/pkgs/development/python-modules/lacme/default.nix b/pkgs/development/python-modules/lacme/default.nix
new file mode 100644
index 000000000000..33175d951059
--- /dev/null
+++ b/pkgs/development/python-modules/lacme/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  cryptography,
+  acme,
+  httpx,
+}:
+
+buildPythonPackage rec {
+  pname = "lacme";
+  version = "1.0.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1375hprc5fy9lr0crg84y2nd03rp9z8zpmzpk8k1r7wah1kbgkf1";
+  };
+
+  build-system = [ hatchling ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling>=1.29" "hatchling>=1.28"
+  '';
+
+  dependencies = [
+    cryptography
+    acme
+    httpx
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "A lightweight ACME client for Python";
+    homepage = "https://github.com/turnstonelabs/lacme";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86dca254f1ed..c02db78273b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8944,6 +8944,8 @@ self: super: with self; {
 
   laces = callPackage ../development/python-modules/laces { };
 
+  lacme = callPackage ../development/python-modules/lacme { };
+
   lacrosse-view = callPackage ../development/python-modules/lacrosse-view { };
 
   lacuscore = callPackage ../development/python-modules/lacuscore { };
