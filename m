From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] tiddlywiki: migrate from nodePackages
Date: Mon, 10 Nov 2025 17:16:31 +0000
Message-ID: <460403.patch.727d02790a7f@nixpkgs.nixlore.dev>
In-Reply-To: <460403@nixpkgs.nixlore.dev>
References: <460403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460403/commits/727d02790a7f072396337f85c24d078528a823b9
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiddlywiki/package.nix        | 43 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 18 --------
 4 files changed, 44 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/ti/tiddlywiki/package.nix

diff --git a/pkgs/by-name/ti/tiddlywiki/package.nix b/pkgs/by-name/ti/tiddlywiki/package.nix
new file mode 100644
index 000000000000..a39c8e90cdb0
--- /dev/null
+++ b/pkgs/by-name/ti/tiddlywiki/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nodejs,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tiddlywiki";
+  version = "5.3.8";
+
+  src = fetchFromGitHub {
+    owner = "tiddlywiki";
+    repo = "tiddlywiki5";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nBBjD9JB4tliRJ5N1aK3pc9PzCHG1fByj7vWtKnNEzI=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    nodejs
+  ];
+
+  installPhase = ''
+    mkdir -p $out/lib/node_modules/tiddlywiki/
+    mv * $out/lib/node_modules/tiddlywiki/
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/tiddlywiki \
+      --add-flags "$out/lib/node_modules/tiddlywiki/tiddlywiki.js"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Self-contained JavaScript wiki for the browser, Node.js, AWS Lambda etc";
+    homepage = "https://tiddlywiki.com";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "tiddlywiki";
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index b8823ef00438..b3cbe011b0fe 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -348,6 +348,7 @@ mapAliases {
   thelounge-theme-zenburn-monospace = throw "thelounge-theme-zenburn-monospace has been removed because thelounge was moved out of nodePackages"; # added 2025-03-12
   thelounge-theme-zenburn-sourcecodepro = throw "thelounge-theme-zenburn-sourcecodepro has been removed because thelounge was moved out of nodePackages"; # added 2025-03-12
   three = throw "three was removed because it was no longer needed"; # Added 2023-09-08
+  inherit (pkgs) tiddlywiki; # Added 2025-11-10
   triton = pkgs.triton; # Added 2023-05-06
   ts-node = throw "'ts-node' was removed because it is unmaintained, and since NodeJS 22.6.0+, experimental TypeScript support is built-in to NodeJS."; # Added 2025-11-07
   typescript = pkgs.typescript; # Added 2023-06-21
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 7be3875fcd84..cede9310846c 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -61,7 +61,6 @@
 , "semver"
 , "sloc"
 , "smartdc"
-, "tiddlywiki"
 , "tsun"
 , "ttf2eot"
 , "vega-cli"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index eac7150a1942..37b8975dec90 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -37012,24 +37012,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  tiddlywiki = nodeEnv.buildNodePackage {
-    name = "tiddlywiki";
-    packageName = "tiddlywiki";
-    version = "5.3.6";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/tiddlywiki/-/tiddlywiki-5.3.6.tgz";
-      sha512 = "RfWt+Bo/UsTdzP5N4nEInjaJjgAzylUMf21hE4FL5v65c3x054+A+3g3sgW1m68lTJbTbiiqSZ6q6BEIZMwhSQ==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "a non-linear personal web notebook";
-      homepage = "https://github.com/TiddlyWiki/TiddlyWiki5#readme";
-      license = "BSD";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   tsun = nodeEnv.buildNodePackage {
     name = "tsun";
     packageName = "tsun";
