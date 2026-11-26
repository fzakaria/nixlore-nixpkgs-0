From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: fix agent startup on Linux
Date: Thu, 26 Nov 2026 20:11:25 +0000
Message-ID: <589441.rc4712979258@nixpkgs.nixlore.dev>
In-Reply-To: <589441.rc4647851454@nixpkgs.nixlore.dev>
References: <589441@nixpkgs.nixlore.dev> <589441.rc4647851454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589441#discussion_r4712979258
X-GitHub-Login: kirillrdy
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

I've added `extraWrapperArgs` but it will be upto maintainers to decided
