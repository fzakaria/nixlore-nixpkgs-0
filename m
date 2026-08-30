From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-storages: init at 0.5.0
Date: Sun, 30 Aug 2026 14:07:07 +0000
Message-ID: <558049.patch.db2cd4463ed5@nixpkgs.nixlore.dev>
In-Reply-To: <558049@nixpkgs.nixlore.dev>
References: <558049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558049/commits/db2cd4463ed53d4939312edff55f2fa81109f018
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Sonnet 5)
---
 .../fastapi-storages/default.nix              | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi-storages/default.nix

diff --git a/pkgs/development/python-modules/fastapi-storages/default.nix b/pkgs/development/python-modules/fastapi-storages/default.nix
new file mode 100644
index 000000000000..c046d0c9fdf7
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-storages/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  uv-build,
+  boto3,
+  sqlalchemy,
+  peewee,
+  pillow,
+  pytestCheckHook,
+  moto,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "fastapi-storages";
+  version = "0.5.0";
+  pyproject = true;
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "smithyhq";
+    repo = "fastapi-storages";
+    tag = finalAttrs.version;
+    hash = "sha256-HOirLcBnhB3Q1Fry2erjSxJ4uNlvxyZkB8tiEN4ZnlY=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.9.17,<0.10.0' 'uv_build'
+  '';
+
+  build-system = [ uv-build ];
+
+  optional-dependencies = {
+    s3 = [ boto3 ];
+    sqlalchemy = [ sqlalchemy ];
+    peewee = [ peewee ];
+    image = [ pillow ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    moto
+  ]
+  ++ lib.flatten (lib.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pythonImportsCheck = [ "fastapi_storages" ];
+  meta = {
+    description = "File storage backends for FastAPI applications";
+    homepage = "https://github.com/smithyhq/fastapi-storages";
+    changelog = "https://github.com/smithyhq/fastapi-storages/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mhdask ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28cdeb8e54ac..39ba5c5651fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5894,6 +5894,8 @@ self: super: with self; {
 
   fastapi-sso = callPackage ../development/python-modules/fastapi-sso { };
 
+  fastapi-storages = callPackage ../development/python-modules/fastapi-storages { };
+
   fastapi-versionizer = callPackage ../development/python-modules/fastapi-versionizer { };
 
   fastavro = callPackage ../development/python-modules/fastavro { };
