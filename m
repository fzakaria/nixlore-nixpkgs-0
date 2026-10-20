From: "Fabrice Marguerie" <2544998+metafab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] otel-gui: 3.1.0
Date: Tue, 20 Oct 2026 23:38:21 +0000
Message-ID: <576596.patch.39f5bc30ee39@nixpkgs.nixlore.dev>
In-Reply-To: <576596@nixpkgs.nixlore.dev>
References: <576596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576596/commits/39f5bc30ee3916bc23939bb27eeb047bb67822a7
X-GitHub-Login: metafab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the source and dependency hashes for the 3.1.0 release. Enable strict dependencies and structured attributes as required by nixpkgs-vet, and keep the maintainer list sorted.

Assisted-by: GitHub Copilot (gpt-6-luna)

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 maintainers/maintainer-list.nix      | 10 +++++-----
 pkgs/by-name/ot/otel-gui/package.nix | 14 +++++---------
 2 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9aef59283f84..e2cfb3b5f88f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19025,17 +19025,17 @@
     github = "messemar";
     githubId = 22659757;
   };
+  metafab = {
+    name = "Fabrice Marguerie";
+    github = "metafab";
+    githubId = 2544998;
+  };
   metalmatze = {
     email = "mail@matthiasloibl.com";
     name = "Matthias Loibl";
     github = "metalmatze";
     githubId = 872251;
   };
-  metafab = {
-    name = "Fabrice Marguerie";
-    github = "metafab";
-    githubId = 2544998;
-  };
   mevatron = {
     email = "mevatron@gmail.com";
     name = "mevatron";
diff --git a/pkgs/by-name/ot/otel-gui/package.nix b/pkgs/by-name/ot/otel-gui/package.nix
index d7b4a3ff7fcb..cdc988b81141 100644
--- a/pkgs/by-name/ot/otel-gui/package.nix
+++ b/pkgs/by-name/ot/otel-gui/package.nix
@@ -13,13 +13,15 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "otel-gui";
-  version = "3.0.0";
+  version = "3.1.0";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "metafab";
     repo = "otel-gui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EClh/Vr5myf4SsyXl70bl11rwZXyRRQKUw2XC1ECXE4=";
+    hash = "sha256-nMe2qmy9SxmNZR6LHREOIQc5wjwS6TFKL/a3UBIzDO8=";
   };
 
   nativeBuildInputs = [
@@ -33,15 +35,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname src version;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-rwH9sgRhUJiiHPBFEElRTwB6PkFKMy0sez5baAm1BpE=";
+    hash = "sha256-/XmdWuECHUdhNifnum7P0E4r59tsH4eX+D15meb09AA=";
   };
 
-  postPatch = ''
-    substituteInPlace package.json \
-      --replace-fail '"packageManager": "pnpm@11.13.0"' \
-        '"packageManager": "pnpm@11.27.0"'
-  '';
-
   buildPhase = ''
     runHook preBuild
     pnpm run build
