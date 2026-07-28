From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nix: Support local-only store
Date: Tue, 28 Jul 2026 04:05:48 +0000
Message-ID: <536721.rc3662690424@nixpkgs.nixlore.dev>
In-Reply-To: <536721.patch.80958945e2c2@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev> <536721.patch.80958945e2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721#discussion_r3662690424
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
> @@ -30,32 +29,22 @@ let
> [...]
>  in
>  
>  {
> -  config = lib.mkIf (cfg.enable && nixPackage.pname == "lix") {
> +  config = lib.mkIf (cfg.daemon.enable && nixPackage.pname == "lix") {
> +    assertions = [
> +      {
> +        assertion = cfg.daemon.enable -> cfg.enable;

Since this assertion is in `lib.mkIf (cfg.daemon.enable` isn't it vacuous?
