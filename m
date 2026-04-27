From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Mon, 27 Apr 2026 12:10:23 +0000
Message-ID: <511476.rc3147157024@nixpkgs.nixlore.dev>
In-Reply-To: <511476.rc3147039935@nixpkgs.nixlore.dev>
References: <511476@nixpkgs.nixlore.dev> <511476.rc3147039935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511476#discussion_r3147157024
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,61 @@
> [...]
> +    services.dbus.packages = [ cfg.package ];
> +
> +    systemd = {
> +      packages = [ cfg.package ];
> +      services.logid = {
> +        wantedBy = [ "graphical.target" ];
> +        serviceConfig.ExecStart = [
> +          ""

> also, does the daemon need to run as root? otherwise it would make sense to change it to DynamicUser= with SupplementaryGroups= that give it permissions to access the devices

Yes, see https://github.com/PixlOne/logiops#development

> The project may only run as root
