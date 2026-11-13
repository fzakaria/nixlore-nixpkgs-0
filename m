From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: set greeter user home to a writable state dir
Date: Fri, 13 Nov 2026 23:27:58 +0000
Message-ID: <531211.rc4569824875@nixpkgs.nixlore.dev>
In-Reply-To: <531211.patch.8a0717bb0664@nixpkgs.nixlore.dev>
References: <531211@nixpkgs.nixlore.dev> <531211.patch.8a0717bb0664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531211#discussion_r4569824875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
> @@ -147,6 +153,25 @@ in
> [...]
> +      {
> +        assertion = user != { };
> +        message = "regreet: user ${userName} does not exist. Please create it before referencing it.";
> +      }
> +    ];
> +
> +    warnings = lib.optional ((user ? home) && (user.home == "/var/empty")) ''
> +      regreet: the home directory for user ${userName} is set to an immutable path.

We know that /var/empty is immutable, but there are surely more directories that are immutable and that we do not know about.
