From: "tgi74" <tgi74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bellepoule: 5.5 -> 5.7
Date: Tue, 23 Jun 2026 08:47:49 +0000
Message-ID: <534294.c4777399776@nixpkgs.nixlore.dev>
In-Reply-To: <534294@nixpkgs.nixlore.dev>
References: <534294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534294#issuecomment-4777399776
X-GitHub-Login: tgi74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback!

well, I won't be able to add a `passthru.updateScript` in this one (as it's based on a commit ref, it just errors out on this branch), but I'm saving this snippet here for future reference:
```diff
diff --git a/pkgs/by-name/be/bellepoule/package.nix b/pkgs/by-name/be/bellepoule/package.nix
index 61158f446e37..b5f6f2a7124f 100644
--- a/pkgs/by-name/be/bellepoule/package.nix
+++ b/pkgs/by-name/be/bellepoule/package.nix
@@ -15,6 +15,7 @@
   php,
   libwebsockets,
   openssl,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,7 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchgit {
       url = "https://git.launchpad.net/bellepoule";
       # No tag available on launchpad for this version
-      rev = "06516d698fde9662d95cf6a8758eb1fbcc89e983";
+      tag = finalAttrs.version;
+      #rev = "06516d698fde9662d95cf6a8758eb1fbcc89e983";
       hash = "sha256-9bbFzi9JPryJK2zv4O1TUDaeoB9GVV7LRNn6Xl8lajg=";
     }).overrideAttrs
       (oldAttrs: {
@@ -79,6 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
     cd ./Perso/PPA/${finalAttrs.pname}/${finalAttrs.pname}_${finalAttrs.version}
   '';
 
+  passthru.updateScript = gitUpdater {
+    ignoredVersions = "*.beta*";
+  };
+
   meta = {
     description = "Fencing tournaments management software";
     homepage = "http://betton.escrime.free.fr";
```
