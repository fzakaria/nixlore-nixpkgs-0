From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lyngdorf: init at 1.4.8
Date: Tue, 11 Aug 2026 05:00:13 +0000
Message-ID: <551353.patch.eff20dce304b@nixpkgs.nixlore.dev>
In-Reply-To: <551353@nixpkgs.nixlore.dev>
References: <551353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551353/commits/eff20dce304baf686686ea4783e7df7df1f7fc32
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lyngdorf/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/lyngdorf/default.nix

diff --git a/pkgs/development/python-modules/lyngdorf/default.nix b/pkgs/development/python-modules/lyngdorf/default.nix
new file mode 100644
index 000000000000..b3e12f50de33
--- /dev/null
+++ b/pkgs/development/python-modules/lyngdorf/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lyngdorf";
+  version = "1.4.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fishloa";
+    repo = "lyngdorf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KasnlVp9Hx4B3NccLL1qaViLJRLKFY41yXu2bz1/8hA=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ attrs ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "lyngdorf" ];
+
+  meta = {
+    description = "Library to control a Lyngdorf A/V processor";
+    homepage = "https://github.com/fishloa/lyngdorf";
+    changelog = "https://github.com/fishloa/lyngdorf/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e825bfc337a1..e8eedcaec68a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10060,6 +10060,8 @@ self: super: with self; {
 
   lxst = callPackage ../development/python-modules/lxst { };
 
+  lyngdorf = callPackage ../development/python-modules/lyngdorf { };
+
   lyricwikia = callPackage ../development/python-modules/lyricwikia { };
 
   lz4 = callPackage ../development/python-modules/lz4 { };
