From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/vouch-proxy: init
Date: Mon, 19 Oct 2026 10:08:14 +0000
Message-ID: <536095.rc4312572917@nixpkgs.nixlore.dev>
In-Reply-To: <536095.rc4308577127@nixpkgs.nixlore.dev>
References: <536095@nixpkgs.nixlore.dev> <536095.rc4308577127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536095#discussion_r4312572917
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vouch-proxy.nix b/nixos/modules/services/security/vouch-proxy.nix
> @@ -0,0 +1,284 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    users.users."${cfg.user}" = {
> +      isSystemUser = true;
> +      group = "${cfg.group}";
> +    };
> +    users.groups."${cfg.group}" = { };

Strange, systemd itself should sort these permissions out because of how `EnvironemntFile=` is handled internally. I've never had any issues with that in both sops-nix and agenix. You can also take a look at [credential management](https://systemd.io/CREDENTIALS/) if that's not the case for you, it works very well with `DynamicUser=true`.
