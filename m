From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] nodePackages.makam: drop
Date: Fri, 14 Nov 2025 06:54:54 +0000
Message-ID: <461486.patch.43f458b0e21d@nixpkgs.nixlore.dev>
In-Reply-To: <461486@nixpkgs.nixlore.dev>
References: <461486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461486/commits/43f458b0e21db4fdfc399fd56d42a982eaaba7b5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix     |  1 +
 .../node-packages/node-packages.json           |  1 -
 .../node-packages/node-packages.nix            | 18 ------------------
 pkgs/development/node-packages/overrides.nix   |  8 --------
 4 files changed, 1 insertion(+), 27 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 7bf2c79acfab..9f9bbd2407d2 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -218,6 +218,7 @@ mapAliases {
   lodash = throw "lodash was removed because it provides no executable"; # added 2025-03-18
   lua-fmt = throw "'lua-fmt' has been removed because it has critical bugs that break formatting"; # Added 2025-11-07
   inherit (pkgs) lv_font_conv; # added 2024-06-28
+  makam = throw "'makam' has been removed because it is unmaintained upstream"; # Added 2025-11-14
   manta = pkgs.node-manta; # Added 2023-05-06
   inherit (pkgs) markdown-link-check; # added 2024-06-28
   markdownlint-cli = pkgs.markdownlint-cli; # added 2023-07-29
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 7ba8a3c0928a..9fd1d1c0c54f 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -27,7 +27,6 @@
 , "fkill-cli"
 , "forever"
 , "grunt-cli"
-, "makam"
 , "gulp-cli"
 , "he"
 , "hs-airdrop"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index be1782953e0b..bb43351ec771 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -31909,24 +31909,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  makam = nodeEnv.buildNodePackage {
-    name = "makam";
-    packageName = "makam";
-    version = "0.7.40";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/makam/-/makam-0.7.40.tgz";
-      sha512 = "EfuAPhLvKuN2ruOqyDpG8epeaDzAKg/6K5BgaDMaivJ9+DC84eI7PsluBYe01cuEJGaOoQCtO2mGKwMy7o2DNw==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "The Makam metalanguage -- a tool for rapid language prototyping";
-      homepage = "http://astampoulis.github.io/makam/";
-      license = "GPL-3.0";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   gulp-cli = nodeEnv.buildNodePackage {
     name = "gulp-cli";
     packageName = "gulp-cli";
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 2e68dbedfa34..a51ba863da5d 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -51,14 +51,6 @@ final: prev: {
     '';
   };
 
-  makam = prev.makam.override {
-    nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
-    postFixup = ''
-      wrapProgram "$out/bin/makam" --prefix PATH : ${lib.makeBinPath [ nodejs ]}
-      ${lib.optionalString stdenv.hostPlatform.isLinux "patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2 \"$out/lib/node_modules/makam/makam-bin-linux64\""}
-    '';
-  };
-
   node2nix = prev.node2nix.override {
     # Get latest commit for misc fixes
     src = fetchFromGitHub {
