From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/frp: guard server-only systemd options
Date: Sat, 29 Nov 2025 11:00:02 +0000
Message-ID: <465661.rc2572953614@nixpkgs.nixlore.dev>
In-Reply-To: <465661.patch.0ced15beb8f6@nixpkgs.nixlore.dev>
References: <465661@nixpkgs.nixlore.dev> <465661.patch.0ced15beb8f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465661#discussion_r2572953614
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -89,6 +87,11 @@ in
>              PrivateMounts = true;
>              SystemCallArchitectures = "native";
>              SystemCallFilter = [ "@system-service" ];
> +          }
> +          // lib.optionalAttrs isServer {
> +            StateDirectory = "frp";

Could this cause backward incompatibility? For example, can it be configured and stored somewhere else?
