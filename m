From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add fastnetmon_web_api systemd service
Date: Thu, 16 Oct 2025 13:11:51 +0000
Message-ID: <452563.rc2435860404@nixpkgs.nixlore.dev>
In-Reply-To: <452563.patch.342436c5f8ed@nixpkgs.nixlore.dev>
References: <452563@nixpkgs.nixlore.dev> <452563.patch.342436c5f8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452563#discussion_r2435860404
X-GitHub-Login: h7x4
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

Just to make sure I'm following this correctly, this tool is a long lasting process? Or will it run over and over to configure the service? If the latter, would it be better to just run the tool as a `ExecStartPost` on the main service instead?

I tried looking at https://fastnetmon.com/docs-fnm-advanced/advanced-cli-reference/, but it's not really making me any wiser.
