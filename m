From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: validate config at build time
Date: Fri, 01 Aug 2025 11:05:27 +0000
Message-ID: <429986.rc2247700648@nixpkgs.nixlore.dev>
In-Reply-To: <429986.patch.a0f387ae3430@nixpkgs.nixlore.dev>
References: <429986@nixpkgs.nixlore.dev> <429986.patch.a0f387ae3430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429986#discussion_r2247700648
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -166,6 +182,17 @@ in
>        '';
>      };
>  
> +    checkConfig = mkOption {
> +      type = bool;
> +      default = pkgs.stdenv.hostPlatform.system == pkgs.stdenv.buildPlatform.system;

I think the canonical condition is `stdenv.buildPlatform.canExecute stdenv.hostPlatform`?
