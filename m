From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: add tcp.{port,openFirewall} options
Date: Tue, 02 Dec 2025 08:42:46 +0000
Message-ID: <466504.rc2580200060@nixpkgs.nixlore.dev>
In-Reply-To: <466504.rc2577814550@nixpkgs.nixlore.dev>
References: <466504@nixpkgs.nixlore.dev> <466504.rc2577814550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466504#discussion_r2580200060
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

> Yeah, to not make it silently fail

Done!
