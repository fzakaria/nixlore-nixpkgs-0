From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 159.0-1 -> 159.0.1-1
Date: Wed, 04 Nov 2026 18:14:12 +0000
Message-ID: <583244.rc4471441179@nixpkgs.nixlore.dev>
In-Reply-To: <583244.patch.476575cdb430@nixpkgs.nixlore.dev>
References: <583244@nixpkgs.nixlore.dev> <583244.patch.476575cdb430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583244#discussion_r4471441179
X-GitHub-Login: mBornand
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

I had to add this lines to make the configuration phase not fail like
```
 1:05.74 ==============================
 1:05.74 FATAL ERROR PROCESSING MOZBUILD FILE
 1:05.74 ==============================
 1:05.74
 1:05.74 The error occurred while processing the following file or one of the files it includes:
 1:05.74
 1:05.74     /build/firefox-159.0.1/lw/moz.build
 1:05.74
 1:05.74 The error occurred when validating the result of the execution. The reported error is:
 1:05.74
 1:05.74     File listed in FINAL_TARGET_FILES does not exist: /build/firefox-159.0.1/lw/librewolf.cfg
 1:05.74
 1:05.74
 1:06.53 E *** Fix above errors and then restart with "./mach build"
```
[librewolf.log](https://github.com/user-attachments/files/34385497/librewolf.log)

Do we need to do modify other things related to these files?
