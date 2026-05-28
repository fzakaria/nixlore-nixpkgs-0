From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ortools: extract into separate buildPythonPackage
Date: Thu, 28 May 2026 10:14:51 +0000
Message-ID: <525159.patch.cf4cb9a166be@nixpkgs.nixlore.dev>
In-Reply-To: <525159@nixpkgs.nixlore.dev>
References: <525159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525159/commits/cf4cb9a166be69b31e45e618e6438ac2c879f389
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25390f553653695cecc20d6f1cb0297f14e5a023)
---
 .../python-modules/ortools/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/ortools/default.nix

diff --git a/pkgs/development/python-modules/ortools/default.nix b/pkgs/development/python-modules/ortools/default.nix
new file mode 100644
index 000000000000..7a5a3d7169bf
--- /dev/null
+++ b/pkgs/development/python-modules/ortools/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  lndir,
+  or-tools,
+  immutabledict,
+  numpy,
+  pandas,
+  protobuf,
+}:
+
+buildPythonPackage {
+  pname = "ortools";
+  inherit (or-tools) version;
+  format = "other";
+
+  src = or-tools.python;
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ lndir ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    lndir -silent $src $out
+    runHook postInstall
+  '';
+
+  propagatedBuildInputs = [
+    immutabledict
+    numpy
+    pandas
+    protobuf
+  ];
+
+  pythonImportsCheck = [
+    "ortools"
+    "ortools.sat.python.cp_model"
+  ];
+
+  meta = or-tools.meta // {
+    description = "Python bindings for Google's or-tools";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca7899aabadb..294f4cab214c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12030,7 +12030,9 @@ self: super: with self; {
 
   ormsgpack = callPackage ../development/python-modules/ormsgpack { };
 
-  ortools = (toPythonModule (pkgs.or-tools.override { python3 = self.python; })).python;
+  ortools = callPackage ../development/python-modules/ortools {
+    or-tools = pkgs.or-tools.override { python3 = self.python; };
+  };
 
   oru = callPackage ../development/python-modules/oru { };
 
