From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 26 Oct 2026 00:57:16 +0000
Message-ID: <552103.rc4373195056@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4373195056
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,205 @@
> [...]
> +              [
> +                "password:${stalwart.credentials.${uname} or stalwart.admin.username}"
> +              ];
> +
> +            # stalwart does not currently notify systemd that it has started
> +            # see https://github.com/stalwartlabs/stalwart/pull/2383
> +            ExecStartPre = shortBashScript "until ${pkgs.curl}/bin/curl --fail ${lib.escapeShellArg cfg.url} &> /dev/null; do sleep 0.25; done";
> +            ExecStart = shortBashScript "STALWART_PASSWORD=`systemd-creds cat password` ${lib.getExe pkgs.stalwart-cli} apply --file ${sorted}";

This should use `cfg.package` instead of `pkgs.stalwart-cli`
