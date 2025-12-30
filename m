From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.patator: drop
Date: Tue, 30 Dec 2025 04:40:40 +0000
Message-ID: <475218.patch.57927fb59e3a@nixpkgs.nixlore.dev>
In-Reply-To: <475218@nixpkgs.nixlore.dev>
References: <475218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475218/commits/57927fb59e3a84336c16711da3717011edf22d49
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/patator/default.nix        | 67 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/development/python-modules/patator/default.nix

diff --git a/pkgs/development/python-modules/patator/default.nix b/pkgs/development/python-modules/patator/default.nix
deleted file mode 100644
index 12af22bc6733..000000000000
--- a/pkgs/development/python-modules/patator/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  ajpy,
-  buildPythonPackage,
-  cx-oracle,
-  dnspython,
-  fetchPypi,
-  impacket,
-  ipy,
-  mysqlclient,
-  paramiko,
-  psycopg2,
-  pyasn1,
-  pycrypto,
-  pycurl,
-  pyopenssl,
-  pysnmp,
-  pysqlcipher3,
-  pythonOlder,
-}:
-
-buildPythonPackage rec {
-  pname = "patator";
-  version = "1.1.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-BupB/s4HNk6DUxbrHB/onqeS7kL0WsGPZ2jqKUj7DJw=";
-  };
-
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace psycopg2-binary psycopg2
-  '';
-
-  propagatedBuildInputs = [
-    ajpy
-    cx-oracle
-    dnspython
-    impacket
-    ipy
-    mysqlclient
-    paramiko
-    psycopg2
-    pyasn1
-    pycrypto
-    pycurl
-    pyopenssl
-    pysnmp
-    pysqlcipher3
-  ];
-
-  # tests require docker-compose and vagrant
-  doCheck = false;
-
-  meta = {
-    description = "Multi-purpose brute-forcer";
-    homepage = "https://github.com/lanjelot/patator";
-    license = lib.licenses.gpl2Only;
-    # Still uses cx-oracle which is broken and was replaced by oracledb
-    # https://github.com/lanjelot/patator/issues/234
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3db7d70f6b3a..edd05855207a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -296,6 +296,7 @@ mapAliases {
   pam = throw "'pam' has been renamed to/replaced by 'python-pam'"; # Converted to throw 2025-10-29
   paramz = throw "'paramz' has been removed as it is incompatible with Numpy 2"; # added 2025-11-10
   PasteDeploy = throw "'PasteDeploy' has been renamed to/replaced by 'pastedeploy'"; # Converted to throw 2025-10-29
+  patator = throw "'patator' has been removed as it was dependant on removed packages and broken"; # Added 2025-12-30
   pathpy = throw "'pathpy' has been renamed to/replaced by 'path'"; # Converted to throw 2025-10-29
   pcbnew-transition = throw "'pcbnew-transition' has been renamed to/replaced by 'pcbnewtransition'"; # Converted to throw 2025-10-29
   pdfminer = throw "'pdfminer' has been renamed to/replaced by 'pdfminer-six'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a68cb79f7af..555bd9c72053 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11830,8 +11830,6 @@ self: super: with self; {
 
   pastescript = callPackage ../development/python-modules/pastescript { };
 
-  patator = callPackage ../development/python-modules/patator { };
-
   patch = callPackage ../development/python-modules/patch { };
 
   patch-ng = callPackage ../development/python-modules/patch-ng { };
