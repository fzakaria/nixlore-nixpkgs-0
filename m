From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Fri, 10 Jul 2026 16:14:30 +0000
Message-ID: <535695.rc3560369430@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3560369430
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,51 @@ in
> [...]
>      };
> +
> +    notificationProtocol = mkOption {
> +      type = types.enum [
> +        "none"
> +        "systemd"
> +        "s6"
> +      ];

This also could be a empty enum list so it's extensible, then a service could `["systemd", "s6"]` or `[ ]` if service supports none. Then check in service.nix in nixos if it contains systemd then do notify.
