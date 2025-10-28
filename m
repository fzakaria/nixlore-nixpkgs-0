From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.dramatiq-eager-broker: init at 0.3.0
Date: Tue, 28 Oct 2025 12:43:20 +0000
Message-ID: <456442.patch.12aa26e5dc1e@nixpkgs.nixlore.dev>
In-Reply-To: <456442@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442/commits/12aa26e5dc1e6a9a033932af078b42ff143f468e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dramatiq-eager-broker/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/dramatiq-eager-broker/default.nix

diff --git a/pkgs/development/python-modules/dramatiq-eager-broker/default.nix b/pkgs/development/python-modules/dramatiq-eager-broker/default.nix
new file mode 100644
index 000000000000..ae93a5c9535c
--- /dev/null
+++ b/pkgs/development/python-modules/dramatiq-eager-broker/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  uv-build,
+  dramatiq,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "dramatiq-eager-broker";
+  version = "0.3.0";
+
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "yaal";
+    repo = "dramatiq-eager-broker";
+    tag = version;
+    hash = "sha256-tz4Gy31y5oaTHFAzb5L7bg0AhG1U/JKDySGloA7/A/8=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [ dramatiq ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "An eager broker for Dramatiq that executes tasks synchronously and immediately, without queuing";
+    homepage = "https://codeberg.org/yaal/dramatiq-eager-broker";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0526ae598416..62d4f950715c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4651,6 +4651,8 @@ self: super: with self; {
 
   dramatiq-abort = callPackage ../development/python-modules/dramatiq-abort { };
 
+  dramatiq-eager-broker = callPackage ../development/python-modules/dramatiq-eager-broker { };
+
   drawille = callPackage ../development/python-modules/drawille { };
 
   drawilleplot = callPackage ../development/python-modules/drawilleplot { };
