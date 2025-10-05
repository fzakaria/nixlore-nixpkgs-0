From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openlinkhub: init
Date: Sun, 05 Oct 2025 15:34:26 +0000
Message-ID: <447973.rc2404537686@nixpkgs.nixlore.dev>
In-Reply-To: <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
References: <447973@nixpkgs.nixlore.dev> <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447973#discussion_r2404537686
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openlinkhub.nix b/nixos/modules/programs/openlinkhub.nix
> @@ -0,0 +1,52 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    users.users.openlinkhub = {
> +      isSystemUser = true;
> +      group = "openlinkhub";
> +    };
> +    users.groups.openlinkhub = { };
> +
> +    systemd.services.OpenLinkHub = {

I suppose it's not a hard rule, but I very rarely come by systemd services with capital letters. Only ever lowercase and dashes. Consider lowercasing it, if only to reduce surprise for downstream users. But feel free to mark as resolved if you think it should stay the way it is.

```suggestion
    systemd.services.openlinkhub = {
```
