From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iverilog: 12.0 -> 13.0
Date: Fri, 06 Mar 2026 20:41:55 +0000
Message-ID: <497168.rc2897766962@nixpkgs.nixlore.dev>
In-Reply-To: <497168.patch.28fb3a81200f@nixpkgs.nixlore.dev>
References: <497168@nixpkgs.nixlore.dev> <497168.patch.28fb3a81200f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497168#discussion_r2897766962
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
> @@ -84,11 +76,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    python3 vvp_reg.py || status=1
>  
>      runHook postInstallCheck
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };

```suggestion
  passthru.updateScript = nix-update { };
```
Why not using `nix-update-script`?
