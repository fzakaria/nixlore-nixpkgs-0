From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pihole-ftl: fix `useDnsmasqConfig = true` and add test
Date: Thu, 30 Oct 2025 22:50:12 +0000
Message-ID: <434351.rc2479707276@nixpkgs.nixlore.dev>
In-Reply-To: <434351.patch.42097fb38973@nixpkgs.nixlore.dev>
References: <434351@nixpkgs.nixlore.dev> <434351.patch.42097fb38973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434351#discussion_r2479707276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -118,6 +118,8 @@ in
>        configFile = lib.mkOption {
>          type = lib.types.package;
>          readOnly = true;
> +        default = dnsmasqConf;
> +        defaultText = lib.literalMD "Path of dnsmasq config file";

```suggestion
        defaultText = lib.literalExpression "Path of dnsmasq config file";
```
literalMD no longer exists
