From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmutils: enable strictDeps, structuredAttrs, modernize
Date: Thu, 10 Dec 2026 10:00:52 +0000
Message-ID: <600077.rc4870518551@nixpkgs.nixlore.dev>
In-Reply-To: <600077.patch.9dd6cce7be19@nixpkgs.nixlore.dev>
References: <600077@nixpkgs.nixlore.dev> <600077.patch.9dd6cce7be19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600077#discussion_r4870518551
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210100052.HMg2V1ozhw2I4sgs5B1-PKhIlgS_aKlxqitwukEbTFQ@z>

> diff --git a/pkgs/by-name/pm/pmutils/package.nix b/pkgs/by-name/pm/pmutils/package.nix
> @@ -36,20 +38,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    substituteInPlace man/Makefile.in --replace-fail '@HAVE_XMLTO_TRUE@' ""
>  
>      # Set the PATH properly.
> -    substituteInPlace pm/pm-functions.in --replace '/sbin:/usr/sbin:/bin:/usr/bin' '$PATH:${binPath}:${sbinPath}'
> +    substituteInPlace pm/pm-functions.in --replace-fail '/sbin:/usr/sbin:/bin:/usr/bin' '$PATH:${binPath}:${sbinPath}'
>  
> -    substituteInPlace src/pm-action.in --replace 'tr ' '${coreutils}/bin/tr '
> +    substituteInPlace src/pm-action.in --replace-fail 'tr ' '${coreutils}/bin/tr '

```suggestion
    substituteInPlace src/pm-action.in --replace-fail 'tr ' '${lib.getExe' coreutils "tr"}'
```
