From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmutils: enable strictDeps, structuredAttrs, modernize
Date: Thu, 10 Dec 2026 10:00:33 +0000
Message-ID: <600077.rc4870514965@nixpkgs.nixlore.dev>
In-Reply-To: <600077.patch.9dd6cce7be19@nixpkgs.nixlore.dev>
References: <600077@nixpkgs.nixlore.dev> <600077.patch.9dd6cce7be19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600077#discussion_r4870514965
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210100033._LMXpd5pAKboC24R3PuxRXmaS4mBFXxoirSFJ0XOfhM@z>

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

`type -P` can fail, and in such case it does it silently. Lets just use coreutils

```suggestion
    substituteInPlace pm/sleep.d/00logging --replace-fail /bin/uname "${lib.getExe' coreutils "uname"}"
```
