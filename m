From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioonkyo: init at 0.3.0
Date: Sat, 09 Aug 2025 17:09:51 +0000
Message-ID: <432310.patch.8e474f5cd7fe@nixpkgs.nixlore.dev>
In-Reply-To: <432310@nixpkgs.nixlore.dev>
References: <432310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432310/commits/8e474f5cd7fec67ee0df51320ef21425883ca74f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioonkyo/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioonkyo/default.nix

diff --git a/pkgs/development/python-modules/aioonkyo/default.nix b/pkgs/development/python-modules/aioonkyo/default.nix
new file mode 100644
index 000000000000..a19c17d9d008
--- /dev/null
+++ b/pkgs/development/python-modules/aioonkyo/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "aioonkyo";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "arturpragacz";
+    repo = "aioonkyo";
+    tag = version;
+    hash = "sha256-xGSvwfCwWfWHZTl4+Uf+vgI5JkjeO5affbURqpLsCuk=";
+  };
+
+  build-system = [ hatchling ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "aioonkyo" ];
+
+  meta = {
+    description = "Library for controlling Onkyo AV receivers";
+    homepage = "https://github.com/arturpragacz/aioonkyo";
+    changelog = "https://github.com/arturpragacz/aioonkyo/releases/tag/${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4870605e1404..8db987a86b67 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -396,6 +396,8 @@ self: super: with self; {
 
   aiooncue = callPackage ../development/python-modules/aiooncue { };
 
+  aioonkyo = callPackage ../development/python-modules/aioonkyo { };
+
   aioopenexchangerates = callPackage ../development/python-modules/aioopenexchangerates { };
 
   aioopenssl = callPackage ../development/python-modules/aioopenssl { };
