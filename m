From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 16 Apr 2026 15:43:27 +0000
Message-ID: <509954.rc3094471252@nixpkgs.nixlore.dev>
In-Reply-To: <509954.rc3092403282@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.rc3092403282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3094471252
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/unpackerr.nix b/nixos/tests/unpackerr.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      environment.systemPackages = with pkgs; [ zip ];
> +
> +      systemd.tmpfiles.rules = [
> +        "d /srv/unpackerr 0775 unpackerr users -"
> +      ];

I'd say many tests use rules, but I wrote it with settings already, so doesn't matter
