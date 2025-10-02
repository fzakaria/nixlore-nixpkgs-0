From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonmail-desktop: restored darwin support
Date: Thu, 02 Oct 2025 17:21:27 +0000
Message-ID: <448039.patch.b790574dd424@nixpkgs.nixlore.dev>
In-Reply-To: <448039@nixpkgs.nixlore.dev>
References: <448039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448039/commits/b790574dd424c50a5167209f9af37bbb026642df
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pr/protonmail-desktop/package.nix | 53 ++++++++++++++-----
 pkgs/by-name/pr/protonmail-desktop/update.sh  | 16 ++++--
 2 files changed, 51 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index 4ff3d237ea38..fd5370cfec3b 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -6,32 +6,50 @@
   makeWrapper,
   dpkg,
   electron,
+  _7zz,
 }:
 let
   mainProgram = "proton-mail";
   version = "1.9.1";
-
+  linuxHash = "sha256-P2i/uX++F1JUgwSUyndYazjLSCK1mP+XSGICPUoo1VE=";
+  darwinHash = "sha256-U+I0ttToDiLLjEaKlvdb7HhE4dMrLryc251GXBVsQEM=";
 in
 stdenv.mkDerivation {
   pname = "protonmail-desktop";
   inherit version;
 
-  src = fetchurl {
-    url = "https://proton.me/download/mail/linux/${version}/ProtonMail-desktop-beta.deb";
-    hash = "sha256-P2i/uX++F1JUgwSUyndYazjLSCK1mP+XSGICPUoo1VE=";
-  };
+  src =
+    {
+      "x86_64-linux" = fetchurl {
+        url = "https://proton.me/download/mail/linux/${version}/ProtonMail-desktop-beta.deb";
+        hash = linuxHash;
+      };
+      "aarch64-darwin" = fetchurl {
+        url = "https://proton.me/download/mail/macos/${version}/ProtonMail-desktop.dmg";
+        hash = darwinHash;
+      };
+      "x86_64-darwin" = fetchurl {
+        url = "https://proton.me/download/mail/macos/${version}/ProtonMail-desktop.dmg";
+        hash = darwinHash;
+      };
+    }
+    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   dontConfigure = true;
   dontBuild = true;
 
-  nativeBuildInputs = [
-    dpkg
-    makeWrapper
-    asar
-  ];
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      dpkg
+      makeWrapper
+      asar
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      _7zz
+    ];
 
   # Rebuild the ASAR archive, hardcoding the resourcesPath
-  preInstall = ''
+  preInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     asar extract usr/lib/proton-mail/resources/app.asar tmp
     rm usr/lib/proton-mail/resources/app.asar
     substituteInPlace tmp/.webpack/main/index.js \
@@ -42,11 +60,17 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/share/proton-mail
     cp -r usr/share/ $out/
     cp -r usr/lib/proton-mail/resources/* $out/share/proton-mail/
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r "Proton Mail.app" $out/Applications/
+  ''
+  + ''
     runHook postInstall
   '';
 
@@ -72,7 +96,8 @@ stdenv.mkDerivation {
     ];
     platforms = [
       "x86_64-linux"
-    ];
+    ]
+    ++ lib.platforms.darwin;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
 
     inherit mainProgram;
diff --git a/pkgs/by-name/pr/protonmail-desktop/update.sh b/pkgs/by-name/pr/protonmail-desktop/update.sh
index bd197203b8bc..5803ae0dcc64 100755
--- a/pkgs/by-name/pr/protonmail-desktop/update.sh
+++ b/pkgs/by-name/pr/protonmail-desktop/update.sh
@@ -1,11 +1,19 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts jq
+#!nix-shell -i bash -p coreutils jq
 
 # shellcheck disable=SC1008
 
 set -eu -o pipefail
 
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
 latestVersion=$(curl https://proton.me/download/mail/linux/version.json | jq -r 'first(.Releases[])|.Version')
-downloadUrl="https://proton.me/download/mail/linux/${latestVersion}/ProtonMail-desktop-beta.deb"
-latestSha=$(nix store prefetch-file "$downloadUrl" --json | jq -r '.hash')
-update-source-version "protonmail-desktop" "$latestVersion" "$latestSha" --ignore-same-version --file=./pkgs/by-name/pr/protonmail-desktop/package.nix
+linuxDownloadUrl="https://proton.me/download/mail/linux/${latestVersion}/ProtonMail-desktop-beta.deb"
+darwinDownloadUrl="https://proton.me/download/mail/macos/${latestVersion}/ProtonMail-desktop.dmg"
+
+latestLinuxSha=$(nix store prefetch-file "$linuxDownloadUrl" --json | jq -r '.hash')
+latestDarwinSha=$(nix store prefetch-file "$darwinDownloadUrl" --json | jq -r '.hash')
+
+sed -i "s|version = \".*\";|version = \"${latestVersion}\";|" ./package.nix
+sed -i "s|linuxHash = \"sha256-[^\"]*\";|linuxHash = \"${latestLinuxSha}\";|" ./package.nix
+sed -i "s|darwinHash = \"sha256-[^\"]*\";|darwinHash = \"${latestDarwinSha}\";|" ./package.nix
