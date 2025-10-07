From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rke2: Fix CIS profile for version 1.30+
Date: Tue, 07 Oct 2025 23:09:36 +0000
Message-ID: <449578.rc2412130344@nixpkgs.nixlore.dev>
In-Reply-To: <449578.patch.ad0f7444e3c3@nixpkgs.nixlore.dev>
References: <449578@nixpkgs.nixlore.dev> <449578.patch.ad0f7444e3c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449578#discussion_r2412130344
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
> @@ -316,7 +324,7 @@ in
>              ++ (lib.optional cfg.selinux "--selinux")
>              ++ (lib.optional (cfg.role == "server" && cfg.cni != "canal") "--cni=${cfg.cni}")
>              ++ (lib.optional cfg.cisHardening "--profile=${
> -              if cfg.package.version >= "1.25" then "cis-1.23" else "cis-1.6"
> +              if cfg.package.version >= "1.29" then "cis" else "cis-1.23"

According to the [docs](https://docs.rke2.io/security/hardening_guide#rke2-configuration), `cis` should be used from 1.25+, not just 1.29. I'd replace the whole thing with this (from the other PR):

https://github.com/NixOS/nixpkgs/blob/150b26d8581fc8e04b54e5f6cfee6d0d34f4cb24/nixos/modules/services/cluster/rancher/rke2.nix#L16-L21
