From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 159.0-1 -> 159.0.1-1
Date: Wed, 04 Nov 2026 19:05:55 +0000
Message-ID: <583244.rc4472016660@nixpkgs.nixlore.dev>
In-Reply-To: <583244.rc4471441179@nixpkgs.nixlore.dev>
References: <583244@nixpkgs.nixlore.dev> <583244.rc4471441179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583244#discussion_r4472016660
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
> @@ -58,6 +58,11 @@ rec {
>      cp ${source}/patches/pref-pane/librewolf.inc.xhtml browser/components/preferences
>      cp ${source}/patches/pref-pane/librewolf.js browser/components/preferences
>  
> +    cp ${source}/settings/librewolf.cfg lw/
> +    cp ${source}/settings/distribution/policies.json lw/
> +    cp ${source}/settings/defaults/pref/local-settings.js lw/

This is due to the new [`lw-dir.patch`](https://librewolf.dev/librewolf/source/src/commit/d769db8f69785dd4db18b9e8596defba380c7b1b/patches/lw-dir.patch) patch that forces those dirs to exist by adding a `lw/moz.build` and then importing those files. We already apply `librewolf.cfg` and `local-settings.js` in `extraPrefsFiles` manually + `policies.json` in `extraPoliciesFiles` so I think we can just skip patch and don't copy the files? Maybe I'm wrong, just make sure to double-check.

Edit: Maybe something like this?

Patch
```patch
diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index 12f5beab0317..3ebef8055670 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -31,6 +31,12 @@ rec {
 
   extraPostPatch = ''
     while read patch_name; do
+      # Assets (`librewolf.cfg`, `local-settings.js` and `policies.json) are being
+      # applied manually with `extraPrefsFiles` and `extraPoliciesFiles`.
+      if [ "$patch_name" = "patches/lw-dir.patch" ]; then
+        continue
+      fi
+
       echo "applying LibreWolf patch: $patch_name"
       patch -p1 < ${source}/$patch_name
     done <${source}/assets/patches.txt
@@ -58,11 +64,6 @@ rec {
     cp ${source}/patches/pref-pane/librewolf.inc.xhtml browser/components/preferences
     cp ${source}/patches/pref-pane/librewolf.js browser/components/preferences
 
-    cp ${source}/settings/librewolf.cfg lw/
-    cp ${source}/settings/distribution/policies.json lw/
-    cp ${source}/settings/defaults/pref/local-settings.js lw/
-
-
     # override firefox version
     echo "${firefox.version}" > browser/config/version.txt
     echo "${packageVersion}" > browser/config/version_display.txt
```
