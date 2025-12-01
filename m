From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: add tcp.{port,openFirewall} options
Date: Mon, 01 Dec 2025 16:41:29 +0000
Message-ID: <466504.rc2577833363@nixpkgs.nixlore.dev>
In-Reply-To: <466504.rc2577814550@nixpkgs.nixlore.dev>
References: <466504@nixpkgs.nixlore.dev> <466504.rc2577814550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466504#discussion_r2577833363
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
> @@ -280,6 +294,9 @@ in
>          services.avahi.publish.enable = true;
>          services.avahi.publish.userServices = true;
>        })
> +      (lib.mkIf (cfg.tcp.openFirewall && !(isNull cfg.tcp.port)) {

> Some people may argue `assert` is better though

You mean that if `openFirewall` is true and `cfg.tcp.port` is ~~not~~ null, then to raise an assertion error?
