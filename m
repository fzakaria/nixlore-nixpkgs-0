From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fava-dashboards: init at 0-unstable-2025-09-29
Date: Mon, 11 Aug 2025 10:27:55 +0000
Message-ID: <432770.patch.5c4d97ee49ef@nixpkgs.nixlore.dev>
In-Reply-To: <432770@nixpkgs.nixlore.dev>
References: <432770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432770/commits/5c4d97ee49ef56aa1f1809fcbcaa616d180a034b
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 .../fava-dashboards/default.nix               | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/fava-dashboards/default.nix

diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
new file mode 100644
index 000000000000..4532d8576e76
--- /dev/null
+++ b/pkgs/development/python-modules/fava-dashboards/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fava,
+  pyyaml,
+  beanquery,
+  hatch-vcs,
+  hatchling,
+}:
+buildPythonPackage {
+  pname = "fava-dashboards";
+  version = "0-unstable-2025-09-29";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andreasgerstmayr";
+    repo = "fava-dashboards";
+    rev = "96c815037c0afdc2b4adc220b9b1cb520499d555";
+    sha256 = "sha256-fgNUhXyRe6268F7Uf+91Ksv4ThDgQbGeWfYlLZ5m9rI";
+  };
+
+  propagatedBuildInputs = [
+    fava
+    pyyaml
+    beanquery
+  ];
+
+  nativeBuildInputs = [
+    hatch-vcs
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "fava_dashboards" ];
+
+  meta = {
+    homepage = "https://github.com/andreasgerstmayr/fava-dashboards";
+    description = "Custom Dashboards for Beancount in Fava";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ seberm ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb45c286334a..ac94d2583bc1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5115,6 +5115,8 @@ self: super: with self; {
 
   faust-cchardet = callPackage ../development/python-modules/faust-cchardet { };
 
+  fava-dashboards = callPackage ../development/python-modules/fava-dashboards { };
+
   favicon = callPackage ../development/python-modules/favicon { };
 
   fb-re2 = callPackage ../development/python-modules/fb-re2 { };
