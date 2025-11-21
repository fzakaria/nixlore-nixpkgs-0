From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesky-pds: fix build on darwin
Date: Fri, 21 Nov 2025 17:02:55 +0000
Message-ID: <463749.rc2550424202@nixpkgs.nixlore.dev>
In-Reply-To: <463749.patch.55973b25fb80@nixpkgs.nixlore.dev>
References: <463749@nixpkgs.nixlore.dev> <463749.patch.55973b25fb80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463749#discussion_r2550424202
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
> @@ -39,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>      pnpm_9.configHook
>      removeReferencesTo
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
