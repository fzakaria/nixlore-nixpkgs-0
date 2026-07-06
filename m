From: "Fernando Ayats" <fayats@bsc.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailspring: manually install icons and .desktop
Date: Mon, 06 Jul 2026 12:51:14 +0000
Message-ID: <538956.patch.4529773dafa5@nixpkgs.nixlore.dev>
In-Reply-To: <538956@nixpkgs.nixlore.dev>
References: <538956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538956/commits/4529773dafa5f477c8ba7dc6ffe356d695180dbe
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files are usually installed by upstream's build.js:
https://github.com/Foundry376/Mailspring/blob/4e42bfe185528ce0685573f3459233a47f57d588/app/build/build.js
---
 pkgs/by-name/ma/mailspring/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index fecb9bd4c470..c31b9f305bc3 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -118,6 +118,23 @@ buildNpmPackage (finalAttrs: {
       --replace-fail "await this.getElectronZipPath(downloadOpts)" "'$(pwd)/electron.zip'"
 
     pushd app
+
+    substituteInPlace \
+      build/resources/linux/Mailspring.desktop.in \
+      --replace-fail "<%= description %>" "The best email app for people and teams at work" \
+      --replace-fail "<%= productName %>" Mailspring
+
+    substituteInPlace \
+      build/resources/linux/mailspring.appdata.xml.in \
+      --replace-fail "<%= name %>" mailspring \
+      --replace-fail "<%= description %>" "The best email app for people and teams at work" \
+      --replace-fail "<%= productName %>" Mailspring
+
+    grep '<%' app/build/resources/linux/*.in && {
+      echo "Missing templates to be substituted for Mailspring!"
+      exit 1
+    }
+
     npm rebuild
     popd
   '';
@@ -136,6 +153,13 @@ buildNpmPackage (finalAttrs: {
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
       --add-flags ${lib.escapeShellArg commandLineArgs}
 
+    install -Dm444 app/build/resources/linux/Mailspring.desktop.in $out/share/applications/Mailspring.desktop
+    install -Dm444 app/build/resources/linux/mailspring.appdata.xml.in $out/share/metainfo/mailspring.appdata.xml
+    install -Dm444 app/build/resources/linux/icons/512.png $out/share/pixmaps/mailspring.png
+    for size in 16 32 64 128 256; do
+      install -Dm444 app/build/resources/linux/icons/$size.png $out/share/icons/hicolor/''${size}x''${size}/apps/mailspring.png
+    done
+
     runHook postInstall
   '';
 
