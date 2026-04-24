From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/livekit-ingress: allow port -1 to disable WHIP/RTMP
Date: Fri, 24 Apr 2026 06:10:16 +0000
Message-ID: <512571.rc3135786996@nixpkgs.nixlore.dev>
In-Reply-To: <512571.rc3128678862@nixpkgs.nixlore.dev>
References: <512571@nixpkgs.nixlore.dev> <512571.rc3128678862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512571#discussion_r3135786996
X-GitHub-Login: K900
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

OK, whatever, this is more correct than what we had before so let's send it.
