From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/livekit-ingress: allow port -1 to disable WHIP/RTMP
Date: Thu, 23 Apr 2026 21:47:16 +0000
Message-ID: <512571.rc3134090866@nixpkgs.nixlore.dev>
In-Reply-To: <512571.rc3128678862@nixpkgs.nixlore.dev>
References: <512571@nixpkgs.nixlore.dev> <512571.rc3128678862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512571#discussion_r3134090866
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit-ingress.nix b/nixos/modules/services/networking/livekit-ingress.nix
> @@ -43,15 +57,15 @@ in
>          freeformType = format.type;
>          options = {
>            rtmp_port = lib.mkOption {
> -            type = lib.types.port;
> +            type = optionalPort;
>              default = 1935;
> -            description = "TCP port for RTMP connections";
> +            description = "TCP port for RTMP connections. -1 to disable";

Do you mean allowing null as a value for the option and then writing -1 to the configuration file when it’s set to that? It would certainly be less awkward from the module interface.
