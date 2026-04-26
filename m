From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: improve webroot handling
Date: Sun, 26 Apr 2026 13:44:38 +0000
Message-ID: <510615.rc3143567598@nixpkgs.nixlore.dev>
In-Reply-To: <510615.rc3141880122@nixpkgs.nixlore.dev>
References: <510615@nixpkgs.nixlore.dev> <510615.rc3141880122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510615#discussion_r3143567598
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -1281,6 +1269,21 @@ in
> [...]
> +            dir
> +            (dir + "/.well-known")
> +            (dir + "/.well-known/acme-challenge")
> +          ]) webroots)
> +          (dir: {
> +            "d" = {
> +              inherit user;
> +              group = "acme";

The right solution would still be group-based.

- Add the nginx user to the acme group, or create a new group if you are concerned about access to other certs.
- Set the cert's group to the chosen group

This will get you r/w for both acme and the nginx user.

Another option that would be a considerably simpler change would be to set the acme-challenge directory to world-readable. I don't see any security concerns with that.
