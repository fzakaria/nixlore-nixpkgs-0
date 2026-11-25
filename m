From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: fix agent startup on Linux
Date: Wed, 25 Nov 2026 19:58:37 +0000
Message-ID: <589441.rc4700159420@nixpkgs.nixlore.dev>
In-Reply-To: <589441.rc4647851454@nixpkgs.nixlore.dev>
References: <589441@nixpkgs.nixlore.dev> <589441.rc4647851454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589441#discussion_r4700159420
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-ide/package.nix b/pkgs/by-name/an/antigravity-ide/package.nix
> @@ -27,9 +30,29 @@ buildVscode {
>    libraryName = "antigravity-ide";
>    iconName = "antigravity-ide";
>  
> -  src = fetchurl { inherit (source) url sha256; };
> +  src =
> +    if hostPlatform.isLinux then
> +      applyPatches {

@kirillrdy do you think you can enhance https://github.com/NixOS/nixpkgs/pull/591002 to have an `extraWrapperArgs` with 

```nix
+ lib.optionalString (extraWrapperArgs != [ ]) ''
      gappsWrapperArgs+=(${lib.escapeShellArgs extraWrapperArgs})
```

in `preFixup`? That would make it easier to pass flags like 

```nix
    "--set"
    "ANTIGRAVITY_PERIODIC_UPDATE_CHECK_INTERVAL_MS"
    "0"
```

Or do you think that would be a bad thing to do?

With the changes I have made just now if you add these it should work just fine.
