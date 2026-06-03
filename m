From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Wed, 03 Jun 2026 05:15:28 +0000
Message-ID: <527053.rc3346079898@nixpkgs.nixlore.dev>
In-Reply-To: <527053.patch.f09d7b7c24cc@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev> <527053.patch.f09d7b7c24cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#discussion_r3346079898
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -1,58 +1,53 @@
> [...]
>  
> -  src = source;
> -
>    strictDeps = true;
>    __structuredAttrs = true;
>  
> -  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> +  inherit src;

looks like src is only used once, therefore there's no need to have it in the let in clause. 

Use directly :

  src = sourceData.${stdenvNoCC.hostPlatform.system} or throwSystem;
