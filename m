From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildHomeAssistantComponent: support finalAttrs
Date: Fri, 15 May 2026 12:13:17 +0000
Message-ID: <520418.patch.640b5e219c9d@nixpkgs.nixlore.dev>
In-Reply-To: <520418@nixpkgs.nixlore.dev>
References: <520418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520418/commits/640b5e219c9d3d2f404540306b981f24ff6f432a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-custom-component/default.nix        | 103 +++++++++---------
 .../custom-components/README.md               |   4 +-
 2 files changed, 56 insertions(+), 51 deletions(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix
index 9e58ee95ee31..92b5c2e7d75b 100644
--- a/pkgs/servers/home-assistant/build-custom-component/default.nix
+++ b/pkgs/servers/home-assistant/build-custom-component/default.nix
@@ -1,15 +1,9 @@
 {
+  lib,
   home-assistant,
   makeSetupHook,
-}:
-
-{
-  owner,
-  domain,
-  version,
-  format ? "other",
   ...
-}@args:
+}:
 
 let
   manifestRequirementsCheckHook = import ./manifest-requirements-check-hook.nix {
@@ -17,52 +11,63 @@ let
     inherit (home-assistant) python;
   };
 in
-home-assistant.python.pkgs.buildPythonPackage (
-  {
-    pname = "${owner}/${domain}";
-    inherit version format;
 
-    installPhase = ''
-      runHook preInstall
+lib.extendMkDerivation {
+  constructDrv = home-assistant.python.pkgs.buildPythonPackage;
+  excludeDrvArgNames = [
+    "meta"
+    "nativeBuildInputs"
+    "passthru"
+  ];
+  extendDrvArgs =
+    finalAttrs:
+    {
+      owner,
+      domain,
+      version,
+      format ? "other",
+      ...
+    }@args:
+    {
+      pname = "${owner}/${domain}";
+      inherit version format;
 
-      mkdir $out
-      if [[ -f ./manifest.json ]]; then
-        mkdir $out/custom_components
-        cp -R "$(realpath .)" "$out/custom_components/${domain}"
-      else
-        cp -r ./custom_components/ $out/
-      fi
+      installPhase = ''
+        runHook preInstall
 
-      # optionally copy sentences, if they exist
-      if [[ -d ./custom_sentences ]]; then
-        cp -r ./custom_sentences/ $out/
-      fi
+        mkdir $out
+        if [[ -f ./manifest.json ]]; then
+          mkdir $out/custom_components
+          cp -R "$(realpath .)" "$out/custom_components/${domain}"
+        else
+          cp -r ./custom_components/ $out/
+        fi
 
-      runHook postInstall
-    '';
+        # optionally copy sentences, if they exist
+        if [[ -d ./custom_sentences ]]; then
+          cp -r ./custom_sentences/ $out/
+        fi
 
-    nativeBuildInputs =
-      with home-assistant.python.pkgs;
-      [
-        manifestRequirementsCheckHook
-        packaging
-      ]
-      ++ (args.nativeBuildInputs or [ ]);
+        runHook postInstall
+      '';
 
-    passthru = {
-      isHomeAssistantComponent = true;
-    }
-    // args.passthru or { };
+      nativeBuildInputs =
+        with home-assistant.python.pkgs;
+        [
+          manifestRequirementsCheckHook
+          packaging
+        ]
+        ++ (args.nativeBuildInputs or [ ]);
 
-    meta = {
-      inherit (home-assistant.meta) platforms;
-    }
-    // args.meta or { };
+      passthru = {
+        isHomeAssistantComponent = true;
+      }
+      // args.passthru or { };
 
-  }
-  // removeAttrs args [
-    "meta"
-    "nativeBuildInputs"
-    "passthru"
-  ]
-)
+      meta = {
+        inherit (home-assistant.meta) platforms;
+      }
+      // args.meta or { };
+
+    };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
index b80baf258c92..7000d17c477c 100644
--- a/pkgs/servers/home-assistant/custom-components/README.md
+++ b/pkgs/servers/home-assistant/custom-components/README.md
@@ -25,7 +25,7 @@ versions into the Python environment.
   fetchFromGitHub,
 }:
 
-buildHomeAssistantComponent {
+buildHomeAssistantComponent (finalAttrs: {
   # owner, domain, version
 
   src = fetchFromGitHub {
@@ -39,7 +39,7 @@ buildHomeAssistantComponent {
   meta = {
     # changelog, description, homepage, license, maintainers
   };
-}
+})
 ```
 
 ## Package attribute
