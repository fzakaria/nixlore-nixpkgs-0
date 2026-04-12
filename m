From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pykefcontrol: init at 0.9
Date: Sun, 12 Apr 2026 22:01:21 +0000
Message-ID: <509397.patch.a917cd8e282e@nixpkgs.nixlore.dev>
In-Reply-To: <509397@nixpkgs.nixlore.dev>
References: <509397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509397/commits/a917cd8e282ea943119ad0b70564c30bcae38237
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pykefcontrol/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pykefcontrol/default.nix

diff --git a/pkgs/development/python-modules/pykefcontrol/default.nix b/pkgs/development/python-modules/pykefcontrol/default.nix
new file mode 100644
index 000000000000..05b7b0e2cd4c
--- /dev/null
+++ b/pkgs/development/python-modules/pykefcontrol/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  aiohttp,
+  pythonOlder,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "pykefcontrol";
+  version = "0.9";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "N0ciple";
+    repo = "pykefcontrol";
+    tag = version;
+    hash = "sha256-V/uYzzUv/PslfZ/zSSAK4j6kI9lLQOXBN1AG0rjRrpg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.8"' 'version = "0.9"'
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    requests
+  ];
+
+  # Upstream does not ship tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "pykefcontrol" ];
+
+  meta = {
+    description = "Python library for controlling KEF LS50 Wireless II, LSX II, and LS60 speakers";
+    homepage = "https://github.com/N0ciple/pykefcontrol";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ imalison ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91208e3b4e53..79984d3127b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14066,6 +14066,8 @@ self: super: with self; {
     inherit (pkgs.llvmPackages) openmp;
   };
 
+  pykefcontrol = callPackage ../development/python-modules/pykefcontrol { };
+
   pykeepass = callPackage ../development/python-modules/pykeepass { };
 
   pykerberos = callPackage ../development/python-modules/pykerberos { krb5-c = pkgs.krb5; };
