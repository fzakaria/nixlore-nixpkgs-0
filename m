From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/vouch-proxy: init
Date: Mon, 19 Oct 2026 14:18:52 +0000
Message-ID: <536095.rc4314913178@nixpkgs.nixlore.dev>
In-Reply-To: <536095.rc4308577127@nixpkgs.nixlore.dev>
References: <536095@nixpkgs.nixlore.dev> <536095.rc4308577127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536095#discussion_r4314913178
X-GitHub-Login: boogiewoogit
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

You're absolutely correct, I was under the impression that the service user needs read permissions on the EnvironmentFile, which isn't so. (Hence, I thought I had to set the sops-owner of the secret file to the service user, which doesn't exist at activation time without the block, leading to https://github.com/Mic92/sops-nix/issues/198).

The `users` block above can therefore be removed, of course.
