From: "Carman Fu" <huivioemp1bs@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.streamlit-sortables: init at 0.3.1
Date: Mon, 17 Nov 2025 14:01:27 +0000
Message-ID: <462583.patch.d155fa397afe@nixpkgs.nixlore.dev>
In-Reply-To: <462583@nixpkgs.nixlore.dev>
References: <462583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462583/commits/d155fa397afe003661e2e253468ea029fcd74a44
X-GitHub-Login: Futarimiti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../streamlit-sortables/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamlit-sortables/default.nix

diff --git a/pkgs/development/python-modules/streamlit-sortables/default.nix b/pkgs/development/python-modules/streamlit-sortables/default.nix
new file mode 100644
index 000000000000..54b0cad37153
--- /dev/null
+++ b/pkgs/development/python-modules/streamlit-sortables/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  streamlit,
+}:
+
+buildPythonPackage rec {
+  pname = "streamlit-sortables";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ohtaman";
+    repo = "streamlit-sortables";
+    rev = "v${version}";
+    hash = "sha256-nDUkcPVh/zqYajtcVS2MvHYH3WvcNLuaMEFnEnHJ9NI=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ streamlit ];
+
+  pythonImportsCheck = [ "streamlit_sortables" ];
+
+  meta = {
+    description = "Streamlit component for sortable items";
+    homepage = "https://github.com/ohtaman/streamlit-sortables";
+    changelog = "https://github.com/ohtaman/streamlit-sortables/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.carman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79d3dc79a613..eb1b08c98cb3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17970,6 +17970,8 @@ self: super: with self; {
 
   streamlit = callPackage ../development/python-modules/streamlit { };
 
+  streamlit-sortables = callPackage ../development/python-modules/streamlit-sortables { };
+
   streamz = callPackage ../development/python-modules/streamz { };
 
   strenum = callPackage ../development/python-modules/strenum { };
