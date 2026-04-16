From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 16 Apr 2026 18:15:55 +0000
Message-ID: <509954.rc3095406749@nixpkgs.nixlore.dev>
In-Reply-To: <509954.rc3092403282@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.rc3092403282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3095406749
X-GitHub-Login: ambroisie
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

Many tests were written before `settings`, but now that it exists let's avoid `rules` :-)
