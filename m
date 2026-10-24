From: "tuky" <tuky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php: 8.3.35 -> 8.3.36, 8.4.26 -> 8.4.27, 8.5.11 -> 8.5.12
Date: Sat, 24 Oct 2026 11:31:22 +0000
Message-ID: <576853.c6383680047@nixpkgs.nixlore.dev>
In-Reply-To: <576853@nixpkgs.nixlore.dev>
References: <576853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576853#issuecomment-6383680047
X-GitHub-Login: tuky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone needing this fix before it reaches `nixos-unstable`: I was able to use the patched PHP 8.4.27 from `nixos-unstable-small` specifically for Nextcloud, without switching my entire system to that channel.

In `/etc/nixos/configuration.nix`, import the small channel and set `services.nextcloud.phpPackage = smallPkgs.php84;`. For example:

```nix
let
  smallPkgs = import (builtins.fetchTarball
    "https://channels.nixos.org/nixos-unstable-small/nixexprs.tar.xz") {
      system = pkgs.stdenv.hostPlatform.system;
    };
in {
  services.nextcloud.phpPackage = smallPkgs.php84;
}
```

Then run `sudo nixos-rebuild dry-build`, followed by `sudo nixos-rebuild switch` if the evaluation succeeds. Verify the active PHP-FPM executable with `systemctl cat phpfpm-nextcloud.service`.

Note: `nixos-unstable-small` is a moving channel, so pin a revision/hash if you need reproducible builds.
