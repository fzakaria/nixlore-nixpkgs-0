From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: 7.2.20 -> 7.2.22, convert all sha256 to hash in all fetchers
Date: Wed, 21 Oct 2026 03:54:43 +0000
Message-ID: <576670.patch.977909c45f5d@nixpkgs.nixlore.dev>
In-Reply-To: <576670@nixpkgs.nixlore.dev>
References: <576670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576670/commits/977909c45f5dc1914830fe0b189682546187e99c
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virtualbox/default.nix           |  6 +++---
 .../virtualization/virtualbox/extpack.nix           | 13 +++++++------
 .../virtualbox/guest-additions-iso/default.nix      |  2 +-
 .../virtualbox/guest-additions/default.nix          |  4 ++--
 .../virtualization/virtualbox/update.sh             |  8 ++++----
 5 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index b704be5025de..9197032a9430 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -73,9 +73,9 @@ let
   buildType = "release";
   # Use maintainers/scripts/update.nix to update the version and all related hashes or
   # change the hashes in extpack.nix and guest-additions/default.nix as well manually.
-  virtualboxVersion = "7.2.20";
+  virtualboxVersion = "7.2.22";
   virtualboxSubVersion = "";
-  virtualboxSha256 = "5c2138213b72f36c129b92c2c267f2a40e9c98513f4c86a584327f09f9be706d";
+  virtualboxSha256 = "sha256-RAorPutG5+mSlhtw7yT0PpWzyZ+iqzCqwguWPvnpGtc=";
 
   kvmPatchVboxVersion = "7.2.20";
   kvmPatchVersion = "20260930";
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://download.virtualbox.org/virtualbox/${finalAttrs.virtualboxVersion}/VirtualBox-${finalAttrs.virtualboxVersion}${finalAttrs.virtualboxSubVersion}.tar.bz2";
-    sha256 = finalAttrs.virtualboxSha256;
+    hash = finalAttrs.virtualboxSha256;
   };
 
   outputs = [ "out" ] ++ optional withModsrc "modsrc";
diff --git a/pkgs/applications/virtualization/virtualbox/extpack.nix b/pkgs/applications/virtualization/virtualbox/extpack.nix
index 44d2b08c7a78..89db7439c7df 100644
--- a/pkgs/applications/virtualization/virtualbox/extpack.nix
+++ b/pkgs/applications/virtualization/virtualbox/extpack.nix
@@ -5,17 +5,18 @@
 }:
 fetchurl rec {
   pname = "virtualbox-extpack";
-  version = "7.2.20";
+  version = "7.2.22";
   name = "Oracle_VirtualBox_Extension_Pack-${version}.vbox-extpack";
   url = "https://download.virtualbox.org/virtualbox/${version}/${name}";
-  sha256 =
-    # Manually sha256sum the extensionPack file, must be hex!
-    # Thus do not use `nix-prefetch-url` but instead plain old `sha256sum`.
+  hash =
+    # Manually sha256sum the extensionPack file, must be converted to SRI!
+    # Thus do not use `nix-prefetch-url` but instead plain old `sha256sum`,
+    # and convert with `nix-hash --type sha256 --to-sri`
     # Checksums can also be found at https://download.virtualbox.org/virtualbox/${version}/SHA256SUMS
     let
-      value = "0a050da993f2e3cf2e4e9cda2fa8667e44a2b25479b27abd41af6812c1e43591";
+      value = "sha256-zV+zLKxZFX3DYckL5ozO8UBIMarEjsg3dWliCvvJ0gc=";
     in
-    assert (builtins.stringLength value) == 64;
+    assert (builtins.stringLength value) == 51;
     value;
 
   meta = {
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
index faa974be39db..6ded3423b970 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
@@ -5,7 +5,7 @@
 }:
 fetchurl {
   url = "http://download.virtualbox.org/virtualbox/${virtualboxVersion}/VBoxGuestAdditions_${virtualboxVersion}.iso";
-  sha256 = "4c6ba898e37b307cf9088be8ff480d9aec13bb0e395aaf31c78d564bb35916e7";
+  hash = "sha256-/EE1TYuXQFH6M8paT5yZmljG4N/FlbAqkkpUQ5IjSz0=";
   meta = {
     description = "Guest additions ISO for VirtualBox";
     longDescription = ''
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 9492d987a2b3..4058632c301d 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -18,9 +18,9 @@
   libx11,
 }:
 let
-  virtualboxVersion = "7.2.20";
+  virtualboxVersion = "7.2.22";
   virtualboxSubVersion = "";
-  virtualboxSha256 = "5c2138213b72f36c129b92c2c267f2a40e9c98513f4c86a584327f09f9be706d";
+  virtualboxSha256 = "sha256-RAorPutG5+mSlhtw7yT0PpWzyZ+iqzCqwguWPvnpGtc=";
 
   platform =
     if stdenv.hostPlatform.isAarch64 then
diff --git a/pkgs/applications/virtualization/virtualbox/update.sh b/pkgs/applications/virtualization/virtualbox/update.sh
index 34d70069c68b..96bf835f59cc 100755
--- a/pkgs/applications/virtualization/virtualbox/update.sh
+++ b/pkgs/applications/virtualization/virtualbox/update.sh
@@ -10,7 +10,7 @@ oldVersion="$(nix-instantiate --eval -E "with import $nixpkgs {}; $attr.version
 latestVersion="$(curl -sS https://download.virtualbox.org/virtualbox/LATEST.TXT)"
 
 function fileShaSum() {
-  echo "$1" | grep -w "$2" | cut -f1 -d' '
+  nix-hash --type sha256 --to-sri $(echo "$1" | grep -w "$2" | cut -f1 -d' ')
 }
 function oldHash() {
   nix-instantiate --eval --strict -A "$1.drvAttrs.outputHash" | tr -d '"'
@@ -36,16 +36,16 @@ if [ ! "$oldVersion" = "$latestVersion" ]; then
 
   sed -e "s/virtualboxVersion = \".*\";/virtualboxVersion = \"$latestVersion\";/g" \
       -e "s/virtualboxSubVersion = \".*\";/virtualboxSubVersion = \"\";/g" \
-      -e "s/virtualboxSha256 = \".*\";/virtualboxSha256 = \"$virtualBoxShaSum\";/g" \
+      -e "s|virtualboxSha256 = \".*\";|virtualboxSha256 = \"$virtualBoxShaSum\";|g" \
       -i "$virtualboxNixFile"
   sed -e 's|value = "'$extpackOldShaSum'"|value = "'$extpackShaSum'"|' \
       -e "s/version = \".*\";/version = \"$latestVersion\";/g" \
       -i $extpackNixFile
-  sed -e "s/sha256 = \".*\";/sha256 = \"$guestAdditionsIsoShaSum\";/g" \
+  sed -e "s|hash = \".*\";|hash = \"$guestAdditionsIsoShaSum\";|g" \
       -i "$guestAdditionsIsoNixFile"
   sed -e "s/virtualboxVersion = \".*\";/virtualboxVersion = \"$latestVersion\";/g" \
       -e "s/virtualboxSubVersion = \".*\";/virtualboxSubVersion = \"\";/g" \
-      -e "s/virtualboxSha256 = \".*\";/virtualboxSha256 = \"$virtualBoxShaSum\";/g" \
+      -e "s|virtualboxSha256 = \".*\";|virtualboxSha256 = \"$virtualBoxShaSum\";|g" \
       -i "$virtualboxGuestAdditionsNixFile"
 
   git add "$virtualboxNixFile" "$extpackNixFile" "$guestAdditionsIsoNixFile" "$virtualboxGuestAdditionsNixFile"
