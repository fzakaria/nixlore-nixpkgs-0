From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.viztracer: init at 1.1.1
Date: Sat, 27 Jun 2026 23:32:03 +0000
Message-ID: <536140.patch.4a5269510ee4@nixpkgs.nixlore.dev>
In-Reply-To: <536140@nixpkgs.nixlore.dev>
References: <536140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536140/commits/4a5269510ee4562767291a6837a50174c6418eff
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/viztracer/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/viztracer/default.nix

diff --git a/pkgs/development/python-modules/viztracer/default.nix b/pkgs/development/python-modules/viztracer/default.nix
new file mode 100644
index 000000000000..e25f64fe7a9a
--- /dev/null
+++ b/pkgs/development/python-modules/viztracer/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  objprint,
+  orjson,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  __structuredAttrs = true;
+
+  pname = "viztracer";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gaogaotiantian";
+    repo = "viztracer";
+    tag = version;
+    hash = "sha256-j+PbPZY9ZmOyF0nPEP/Ba34HPx2SUPNlaXAjj3GG9dc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ objprint ];
+
+  optional-dependencies = {
+    full = [ orjson ];
+  };
+
+  pythonImportsCheck = [ "viztracer" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Debugging and profiling tool that can trace and visualize python code execution";
+    homepage = "https://github.com/gaogaotiantian/viztracer";
+    changelog = "https://github.com/gaogaotiantian/viztracer/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nemeott ];
+    mainProgram = "viztracer";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03d1906efcd4..51adf9ea08fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21465,6 +21465,8 @@ self: super: with self; {
     inherit (pkgs.libsForQt5) wrapQtAppsHook;
   };
 
+  viztracer = callPackage ../development/python-modules/viztracer { };
+
   vl-convert-python = callPackage ../development/python-modules/vl-convert-python {
     inherit (pkgs) protobuf;
   };
