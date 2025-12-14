From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Sun, 14 Dec 2025 08:01:30 +0000
Message-ID: <470248.rc2616818032@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2616818032
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +        Path to a directory for the root filesystem for the container.
> +        The directory will be created on startup if it does not
> +        exist.
> +      '';
> +    };
> +
> +    virtualisation.systemd-nspawn = {
> +      package = lib.mkPackageOption pkgs "systemd" { };

nitpick: At a glance, the `systemd-nspawn` option tree looks a bit like an option declaration. Purely visually.

```suggestion

      package = lib.mkPackageOption pkgs "systemd" { };

```
