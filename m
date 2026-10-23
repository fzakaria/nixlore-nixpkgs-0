From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-dns: validate config
Date: Fri, 23 Oct 2026 10:11:12 +0000
Message-ID: <570516.rc4358428161@nixpkgs.nixlore.dev>
In-Reply-To: <570516.rc4355978335@nixpkgs.nixlore.dev>
References: <570516@nixpkgs.nixlore.dev> <570516.rc4355978335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570516#discussion_r4358428161
X-GitHub-Login: teto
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

indeed. Might have been better to use runCommand as in nixos/modules/services/monitoring/collectd.nix. If someone complains and I haven't fixed it by then, feel free to redirect them at me
