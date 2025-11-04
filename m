From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: fix versioning
Date: Tue, 04 Nov 2025 19:36:42 +0000
Message-ID: <458287.rc2491834517@nixpkgs.nixlore.dev>
In-Reply-To: <458287.patch.5bf4fe545840@nixpkgs.nixlore.dev>
References: <458287@nixpkgs.nixlore.dev> <458287.patch.5bf4fe545840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458287#discussion_r2491834517
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -176,9 +207,11 @@ llvmStdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -    updateScript = nix-update-script {
> -      extraArgs = nixUpdateExtraArgs;
> -    };
> +    updateScript = [
> +      ./update.sh
> +
> +      (if lts then ./lts.nix else ./package.nix)

```suggestion
      (if lts then "./lts.nix" else "./package.nix")
```
or
```suggestion
      "pkgs/by-name/cl/clickhouse/${if lts then "lts.nix" else "package.nix"}"
```
