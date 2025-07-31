From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.ecoji: init at 0.1.1
Date: Thu, 31 Jul 2025 12:36:38 +0000
Message-ID: <429835.patch.f886df5fc1be@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835/commits/f886df5fc1be8b25eb817e4104efea2a4759997d
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ecoji/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/ecoji/default.nix

diff --git a/pkgs/development/python-modules/ecoji/default.nix b/pkgs/development/python-modules/ecoji/default.nix
new file mode 100644
index 000000000000..d4154b12f46e
--- /dev/null
+++ b/pkgs/development/python-modules/ecoji/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  setuptools,
+
+  unittestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "ecoji";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mecforlove";
+    repo = "ecoji-py";
+    # no tags on github
+    rev = "bc021cf1c78263aa3d07e2db9016637caf26d2b7";
+    hash = "sha256-mfgw9LTE1T8XQ9G3CDthMLk+4m58lU3nff9H/Gh4VoQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  # remove when project is correctly tagged
+  # currently released on pypi as 0.1.1, diff shows the only difference is
+  # the version in setup.py
+  # https://github.com/mecforlove/ecoji-py/issues/7
+  postPatch = ''
+    substituteInPlace setup.py --replace-fail "0.1.0" "0.1.1"
+  '';
+
+  pythonImportsCheck = [ "ecoji" ];
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = {
+    description = "Encode and decode data as emojis, in Python";
+    homepage = "https://github.com/mecforlove/ecoji-py";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8eb2ed8fda8a..3abc7afcb250 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4615,6 +4615,8 @@ self: super: with self; {
 
   ecoaliface = callPackage ../development/python-modules/ecoaliface { };
 
+  ecoji = callPackage ../development/python-modules/ecoji { };
+
   ecos = callPackage ../development/python-modules/ecos { };
 
   ecpy = callPackage ../development/python-modules/ecpy { };
