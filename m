From: "adjoly" <contact@adjoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.st-pages: init at 1.0.1
Date: Sat, 09 Aug 2025 14:46:40 +0000
Message-ID: <432281.patch.1cbb00d98693@nixpkgs.nixlore.dev>
In-Reply-To: <432281@nixpkgs.nixlore.dev>
References: <432281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432281/commits/1cbb00d98693806dc6b46b96adfdd2a23faaaf99
X-GitHub-Login: KeyZox71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/st-pages/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/st-pages/default.nix

diff --git a/pkgs/development/python-modules/st-pages/default.nix b/pkgs/development/python-modules/st-pages/default.nix
new file mode 100644
index 000000000000..7a52543e66ed
--- /dev/null
+++ b/pkgs/development/python-modules/st-pages/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  streamlit,
+  poetry-core,
+}:
+buildPythonPackage rec {
+  pname = "st-pages";
+  version = "1.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "blackary";
+    repo = "st_pages";
+    tag = "v${version}";
+    hash = "sha256-sJXgpRiducJVYuyvVvTZthHnIJyIRn+f9Uw/wAMfnm0=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    streamlit
+  ];
+
+  meta = {
+    description = "An experimental version of Streamlit Multi-Page Apps";
+    homepage = "https://github.com/blackary/st_pages";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      keyzox
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4870605e1404..0f6cecbdd42f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17235,6 +17235,8 @@ self: super: with self; {
 
   ssort = callPackage ../development/python-modules/ssort { };
 
+  st-pages = callPackage ../development/python-modules/st-pages { };
+
   stable-baselines3 = callPackage ../development/python-modules/stable-baselines3 { };
 
   stack-data = callPackage ../development/python-modules/stack-data { };
