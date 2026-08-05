From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wheelMetadataVersionPatchHook: use packaging.Version check
Date: Wed, 05 Aug 2026 00:14:34 +0000
Message-ID: <549344.patch.d7fe69502cb6@nixpkgs.nixlore.dev>
In-Reply-To: <549344@nixpkgs.nixlore.dev>
References: <549344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549344/commits/d7fe69502cb6a8a633f2d48345a42309aba88401
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix      |  6 +++++-
 .../hooks/wheel-metadata-version-patch-hook.sh | 18 ++++++++++++++----
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 3dbd56db7e4e..6f2e21d0078f 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -510,7 +510,11 @@ in
     makePythonHook {
       name = "wheel-metadata-version-patch-hook.sh";
       substitutions = {
-        inherit pythonInterpreter pythonSitePackages wheel;
+        inherit pythonSitePackages wheel;
+        pythonInterpreter =
+          (pythonOnBuildForHost.withPackages (ps: [
+            ps.packaging
+          ])).interpreter;
       };
       meta = {
         maintainers = [ lib.maintainers.dotlambda ];
diff --git a/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh
index b5bc5e3b5314..17d32b20ca9e 100644
--- a/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh
@@ -12,16 +12,26 @@ _patchMetadataVersion() {
         return 1
     fi
 
-    if grep -q "^Version: $version" "$metadata_file"; then
-        echo "Error: The version already matches the derivation's version. Remove this hook"
+    if ! grep -q "^Version:" "$metadata_file"; then
+        echo "Error: No patchable version specification found"
         return 1
     fi
 
-    if grep -q "^Version:" "$metadata_file"; then
+    local -r current_version=$(grep -P "^Version:" "$metadata_file" | cut -d ' ' -f 2-)
+
+    if PYTHONPATH="@wheel@/@pythonSitePackages@:$PYTHONPATH" @pythonInterpreter@ -c "
+      from packaging.version import Version
+      import sys
+
+      sys.exit(Version(sys.argv[1]) == Version(sys.argv[2]))
+    " "$current_version" "$version"; then
         sed -i -E "s/^(Version:).*/\1 $version/" "$metadata_file"
     else
-        echo "Error: No patchable version specification found"
+        echo "Error: The version already matches the derivation's version. Remove wheelMetadataVersionPatchHook"
+        return 1
     fi
+
+    sed -i -E "s/^(Version:).*/\1 $version/" "$metadata_file"
 }
 
 wheelMatadataVersionPatchPhase() {
