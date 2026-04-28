From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.burner-redis: init at 0.1.6
Date: Tue, 28 Apr 2026 03:59:07 +0000
Message-ID: <514306.patch.4a5e26bc8315@nixpkgs.nixlore.dev>
In-Reply-To: <514306@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306/commits/4a5e26bc8315c579d3ff50bbbb030de708c52cb4
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/burner-redis/default.nix   | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/burner-redis/default.nix

diff --git a/pkgs/development/python-modules/burner-redis/default.nix b/pkgs/development/python-modules/burner-redis/default.nix
new file mode 100644
index 000000000000..c8ffe4e2c8dc
--- /dev/null
+++ b/pkgs/development/python-modules/burner-redis/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  rustPlatform,
+
+  pytest-asyncio,
+  redis,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "burner-redis";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "prefectlabs";
+    repo = "burner-redis";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-soXwXxo8vVGEEM5iDNFa86zlPA+e74b+AS9diUoOdME=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-0qdmcoRje7OkHnGhO8CaR/g38yL9K8Jc+1KjfW4xPTQ=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  pythonImportsCheck = [ "burner_redis" ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    pytest-asyncio
+    redis
+  ];
+
+  meta = {
+    description = "Embedded, in-process Redis-compatible database";
+    homepage = "https://github.com/prefectlabs/burner-redis";
+    downloadPage = "https://github.com/prefectlabs/burner-redis/releases";
+    changelog = "https://github.com/prefectlabs/burner-redis/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c0b456452dc..4f5a793f86e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2405,6 +2405,8 @@ self: super: with self; {
 
   bundlewrap-teamvault = callPackage ../development/python-modules/bundlewrap-teamvault { };
 
+  burner-redis = callPackage ../development/python-modules/burner-redis { };
+
   busylight-core = callPackage ../development/python-modules/busylight-core { };
 
   busylight-for-humans = callPackage ../development/python-modules/busylight-for-humans { };
