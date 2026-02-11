From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 2.4.3 -> 2.4.6; nixos/clash-verge: add group option
Date: Wed, 11 Feb 2026 12:32:07 +0000
Message-ID: <486142.rc2793037241@nixpkgs.nixlore.dev>
In-Reply-To: <486142.rc2789296700@nixpkgs.nixlore.dev>
References: <486142@nixpkgs.nixlore.dev> <486142.rc2789296700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486142#discussion_r2793037241
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -23,6 +23,16 @@
>      serviceMode = lib.mkEnableOption "Service Mode";
>      tunMode = lib.mkEnableOption "Setcap for TUN Mode. DNS settings won't work on this way";
>      autoStart = lib.mkEnableOption "Clash Verge auto launch";
> +    group = lib.mkOption {
> +      type = lib.types.str;
> +      example = "users";
> +      description = ''

There was no default before, because the socket's permission was 777. In this new version, permission is restricted to the same group of the service.

On other distros, the group is set to SUDO_GID, which normally should be the private group of the user who installed the service. But on NixOS, all normal users are in the "users" group, it's less secure compared to other distros, because normally there should be only one client. I can come up with 2 solutions:

1. Let the user specify the group, which is the current status. It could be "users". If the user wants more security, they should create a group on their own.
2. Or let's add an option `allowed_user`, and put this user in a new group "clash-verge-rev".
