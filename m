From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefly-iii-data-importer: add APP_URL default, fix option docs, use mkPackageOption, add maintainer
Date: Fri, 27 Nov 2026 04:05:25 +0000
Message-ID: <588876.rc4715571130@nixpkgs.nixlore.dev>
In-Reply-To: <588876.rc4688671407@nixpkgs.nixlore.dev>
References: <588876@nixpkgs.nixlore.dev> <588876.rc4688671407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588876#discussion_r4715571130
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
> @@ -193,6 +186,21 @@ in
> [...]
> +          APP_URL = lib.mkOption {
> +            type = lib.types.str;
> +            default =
> +              if cfg.virtualHost == "localhost" then
> +                "http://${cfg.virtualHost}"
> +              else
> +                "https://${cfg.virtualHost}";
> +            defaultText = lib.literalMD "`http://localhost` if {option}`services.firefly-iii-data-importer.virtualHost` is `localhost`, otherwise `https://` followed by it";

Done!
