From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adslib: 0-unstable-2021-11-07 -> 0-unstable-2026-04-27
Date: Tue, 12 May 2026 20:21:37 +0000
Message-ID: <515286.rc3229531494@nixpkgs.nixlore.dev>
In-Reply-To: <515286.patch.66670c3d29c4@nixpkgs.nixlore.dev>
References: <515286@nixpkgs.nixlore.dev> <515286.patch.66670c3d29c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515286#discussion_r3229531494
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adslib/package.nix b/pkgs/by-name/ad/adslib/package.nix
> @@ -28,5 +38,6 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/stlehmann/ADS";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ jamiemagee ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.linux;
```

or


```suggestion
    platforms = lib.platforms.unix;
    broken = stdenv.hostPlatforms.isDarwin;
```

or


```suggestion
    platforms = lib.platforms.unix;
    badPlatforms = [ /* SOMETHING */ ];
```
