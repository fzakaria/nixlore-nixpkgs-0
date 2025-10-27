From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add fastnetmon_web_api systemd service
Date: Mon, 27 Oct 2025 08:57:41 +0000
Message-ID: <452563.rc2464863426@nixpkgs.nixlore.dev>
In-Reply-To: <452563.rc2435860404@nixpkgs.nixlore.dev>
References: <452563@nixpkgs.nixlore.dev> <452563.rc2435860404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452563#discussion_r2464863426
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -170,6 +172,31 @@ in
> [...]
> +        unitConfig = {
> +          # Disable logic which shuts service when we do too many restarts
> +          # We do restarts from sudo fcli commit and it's expected that we may have many restarts
> +          # Details: https://github.com/systemd/systemd/issues/2416
> +          StartLimitInterval = 0;
> +        };
> +        serviceConfig = {
> +          ExecStart = "${pkgs.fastnetmon-advanced}/bin/fcli";

It seems like fcli is a dual use binary which is an interactive short-lasting process, except if HTTP_API_MODE=on is set which makes it a long running api server.
