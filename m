From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clevis: 22 -> 24
Date: Sat, 31 Oct 2026 18:57:15 +0000
Message-ID: <581497.patch.52b8df12881b@nixpkgs.nixlore.dev>
In-Reply-To: <581497@nixpkgs.nixlore.dev>
References: <581497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581497/commits/52b8df12881b287a4e5ae766faad92ab172f4760
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Qwen-3.8-flash
---
 pkgs/by-name/cl/clevis/0000-tang-timeout.patch |  8 ++++----
 pkgs/by-name/cl/clevis/package.nix             | 14 ++++++++++++--
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cl/clevis/0000-tang-timeout.patch b/pkgs/by-name/cl/clevis/0000-tang-timeout.patch
index 454541d5e77c..07fbda8bffa0 100644
--- a/pkgs/by-name/cl/clevis/0000-tang-timeout.patch
+++ b/pkgs/by-name/cl/clevis/0000-tang-timeout.patch
@@ -1,13 +1,13 @@
 diff --git a/src/pins/tang/clevis-decrypt-tang b/src/pins/tang/clevis-decrypt-tang
-index 72393b4..40b660f 100755
+index 67a30c8..cdc1127 100755
 --- a/src/pins/tang/clevis-decrypt-tang
 +++ b/src/pins/tang/clevis-decrypt-tang
-@@ -101,7 +101,7 @@ xfr="$(jose jwk exc -i '{"alg":"ECMR"}' -l- -r- <<< "$clt$eph")"
+@@ -120,7 +120,7 @@ xfr="$(jose jwk exc -i '{"alg":"ECMR"}' -l- -r- <<< "$clt$eph")"
  
  rec_url="$url/rec/$kid"
  ct="Content-Type: application/jwk+json"
--if ! rep="$(curl -sfg -X POST -H "$ct" --data-binary @- "$rec_url" <<< "$xfr")"; then
-+if ! rep="$(curl --connect-timeout 10 -sfg -X POST -H "$ct" --data-binary @- "$rec_url" <<< "$xfr")"; then
+-if ! rep="$(curl -sfg "${curl_opts[@]}" -X POST -H "$ct" --data-binary @- "$rec_url" <<< "$xfr")"; then
++if ! rep="$(curl --connect-timeout 10 -sfg "${curl_opts[@]}" -X POST -H "$ct" --data-binary @- "$rec_url" <<< "$xfr")"; then
      echo "Error communicating with server $url" >&2
      exit 1
  fi
diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index 706550f2d4bf..2feb220e5eeb 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clevis";
-  version = "22";
+  version = "24";
 
   src = fetchFromGitHub {
     owner = "latchset";
     repo = "clevis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1glqXKOP0GdzbQLMzUEgacRCafneFH9+MTHRYNgjG3Q=";
+    hash = "sha256-/Feigc1iOdID5hq+AbaNwYW5eL/g6hh6oR6KKmRK2eM=";
   };
 
   patches = [
@@ -39,6 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
     ./0000-tang-timeout.patch
   ];
 
+  # The tpm1 and pkcs11 pins became 'auto' feature options in v24, but the
+  # meson setup hook forces -Dauto_features=enabled, which turns their
+  # required programs (tpm_sealdata from the TPM 1.2 stack, pcscd and
+  # pkcs11-tool) into hard errors. Disable them explicitly to keep the same
+  # pins v22 built (it had no such options and skipped the pins silently).
+  mesonFlags = [
+    "-Dtpm1=disabled"
+    "-Dpkcs11=disabled"
+  ];
+
   nativeBuildInputs = [
     asciidoc
     makeWrapper
