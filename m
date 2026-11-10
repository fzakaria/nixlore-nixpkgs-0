From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluemix-cli: remove
Date: Tue, 10 Nov 2026 07:53:32 +0000
Message-ID: <585978.patch.bbb62b6d35a4@nixpkgs.nixlore.dev>
In-Reply-To: <585978@nixpkgs.nixlore.dev>
References: <585978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585978/commits/bbb62b6d35a4fa30daca07894f2620dd94feac19
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluemix-cli/package.nix | 49 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/bl/bluemix-cli/package.nix

diff --git a/pkgs/by-name/bl/bluemix-cli/package.nix b/pkgs/by-name/bl/bluemix-cli/package.nix
deleted file mode 100644
index 2a463a7b112c..000000000000
--- a/pkgs/by-name/bl/bluemix-cli/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bluemix-cli";
-  version = "0.8.0";
-
-  src =
-    if stdenv.hostPlatform.system == "i686-linux" then
-      fetchurl {
-        name = "linux32-${version}.tar.gz";
-        url = "https://clis.ng.bluemix.net/download/bluemix-cli/${version}/linux32";
-        sha256 = "1ryngbjlw59x33rfd32bcz49r93a1q1g92jh7xmi9vydgqnzsifh";
-      }
-    else
-      fetchurl {
-        name = "linux64-${version}.tar.gz";
-        url = "https://clis.ng.bluemix.net/download/bluemix-cli/${version}/linux64";
-        sha256 = "056zbaca430ldcn0s86vy40m5abvwpfrmvqybbr6fjwfv9zngywx";
-      };
-
-  installPhase = ''
-    install -m755 -D -t $out/bin bin/ibmcloud bin/ibmcloud-analytics
-    install -m755 -D -t $out/bin/cfcli bin/cfcli/cf
-    ln -sv $out/bin/ibmcloud $out/bin/bx
-    ln -sv $out/bin/ibmcloud $out/bin/bluemix
-    install -D -t "$out/share/bash-completion/completions" bx/bash_autocomplete
-    install -D -t "$out/share/zsh/site-functions" bx/zsh_autocomplete
-  '';
-
-  meta = {
-    description = "Administration CLI for IBM BlueMix";
-    homepage = "https://console.bluemix.net/docs/cli/index.html";
-    downloadPage = "https://console.bluemix.net/docs/cli/reference/bluemix_cli/download_cli.html#download_install";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = [
-      lib.maintainers.tazjin
-      lib.maintainers.jensbin
-    ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index be2c4a82576b..87b41f95617b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -448,6 +448,7 @@ mapAliases {
   bloodhound = throw "'bloodhound's upstream is archived, and the package is running on Electron 11"; # Added 2025-09-08
   bloomeetunes = throw "bloomeetunes is unmaintained and has been removed"; # Added 2025-08-26
   blueberry = throw "'blueberry' has been removed as it is unmaintained upstream. Consider using blueman instead"; # Added 2026-03-09
+  bluemix-cli = throw "'bluemix-cli' has been removed because its download site no longer exists; use 'ibmcloud-cli' instead, and 'cloudfoundry-cli' for 'cf'."; # Added 2026-11-10
   bmap-tools = throw "'bmap-tools' has been renamed to/replaced by 'bmaptool'"; # Converted to throw 2025-10-27
   bob = throw "'bob' has been removed as it is unmaintained upstream and has vulnerable dependencies."; # Added 2025-12-29
   bodyclose = throw "'bodyclose' has been removed because it was broken for an entire release cycle."; # Added 2026-05-31
