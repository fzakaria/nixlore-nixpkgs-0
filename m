From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmutils: enable strictDeps, structuredAttrs, modernize
Date: Thu, 10 Dec 2026 10:38:45 +0000
Message-ID: <600077.rc4870975854@nixpkgs.nixlore.dev>
In-Reply-To: <600077.rc4870514965@nixpkgs.nixlore.dev>
References: <600077@nixpkgs.nixlore.dev> <600077.rc4870514965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600077#discussion_r4870975854
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmutils/package.nix b/pkgs/by-name/pm/pmutils/package.nix
> @@ -36,20 +38,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace pm/pm-functions.in --replace '/sbin:/usr/sbin:/bin:/usr/bin' '$PATH:${binPath}:${sbinPath}'
> +    substituteInPlace pm/pm-functions.in --replace-fail '/sbin:/usr/sbin:/bin:/usr/bin' '$PATH:${binPath}:${sbinPath}'
>  
> -    substituteInPlace src/pm-action.in --replace 'tr ' '${coreutils}/bin/tr '
> +    substituteInPlace src/pm-action.in --replace-fail 'tr ' '${coreutils}/bin/tr '
>  
> -    substituteInPlace pm/sleep.d/00logging --replace /bin/uname "$(type -P uname)"
> +    substituteInPlace pm/sleep.d/00logging --replace-fail /bin/uname "$(type -P uname)"

Done.
