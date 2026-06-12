From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby-agent: migrate to pnpm 11 and fetcherVersion 4
Date: Fri, 12 Jun 2026 16:08:52 +0000
Message-ID: <531047.rc3404679442@nixpkgs.nixlore.dev>
In-Reply-To: <531047.patch.d9f2553da8dc@nixpkgs.nixlore.dev>
References: <531047@nixpkgs.nixlore.dev> <531047.patch.d9f2553da8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531047#discussion_r3404679442
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-agent/package.nix b/pkgs/by-name/ta/tabby-agent/package.nix
> @@ -65,10 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://github.com/TabbyML/tabby";
> -    changelog = "https://github.com/TabbyML/tabby/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/TabbyML/tabby/releases/tag/v${finalAttrs.src.tag}";
>      description = "Language server used to communicate with Tabby server";
>      mainProgram = "tabby-agent";
>      license = lib.licenses.asl20;
> -    maintainers = [ ];
> +    platforms = lib.platforms.linux;

Upstream supports darwin, but our builds script fails on darwin
```suggestion
    platforms = lib.platforms.unix;
    broken = stdenv.hostPlatform.isDarwin;
```
