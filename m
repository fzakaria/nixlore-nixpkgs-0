From: "FluxZA" <FluxZA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cloudflare-warp: "Could not update firewall rules"
Date: Tue, 03 Nov 2026 02:14:11 +0000
Message-ID: <560833.c6593667077@nixpkgs.nixlore.dev>
In-Reply-To: <560833@nixpkgs.nixlore.dev>
References: <560833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560833#issuecomment-6593667077
X-GitHub-Login: FluxZA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed on NixOS unstable in the service definition [here](https://github.com/NixOS/nixpkgs/blob/0bb2eedc20e4739f29e8045034f2828ad7054f8f/nixos/modules/services/networking/cloudflare-warp.nix#L77). I also ran into the issue because I was using warp from nixpkgs-unstable, with NixOS stable.

If you want to keep using the unstable pkg, you can fix it locally by adding the following to your config until NixOS stable is updated.
```nix
systemd.services.cloudflare-warp = {
  serviceConfig = {
    BindReadOnlyPaths = ["${lib.getExe pkgs.nftables}:/usr/sbin/nft"];
  };
};
```
