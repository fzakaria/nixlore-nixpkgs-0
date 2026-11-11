From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bootvine: init NixOS module
Date: Wed, 11 Nov 2026 16:12:33 +0000
Message-ID: <586741.rc4540289120@nixpkgs.nixlore.dev>
In-Reply-To: <586741.patch.8887fdd269e7@nixpkgs.nixlore.dev>
References: <586741@nixpkgs.nixlore.dev> <586741.patch.8887fdd269e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586741#discussion_r4540289120
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
> @@ -0,0 +1,134 @@
> [...]
> +          cfg.package # only works in non-cross-compilation scenarios
> +        else
> +          null;
> +    in
> +    if configChecker != null then
> +      pkgs.runCommand "bootvine.toml" { } ''
> +        ${lib.getExe configChecker} check ${uncheckedConfigFile}
> +        cp ${uncheckedConfigFile} $out

would `ln -s` over `cp` save any space or would GC pick up the original TOML conversion?
