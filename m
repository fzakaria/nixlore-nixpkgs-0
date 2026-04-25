From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: improve webroot handling
Date: Sat, 25 Apr 2026 11:33:08 +0000
Message-ID: <510615.rc3141880122@nixpkgs.nixlore.dev>
In-Reply-To: <510615.patch.d25d63903113@nixpkgs.nixlore.dev>
References: <510615@nixpkgs.nixlore.dev> <510615.patch.d25d63903113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510615#discussion_r3141880122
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

If setting the group of the cert to nginx is not correct for your use case, then you would just set the `securirty.acme.certs.<name>.group` option to whatever you prefer (lib.mkForce if you have to). Hard-coding the group to acme is not something we would want to do. Also, changing the ownership of all the directories preceding .well-known/acme-challenge would likely have undesirable consequences for some users.
