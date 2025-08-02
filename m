From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] prosody: 0.12.4 -> 13.0.2, fix nixos test
Date: Sat, 02 Aug 2025 12:57:38 +0000
Message-ID: <429967.rc2249243022@nixpkgs.nixlore.dev>
In-Reply-To: <429967.patch.e42cceb90c49@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev> <429967.patch.e42cceb90c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967#discussion_r2249243022
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -423,62 +418,57 @@ let
> [...]
> +        };
> +      options = {
> +        domain = mkOption {
> +          type = with types; nullOr str;
> +          description = "Domain name for a http_file_share service.";
> +        };
> +        http_host = mkOption {
> +          type = types.nullOr types.str;

I think we need a `default = null;` here
