From: "RustyNova" <rusty.nova.jsb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] multi-scrobbler: 0.20.0 -> 0.20.3
Date: Fri, 16 Oct 2026 08:11:08 +0000
Message-ID: <574753.patch.86283bf50a14@nixpkgs.nixlore.dev>
In-Reply-To: <574753@nixpkgs.nixlore.dev>
References: <574753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574753/commits/86283bf50a1405ef12c45387f158b01d481db842
X-GitHub-Login: RustyNova016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multi-scrobbler/package.nix | 39 +++------------------
 1 file changed, 4 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
index ad464e376b82..1efecc5f0094 100644
--- a/pkgs/by-name/mu/multi-scrobbler/package.nix
+++ b/pkgs/by-name/mu/multi-scrobbler/package.nix
@@ -11,52 +11,21 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "multi-scrobbler";
-  version = "0.20.0";
+  version = "0.20.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "FoxxMD";
     repo = "multi-scrobbler";
     tag = finalAttrs.version;
-    hash = "sha256-D5qU4cF647bB4kmjqnNSOoVoGaALtA/52cnjqDendfE=";
+    hash = "sha256-3WMMaMu5OfLa410gJTL2n6JHSuO6Fv4SBTez1sMrPsY=";
   };
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-EJfFbkxTqtvJX4GD0wbuALwxgY9UpE9oBV647dvNvN4=";
+  npmDepsHash = "sha256-giuREugFenmlvX7ZGP3Tyiy9bonuxZOe/KSUPfqCOjA=";
 
   nativeBuildInputs = [ makeWrapper ];
 
-  # The docsite's OG-image plugin needs sharp's native binary, whose install
-  # hook downloads platform-specific binaries.
-  postPatch = ''
-    config=docsite/docusaurus.config.ts
-    tmpConfig=$(mktemp)
-
-    awk '
-      /^    \[$/ { block = $0 ORS; inBlock = 1; next }
-      inBlock {
-        block = block $0 ORS
-        if ($0 ~ /^    \],$/) {
-          if (block !~ /@bony_chops\/docusaurus-og/) {
-            printf "%s", block
-          }
-          block = ""
-          inBlock = 0
-          next
-        }
-        next
-      }
-      { print }
-    ' "$config" > "$tmpConfig"
-
-    if ! grep -q "@bony_chops/docusaurus-og" "$config" || grep -q "@bony_chops/docusaurus-og" "$tmpConfig"; then
-      echo "Could not remove docsite OG-image plugin config" >&2
-      exit 1
-    fi
-
-    mv "$tmpConfig" "$config"
-  '';
-
   # A storybook devDependency refuses to install outside of pnpm, and native
   # modules aren't needed regardless.
   npmRebuildFlags = [ "--ignore-scripts" ];
@@ -111,7 +80,7 @@ buildNpmPackage (finalAttrs: {
       name = "multi-scrobbler-docsite-npm-deps";
       src = "${finalAttrs.src}/docsite";
       fetcherVersion = finalAttrs.npmDepsFetcherVersion;
-      hash = "sha256-vs6C/I5NHMYlI09UNozr2SVnzZqMGfs8Aup9JoBOYhc=";
+      hash = "sha256-pLEGax8CyzDzLpOPI8bnctEtX5KP5+wiuM5nN5G85oA=";
     };
   };
 
