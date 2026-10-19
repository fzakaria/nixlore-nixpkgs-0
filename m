From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/vouch-proxy: init
Date: Mon, 19 Oct 2026 08:26:14 +0000
Message-ID: <536095.rc4311717197@nixpkgs.nixlore.dev>
In-Reply-To: <536095.rc4308577127@nixpkgs.nixlore.dev>
References: <536095@nixpkgs.nixlore.dev> <536095.rc4308577127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536095#discussion_r4311717197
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

Yeah, it's not needed for the module itself, but it's needed if sops-nix is used to provide the environmentFile. I added it to the module to reduce this boilerplate across the apps' configs since it seems to cost nothing, but could be removed of course.

Your call.
