From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] watchtower: init at 3.0.1
Date: Sat, 02 May 2026 16:41:38 +0000
Message-ID: <515907.patch.b7f5afc01c21@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/b7f5afc01c21d396f70ca14f337ca0f686eea32a
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/watchtower/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/watchtower/default.nix

diff --git a/pkgs/development/python-modules/watchtower/default.nix b/pkgs/development/python-modules/watchtower/default.nix
new file mode 100644
index 000000000000..d99ff7c39c02
--- /dev/null
+++ b/pkgs/development/python-modules/watchtower/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  boto3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "watchtower";
+  version = "3.4.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kislyuk";
+    repo = "watchtower";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LHWNXmWS51d4Jp7zBJgEKvrQZxGEKuRmJwtxGCts+eE=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    boto3
+  ];
+
+  doCheck = false; # Tests require AWS credentials and network
+
+  pythonImportsCheck = [ "watchtower" ];
+
+  meta = {
+    description = "CloudWatch logging handler for Python";
+    longDescription = ''
+      Watchtower is a log handler for Amazon Web Services CloudWatch Logs.
+    '';
+    homepage = "https://github.com/kislyuk/watchtower";
+    changelog = "https://github.com/kislyuk/watchtower/blob/v${finalAttrs.version}/Changes.rst";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63d602733f0f..702ac02f6cd2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22561,6 +22561,7 @@ self: super: with self; {
 
   watergate-local-api = callPackage ../development/python-modules/watergate-local-api { };
 
+  watchtower = callPackage ../development/python-modules/watchtower { };
   watermark = callPackage ../development/python-modules/watermark { };
 
   wavedrom = callPackage ../development/python-modules/wavedrom { };
