From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] python3Packages.ipsw-parser: init at 1.4.4
Date: Mon, 13 Oct 2025 03:47:49 +0000
Message-ID: <451546.patch.375630910204@nixpkgs.nixlore.dev>
In-Reply-To: <451546@nixpkgs.nixlore.dev>
References: <451546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451546/commits/375630910204d447fada66e314b0f839212d02c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipsw-parser/default.nix    | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipsw-parser/default.nix

diff --git a/pkgs/development/python-modules/ipsw-parser/default.nix b/pkgs/development/python-modules/ipsw-parser/default.nix
new file mode 100644
index 000000000000..b88e2e6a04bd
--- /dev/null
+++ b/pkgs/development/python-modules/ipsw-parser/default.nix
@@ -0,0 +1,63 @@
+{
+  buildPythonPackage,
+  cached-property,
+  click,
+  coloredlogs,
+  construct,
+  fetchFromGitHub,
+  lib,
+  plumbum,
+  pyimg4,
+  remotezip2,
+  requests,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "ipsw-parser";
+  version = "1.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "doronz88";
+    repo = "ipsw_parser";
+    tag = "v${version}";
+    hash = "sha256-B9T7c2xzUrzh5BxS7b3rpmPcUDT8Qmb4/5XTMfrOcR8=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    cached-property
+    click
+    coloredlogs
+    construct
+    plumbum
+    pyimg4
+    remotezip2
+    requests
+  ];
+
+  pythonImportsCheck = [ "ipsw_parser" ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    "$out"/bin/${meta.mainProgram} --help
+
+    runHook postCheck
+  '';
+
+  meta = {
+    changelog = "https://github.com/doronz88/ipsw_parser/releases/tag/${src.tag}";
+    description = "Python3 utility for parsing and extracting data from IPSW";
+    homepage = "https://github.com/doronz88/ipsw_parser";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "ipsw-parser";
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 72092d983cd9..08f06f24775d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7239,6 +7239,8 @@ self: super: with self; {
 
   iplotx = callPackage ../development/python-modules/iplotx { };
 
+  ipsw-parser = callPackage ../development/python-modules/ipsw-parser { };
+
   iptools = callPackage ../development/python-modules/iptools { };
 
   ipv8-rust-tunnels = callPackage ../development/python-modules/ipv8-rust-tunnels { };
