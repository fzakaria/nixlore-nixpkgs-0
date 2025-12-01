From: "Vinetos" <valentin@vinetos.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.futurist: init at 3.2.1
Date: Mon, 01 Dec 2025 14:59:19 +0000
Message-ID: <466847.patch.a4ecee6c62c4@nixpkgs.nixlore.dev>
In-Reply-To: <466847@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847/commits/a4ecee6c62c4b0ce6e4ef50c185645b3b77016f9
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/futurist/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/futurist/default.nix

diff --git a/pkgs/development/python-modules/futurist/default.nix b/pkgs/development/python-modules/futurist/default.nix
new file mode 100644
index 000000000000..065fb5a4a6c9
--- /dev/null
+++ b/pkgs/development/python-modules/futurist/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  debtcollector,
+  pbr,
+  eventlet,
+  coverage,
+  oslotest,
+  stestr,
+  testscenarios,
+  testtools,
+  prettytable,
+}:
+
+buildPythonPackage rec {
+  pname = "futurist";
+  version = "3.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "futurist";
+    tag = "${version}";
+    hash = "sha256-IrISdaVykQsRnfPk9bu1FpYtbyvMxzWm39FLpQmrFAM=";
+  };
+
+  env.PBR_VERSION = version;
+
+  build-system = [
+    pbr
+  ];
+
+  dependencies = [ debtcollector ];
+
+  pythonImportsCheck = [ "futurist" ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    stestr run
+
+    runHook postCheck
+  '';
+
+  nativeCheckInputs = [
+    eventlet
+    coverage
+    oslotest
+    stestr
+    testscenarios
+    testtools
+    prettytable
+  ];
+
+  meta = {
+    homepage = "https://opendev.org/openstack/futurist";
+    description = "Collection of async functionality and additions from the future";
+    license = lib.licenses.asl20;
+    maintainers = lib.teams.openstack.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6051daa09f6a..7ee7cfdce87b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5791,6 +5791,8 @@ self: super: with self; {
 
   future-typing = callPackage ../development/python-modules/future-typing { };
 
+  futurist = callPackage ../development/python-modules/futurist { };
+
   fuzzyfinder = callPackage ../development/python-modules/fuzzyfinder { };
 
   fuzzytm = callPackage ../development/python-modules/fuzzytm { };
