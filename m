From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/sshwifty: init module and test
Date: Wed, 10 Sep 2025 05:42:29 +0000
Message-ID: <437851.rc2335616213@nixpkgs.nixlore.dev>
In-Reply-To: <437851.rc2334109110@nixpkgs.nixlore.dev>
References: <437851@nixpkgs.nixlore.dev> <437851.rc2334109110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437851#discussion_r2335616213
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sshwifty.nix b/nixos/modules/services/web-apps/sshwifty.nix
> @@ -0,0 +1,144 @@
> [...]
> +        ${lib.optionalString (
> +          cfg.sharedKeyFile == null && cfg.socks5PasswordFile == null
> +        ) "export SSHWIFTY_CONFIG=${settings}"}
> +        exec ${lib.getExe cfg.package}
> +      '';
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;

Thanks, I've switched to DynamicUser=
