From: "liferooter" <liferooter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Tue, 05 May 2026 07:23:38 +0000
Message-ID: <516017.rc3186686129@nixpkgs.nixlore.dev>
In-Reply-To: <516017.patch.e074cce0cc53@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev> <516017.patch.e074cce0cc53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#discussion_r3186686129
X-GitHub-Login: liferooter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
> @@ -179,7 +175,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
> 
>      mkdir -p $out/bin
>      cat <<EOF >$out/bin/nethack

In new NetHack there're `VAR_PLAYGROUND` and `VARDIR`. They're supposed to be used to decouple mutable NetHack data from immutable one.  So we can define `VAR_PLAYGROUND` as some kind of `getenv(...)` and use these variables to simplify the script, without need to create `RUNDIR`, copy specific files and remove all kinds of `chdir` from NetHack.
