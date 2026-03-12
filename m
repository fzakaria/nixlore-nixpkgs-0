From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] linphonePackages.mkLinphoneDerivation: improve source fetching
Date: Thu, 12 Mar 2026 10:47:11 +0000
Message-ID: <499213.patch.9392f7504b37@nixpkgs.nixlore.dev>
In-Reply-To: <499213@nixpkgs.nixlore.dev>
References: <499213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499213/commits/9392f7504b37478afed288e94813c6c713c0b96c
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6165f0a591cca68ff6b80a9d03114bace70c71fb)
---
 .../mk-linphone-derivation/default.nix        | 39 ++++++++++++++-----
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
index 8382fef530ac..81b8e9e05279 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
@@ -1,11 +1,38 @@
 {
   stdenv,
-  fetchFromGitLab,
+  fetchFromGitHub,
   lib,
   cmake,
   linphoneSdkVersion,
   linphoneSdkHash,
 }:
+let
+  # linphone-sdk is hosted on BC's Gitlab instance, however since it imposes
+  # a heavy rate limit / throttling when attempting to fetch submodules, we use their
+  # GitHub mirror instead.
+  src = fetchFromGitHub {
+    owner = "BelledonneCommunications";
+    repo = "linphone-sdk";
+    tag = linphoneSdkVersion;
+    hash = linphoneSdkHash;
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+      git remote add origin https://github.com/BelledonneCommunications/linphone-sdk.git
+      git reset --hard HEAD
+      # `external` submodules are hardcoded to resolve to BC's Gitlab instance,
+      # however, since we manually package all required external modules anyway,
+      # we do not need to also fetch them here.
+      #
+      # We also use `--jobs 1` to avoid hitting BC's rate limit for the handful of
+      # hardcoded submodules that we _do_ need.
+      for submodule in $(git config --file .gitmodules --get-regexp path | awk '{print $2}' | grep -v '^external/.*$'); do
+        git submodule update --init --recursive --jobs 1 "$submodule"
+      done
+      find "$out" -name .git -type d -print0 | xargs -0 rm -rf
+    '';
+  };
+in
 lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
 
@@ -25,15 +52,7 @@ lib.extendMkDerivation {
     {
       version = linphoneSdkVersion;
 
-      src = fetchFromGitLab {
-        domain = "gitlab.linphone.org";
-        owner = "public";
-        group = "BC";
-        repo = "linphone-sdk";
-        tag = linphoneSdkVersion;
-        hash = linphoneSdkHash;
-        fetchSubmodules = true;
-      };
+      inherit src;
 
       nativeBuildInputs = [
         cmake
