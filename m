From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Mon, 13 Jul 2026 12:37:34 +0000
Message-ID: <535595.rc3570667566@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.82500abba942@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.82500abba942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3570667566
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix
> @@ -177,7 +177,7 @@ let
>          port = cfg.registry.externalPort;
>          key = cfg.registry.keyFile;
>          api_url = "http://${config.services.dockerRegistry.listenAddress}:${toString config.services.dockerRegistry.port}/";

```suggestion
        api_url = "${cfg.registry.externalAddress}:${toString cfg.registry.externalPort}/";
```
