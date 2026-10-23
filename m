From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-dns: validate config
Date: Fri, 23 Oct 2026 04:06:39 +0000
Message-ID: <570516.rc4355978335@nixpkgs.nixlore.dev>
In-Reply-To: <570516.patch.70faf15cff65@nixpkgs.nixlore.dev>
References: <570516@nixpkgs.nixlore.dev> <570516.patch.70faf15cff65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570516#discussion_r4355978335
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hickory-dns.nix b/nixos/modules/services/networking/hickory-dns.nix
> @@ -172,11 +180,23 @@ in
>        serviceConfig = {
>          ExecStart =
>            let
> +            configFile =
> +              if cfg.validateConfig then
> +                cfg.configFile.overrideAttrs (old: {

configFile is `type = types.path;` so `cfg.configFile.overrideAttrs` does assume more than is technically correct to assume here.
