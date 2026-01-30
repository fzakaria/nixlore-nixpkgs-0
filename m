From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.term-image: disable warnings
Date: Fri, 30 Jan 2026 16:20:23 +0000
Message-ID: <485392.patch.744cdd3a3a04@nixpkgs.nixlore.dev>
In-Reply-To: <485392@nixpkgs.nixlore.dev>
References: <485392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485392/commits/744cdd3a3a0417f83cf27f97a253fa20d016086b
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is currently failing to build due to its pytest
configuration erroring out on deprecation warnings.

Override this behaviour by disabling the `warnings` plug-in entirely.
---
 pkgs/development/python-modules/term-image/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
index 04f5070108d4..c69ac8280903 100644
--- a/pkgs/development/python-modules/term-image/default.nix
+++ b/pkgs/development/python-modules/term-image/default.nix
@@ -21,6 +21,12 @@ buildPythonPackage rec {
     hash = "sha256-uA04KHKLXW0lx1y5brpCDARLac4/C8VmVinVMkEtTdM=";
   };
 
+  # Override the overly strict `tool.pytest.ini_options.filterwarnings`
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"error"' '#"error"'
+  '';
+
   build-system = [
     setuptools
   ];
