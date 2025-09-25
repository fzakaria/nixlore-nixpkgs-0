From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 0.12.6 -> 0.20.1
Date: Thu, 25 Sep 2025 12:53:55 +0000
Message-ID: <445926.rc2378987983@nixpkgs.nixlore.dev>
In-Reply-To: <445926.rc2378745458@nixpkgs.nixlore.dev>
References: <445926@nixpkgs.nixlore.dev> <445926.rc2378745458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445926#discussion_r2378987983
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -4,31 +4,42 @@
> [...]
> -  npmDepsHash = "sha256-lThh29prT/cHRrp2mEtUW4eeVfCtkk+54EPNUyGHyq8=";
>  
> -  npmFlags = [ "--legacy-peer-deps" ];
> -  makeCacheWritable = true;
> +  npmConfigHook = pnpm.configHook;
> +
> +  pnpmDeps = final.npmDeps;
> +  npmDeps = pnpm.fetchDeps {

Thanks, applied manually!
