From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] dovecot_pigeonhole_2_4: fix max_lookup_size for linux and darwin
Date: Wed, 18 Mar 2026 01:39:31 +0000
Message-ID: <500892.patch.94a9e769731a@nixpkgs.nixlore.dev>
In-Reply-To: <500892@nixpkgs.nixlore.dev>
References: <500892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500892/commits/94a9e769731a4c7a379a49c7332282e6d2940655
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot_pigeonhole/2.4.nix     |  1 +
 pkgs/by-name/do/dovecot_pigeonhole/generic.nix | 10 +++++-----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix b/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
index 76e88ca921f7..5c33ad27e677 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
@@ -8,6 +8,7 @@ import ./generic.nix {
     "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-pigeonhole-${version}.tar.gz";
   hash = "sha256-nXiBii9LGe6VkGKkUBpvlntuvkQbqhAOqeSwwJb/ghE=";
   patches = fetchpatch: [
+    ./max_lookup_size.patch
     # https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3066016707
     (fetchpatch {
       url = "https://github.com/dovecot/pigeonhole/commit/517d74aa1d98b853b72608ce722bc58009c0f4a9.patch";
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
index 4a50465af72e..5ae28acac1ce 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -20,7 +20,7 @@
 }:
 let
   dovecotMajorMinor = lib.versions.majorMinor dovecot.version;
-  isCurrentOnDarwin = lib.strings.versionAtLeast version "2.4" && stdenv.hostPlatform.isDarwin;
+  isCurrent = lib.strings.versionAtLeast version "2.4";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dovecot-pigeonhole";
@@ -34,19 +34,19 @@ stdenv.mkDerivation (finalAttrs: {
     inherit hash;
   };
 
-  patches = patches fetchpatch ++ lib.optional isCurrentOnDarwin ./max_lookup_size.patch;
+  patches = patches fetchpatch;
 
-  postPatch = lib.optionalString isCurrentOnDarwin ''
+  postPatch = lib.optionalString isCurrent ''
     patchShebangs src/plugins/settings/settings-get.pl
   '';
 
-  nativeBuildInputs = lib.optional isCurrentOnDarwin perl;
+  nativeBuildInputs = lib.optional isCurrent perl;
 
   buildInputs = [
     dovecot
     openssl
   ]
-  ++ lib.optional isCurrentOnDarwin libstemmer
+  ++ lib.optional (isCurrent && stdenv.hostPlatform.isDarwin) libstemmer
   ++ lib.optionals withLDAP [
     cyrus_sasl
     openldap
