From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: use strictDeps and structuredAttrs, migrate variants to by-name
Date: Sat, 14 Nov 2026 01:04:38 +0000
Message-ID: <580724.rc4570428492@nixpkgs.nixlore.dev>
In-Reply-To: <580724.patch.91afd59da178@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev> <580724.patch.91afd59da178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724#discussion_r4570428492
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -154,6 +154,9 @@ goBuild (finalAttrs: {
>    pname = "ollama";
>    version = "0.40.11";
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;

Setting `__structuredAttrs = true` turns `cmakeFlags` into a Bash array, so `$cmakeFlags` in `preBuild` below (line 309) needs to become `"${cmakeFlags[@]}"`.
