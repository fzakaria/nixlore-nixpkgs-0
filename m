From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] onlykey-agent: 1.1.15 -> 1.1.17
Date: Wed, 02 Dec 2026 04:13:54 +0000
Message-ID: <596415.patch.1562ddb966fc@nixpkgs.nixlore.dev>
In-Reply-To: <596415@nixpkgs.nixlore.dev>
References: <596415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596415/commits/1562ddb966fcc9e37ec6f25f8cef35301eca391d
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/on/onlykey-agent/package.nix | 79 ++++++++++-------------
 1 file changed, 33 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/on/onlykey-agent/package.nix b/pkgs/by-name/on/onlykey-agent/package.nix
index 334c1ead8707..9f7328655440 100644
--- a/pkgs/by-name/on/onlykey-agent/package.nix
+++ b/pkgs/by-name/on/onlykey-agent/package.nix
@@ -1,69 +1,55 @@
 {
   lib,
   python3Packages,
+  fetchFromGitHub,
   fetchPypi,
   onlykey-cli,
 }:
 
 let
-  bech32 =
-    with python3Packages;
-    buildPythonPackage rec {
-      pname = "bech32";
-      version = "1.2.0";
-      format = "setuptools";
+  # onlykey requires a patched version of libagent
+  lib-agent = python3Packages.libagent.overridePythonAttrs (old: rec {
+    pname = "lib-agent";
+    version = "1.0.9";
 
-      src = fetchPypi {
-        inherit pname version;
-        sha256 = "sha256-fW24IUYDvXhx/PpsCCbvaLhbCr2Q+iHChanF4h0r2Jk=";
-      };
+    src = fetchFromGitHub {
+      owner = "trustcrypto";
+      repo = "lib-agent";
+      tag = "v${version}";
+      hash = "sha256-bvX2zgzgeY22BYxBN5wOUX1TULEW6z01fH4cuPjCcec=";
     };
 
-  # onlykey requires a patched version of libagent
-  lib-agent =
-    with python3Packages;
-    libagent.overridePythonAttrs (old: rec {
-      version = "1.0.6";
-      src = fetchPypi {
-        inherit version;
-        pname = "lib-agent";
-        sha256 = "sha256-IrJizIHDIPHo4tVduUat7u31zHo3Nt8gcMOyUUqkNu0=";
-      };
-      propagatedBuildInputs = old.propagatedBuildInputs or [ ] ++ [
-        bech32
-        cryptography
-        cython
-        docutils
-        pycryptodome
-        pynacl
-        wheel
-      ];
+    dependencies = old.dependencies ++ [ python3Packages.pycryptodome ];
 
-      # turn off testing because I can't get it to work
-      doCheck = false;
-      pythonImportsCheck = [ "libagent" ];
+    pythonImportsCheck = [
+      "libagent"
+      "libagent.device.onlykey"
+    ];
 
-      meta = old.meta // {
-        description = "Using OnlyKey as hardware SSH and GPG agent";
-        homepage = "https://github.com/trustcrypto/onlykey-agent/tree/ledger";
-        maintainers = with lib.maintainers; [ kalbasit ];
-      };
-    });
+    meta = old.meta // {
+      description = "Using OnlyKey as hardware SSH and GPG agent";
+      homepage = "https://github.com/trustcrypto/lib-agent";
+      changelog = "https://github.com/trustcrypto/lib-agent/releases/tag/v${version}";
+      maintainers = with lib.maintainers; [ kalbasit ];
+    };
+  });
 in
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "onlykey-agent";
-  version = "1.1.15";
-  format = "setuptools";
+  version = "1.1.17";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-SbGb7CjcD7cFPvASZtip56B4uxRiFKZBvbsf6sb8fds=";
+    pname = "onlykey_agent";
+    inherit (finalAttrs) version;
+    hash = "sha256-aqaIryWdfd56IR1Uz8vLeV2QUK3CgNXjGqPMApn3+HQ=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = [
     lib-agent
     onlykey-cli
-    setuptools
   ];
 
   # move the python library into the sitePackages.
@@ -82,5 +68,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/trustcrypto/onlykey-agent";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ kalbasit ];
+    mainProgram = "onlykey-agent";
   };
-}
+})
