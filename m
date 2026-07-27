From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pythonMetadataCheckHook: add pythonMetadataCheckName escape-hatch
Date: Mon, 27 Jul 2026 12:48:41 +0000
Message-ID: <546295.patch.5dfa6ec53e86@nixpkgs.nixlore.dev>
In-Reply-To: <546295@nixpkgs.nixlore.dev>
References: <546295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546295/commits/5dfa6ec53e86b61d3f6730a8224aa4ae9fb4a58f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sometimes there are valid reasons to not have a match between pname and the resulting package.
---
 .../interpreters/python/hooks/python-metadata-check-hook.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
index f942e5bee76a..65869c8c3188 100644
--- a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
@@ -13,18 +13,18 @@ pythonMetadataCheckPhase() {
     pythonMetadataCheckOutput=$python
   fi
   # shellcheck disable=SC2154
-  derivationPname="$pname"
+  packageName="${pythonMetadataCheckName:-"$pname"}"
   # shellcheck disable=SC2154
   derivationVersion="$version"
   # `python -P` avoids picking up egg-info dirs in $PWD
   metadataVersion="$(PYTHONPATH="$pythonMetadataCheckOutput/@pythonSitePackages@:$PYTHONPATH" \
-    @pythonInterpreter@ -P -c 'from importlib.metadata import version; import sys; print(version(sys.argv[1]))' "$derivationPname")"
+    @pythonInterpreter@ -P -c 'from importlib.metadata import version; import sys; print(version(sys.argv[1]))' "$packageName")"
 
   # chethat both versions can be parsed
   @pythonWithPackaging@ -c "from packaging.version import Version; from sys import argv; Version(argv[1]); Version(argv[2])" "$derivationVersion" "$metadataVersion"
 
   if @pythonWithPackaging@ -c "from packaging.version import Version; from sys import argv, exit; exit(Version(argv[1]) == Version(argv[2]))" "$derivationVersion" "$metadataVersion"; then
-    echo "The '$derivationPname' derivation has version '$derivationVersion' but .dist-info/METADATA specifies version '$metadataVersion'."
+    echo "The '$packageName' package has version '$derivationVersion' in the derivation but .dist-info/METADATA specifies version '$metadataVersion'."
     echo "This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}."
     echo "Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version."
     exit 1
