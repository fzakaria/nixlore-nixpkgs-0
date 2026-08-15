From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lame: 3.100 -> 4.0
Date: Sat, 15 Aug 2026 15:35:51 +0000
Message-ID: <549371.rc3789663150@nixpkgs.nixlore.dev>
In-Reply-To: <549371.patch.0a9281fd8d8f@nixpkgs.nixlore.dev>
References: <549371@nixpkgs.nixlore.dev> <549371.patch.0a9281fd8d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549371#discussion_r3789663150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lame/package.nix b/pkgs/by-name/la/lame/package.nix
> @@ -32,13 +34,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optional nasmSupport nasm;
> 
>    buildInputs =
> -    [ ]
> -    #++ optional efenceSupport libefence
> -    #++ optional mp3xSupport gtk1
> -    ++ lib.optional sndfileFileIOSupport libsndfile;
> +    [ ] ++ lib.optional decoderSupport libmpg123 ++ lib.optional sndfileFileIOSupport libsndfile;

```suggestion
    lib.optional decoderSupport libmpg123 ++ lib.optional sndfileFileIOSupport libsndfile;
```
