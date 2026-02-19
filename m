From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] msalsdk-dbusclient: remove package
Date: Thu, 19 Feb 2026 22:53:45 +0000
Message-ID: <492288.patch.6cf41d7a9134@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/6cf41d7a9134d728a26a88ab225cc8bf304950a3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer needed by intune-portal, which was its only consumer.
---
 .../by-name/ms/msalsdk-dbusclient/package.nix | 43 -------------------
 pkgs/by-name/ms/msalsdk-dbusclient/update.sh  | 26 -----------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/ms/msalsdk-dbusclient/package.nix
 delete mode 100755 pkgs/by-name/ms/msalsdk-dbusclient/update.sh

diff --git a/pkgs/by-name/ms/msalsdk-dbusclient/package.nix b/pkgs/by-name/ms/msalsdk-dbusclient/package.nix
deleted file mode 100644
index 70fa05c2a30b..000000000000
--- a/pkgs/by-name/ms/msalsdk-dbusclient/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  dpkg,
-  sdbus-cpp,
-}:
-stdenv.mkDerivation rec {
-  pname = "msalsdk-dbusclient";
-  version = "1.0.1";
-
-  src = fetchurl {
-    url = "https://packages.microsoft.com/ubuntu/22.04/prod/pool/main/m/msalsdk-dbusclient/msalsdk-dbusclient_${version}_amd64.deb";
-    hash = "sha256-AVPrNxCjXGza2gGETP0YrlXeEgI6AjlrSVTtqKb2UBI=";
-  };
-
-  nativeBuildInputs = [ dpkg ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib
-    install -m 755 usr/lib/libmsal_dbus_client.so $out/lib/
-    patchelf --set-rpath ${
-      lib.makeLibraryPath [
-        stdenv.cc.cc
-        sdbus-cpp
-      ]
-    } $out/lib/libmsal_dbus_client.so
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.sh;
-  meta = {
-    description = "Microsoft Authentication Library cross platform Dbus client for talking to microsoft-identity-broker";
-    homepage = "https://github.com/AzureAD/microsoft-authentication-library-for-cpp";
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ rhysmdnz ];
-  };
-}
diff --git a/pkgs/by-name/ms/msalsdk-dbusclient/update.sh b/pkgs/by-name/ms/msalsdk-dbusclient/update.sh
deleted file mode 100755
index e804eeb935ee..000000000000
--- a/pkgs/by-name/ms/msalsdk-dbusclient/update.sh
+++ /dev/null
@@ -1,26 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl gzip dpkg common-updater-scripts
-
-index_file=$(curl -sL https://packages.microsoft.com/ubuntu/22.04/prod/dists/jammy/main/binary-amd64/Packages.gz | gzip -dc)
-
-latest_version="0"
-
-echo "$index_file" | while read -r line; do
-    if [[ "$line" =~ ^Package:[[:space:]]*(.*) ]]; then
-        Package="${BASH_REMATCH[1]}"
-    fi
-    if [[ "$line" =~ ^Version:[[:space:]]*(.*) ]]; then
-        Version="${BASH_REMATCH[1]}"
-    fi
-
-    if ! [[ "$line" ]] && [[ "${Package}" == "msalsdk-dbusclient" ]]; then
-        if ( dpkg --compare-versions ${Version} gt ${latest_version} ); then
-            latest_version="${Version}"
-
-            echo $latest_version
-        fi
-
-        Package=""
-        Version=""
-    fi
-done | tail -n 1 | (read version; update-source-version msalsdk-dbusclient $version)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 458acd37e0cf..2dcf7a2f6496 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1324,6 +1324,7 @@ mapAliases {
   mpw = throw "'mpw' has been removed, as upstream development has moved to Spectre, which is packaged as 'spectre-cli'"; # Added 2025-10-26
   mrpeach = throw "'mrpeach' has been removed as it is unmaintained"; # Added 2025-10-06
   mrxvt = throw "'mrxvt' has been removed due to lack of maintainence upstream"; # Added 2025-09-25
+  msalsdk-dbusclient = throw "'msalsdk-dbusclient' has been removed, as it is no longer needed by 'intune-portal'"; # Added 2026-02-11
   msgpack = throw "msgpack has been split into msgpack-c and msgpack-cxx"; # Added 2025-09-14
   msp430NewlibCross = throw "'msp430NewlibCross' has been renamed to/replaced by 'msp430Newlib'"; # Converted to throw 2025-10-27
   mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
