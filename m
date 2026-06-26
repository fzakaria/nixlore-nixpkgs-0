From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/parsedmarc: fixup for new dovecot module
Date: Fri, 26 Jun 2026 03:44:03 +0000
Message-ID: <510546.rc3479008510@nixpkgs.nixlore.dev>
In-Reply-To: <510546.patch.224f892fc2d2@nixpkgs.nixlore.dev>
References: <510546@nixpkgs.nixlore.dev> <510546.patch.224f892fc2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510546#discussion_r3479008510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
> @@ -422,7 +423,37 @@ in
> [...]
> +      enablePAM = mkDefault true;
> +      settings =
> +        let
> +          toplevelConfig = config;
> +        in
> +        { config, ... }:
> +        {
> +          options = {

Those shouldn't be set in `config`.
