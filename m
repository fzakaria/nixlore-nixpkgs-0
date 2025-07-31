From: "Siege" <15473103+Siegema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] storage3: init at 0.12.0
Date: Thu, 31 Jul 2025 14:49:05 +0000
Message-ID: <429864.patch.1f32f868f167@nixpkgs.nixlore.dev>
In-Reply-To: <429864@nixpkgs.nixlore.dev>
References: <429864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429864/commits/1f32f868f1673676af3a6c3222e615ee79fbe86c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8e0b7876860bfb8f5795c820ec8315bc0fd9f59)
---
 .../python-modules/storage3/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/storage3/default.nix

diff --git a/pkgs/development/python-modules/storage3/default.nix b/pkgs/development/python-modules/storage3/default.nix
new file mode 100644
index 000000000000..f022c39ccf80
--- /dev/null
+++ b/pkgs/development/python-modules/storage3/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  python-dateutil,
+  httpx,
+  h2,
+  deprecation,
+}:
+
+buildPythonPackage rec {
+  pname = "storage3";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "supabase";
+    repo = "storage-py";
+    rev = "v${version}";
+    hash = "sha256-3Z+j9n/seL1ZuB1djOVpA6Qci/Ygi9g8g2lLQGKRUHM=";
+  };
+
+  dependencies = [
+    python-dateutil
+    httpx
+    h2
+    deprecation
+  ];
+
+  build-system = [ poetry-core ];
+
+  pythonImportCheck = [ "storage3" ];
+
+  # tests fail due to mock server not starting
+
+  meta = {
+    homepage = "https://github.com/supabase/storage-py";
+    license = lib.licenses.mit;
+    description = "Supabase Storage client for Python.";
+    maintainers = with lib.maintainers; [ siegema ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f65ff53436b5..28caa93f7d5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16780,6 +16780,8 @@ self: super: with self; {
 
   stopit = callPackage ../development/python-modules/stopit { };
 
+  storage3 = callPackage ../development/python-modules/storage3 { };
+
   stp = toPythonModule (pkgs.stp.override { python3 = self.python; });
 
   stransi = callPackage ../development/python-modules/stransi { };
