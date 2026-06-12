From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby-agent: migrate to pnpm 11 and fetcherVersion 4
Date: Fri, 12 Jun 2026 16:14:07 +0000
Message-ID: <531047.rc3404707270@nixpkgs.nixlore.dev>
In-Reply-To: <531047.rc3404679442@nixpkgs.nixlore.dev>
References: <531047@nixpkgs.nixlore.dev> <531047.rc3404679442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531047#discussion_r3404707270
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

But I think the darwin failure is due to https://github.com/NixOS/nixpkgs/issues/525627, as 0.31.2 builds on Hydra (https://hydra.nixos.org/build/331514175), probably this will too. I'd say don't mark it as broken.

Logs from a darwin builder:
```console
       > devDependencies:
       > + turbo 1.13.3
       > /nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1826: 27818 Killed: 9                  pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
       For full logs, run:
         nix log /nix/store/bh70mgynrfsv4rc01hzl57nbabkrpda0-tabby-agent-pnpm-deps.drv
```
