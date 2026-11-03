From: "ThePhoenix44" <ThePhoenix44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.14.5 -> 1.15.0
Date: Tue, 03 Nov 2026 13:50:55 +0000
Message-ID: <582302.rc4455573024@nixpkgs.nixlore.dev>
In-Reply-To: <582302.rc4452096395@nixpkgs.nixlore.dev>
References: <582302@nixpkgs.nixlore.dev> <582302.rc4452096395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582302#discussion_r4455573024
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -40,17 +40,17 @@ let
> [...]
> -      hash = "sha256-uh0ucHCs/7OaeV6BxIw6IRnES+UmM33Y/1iWPzqyBSo=";
> +      hash = "sha256-fhvdgvxl3MPAPeW4qFqNeSWPlGQronmHwtEYi5dj6QM=";
>      };
>  
>      aarch64-darwin = fetchurl {
>        url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.dmg";
> -      hash = "sha256-vnnmQQ2A+nBSGKpOjLJM6EGM8W4TvkA2InpWWbH2qrI=";
> +      hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";

I've just run it again and got a different hash for nix-darwin only:

```
nix-shell maintainers/scripts/update.nix --argstr package obsidian

Going to be running update for following packages:
 - obsidian-1.15.0

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - obsidian-1.15.0: UPDATING ...
 - obsidian-1.15.0: ERROR

--- SHOWING ERROR LOG FOR obsidian-1.15.0 ----------------------

warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these 2 paths will be fetched (8.6 KiB download, 39.8 KiB unpacked):
  /nix/store/dbcfi0bgiqgy4hw8sdkyc99v8j9vaqfr-common-updater-scripts
  /nix/store/bq50xh1hljijf0x9n0ih8n1gl2g3lrdc-nix-2.34.9
copying path '/nix/store/bq50xh1hljijf0x9n0ih8n1gl2g3lrdc-nix-2.34.9' from 'https://cache.nixos.org'...
copying path '/nix/store/dbcfi0bgiqgy4hw8sdkyc99v8j9vaqfr-common-updater-scripts' from 'https://cache.nixos.org'...
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: unknown setting 'extra-deprecated-features'
warning: unknown setting 'log-format'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
update-source-version: error: Couldn't locate old source hash 'sha256-dVlK4JkUygGR3eE8Bpfe5lMyIoejqAbBVRkzLZraFNM=' (or it appeared more than once) in '/home/thephoenix/src/nixpkgs/pkgs/by-name/ob/obsidian/package.nix'!


--- SHOWING ERROR LOG FOR obsidian-1.15.0 ----------------------
The update script for obsidian-1.15.0 failed with exit code 1
```


I've pushed a commit with the updated hash for darwin
