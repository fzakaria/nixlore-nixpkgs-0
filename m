From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 16:02:15 +0000
Message-ID: <442066.rc2366290041@nixpkgs.nixlore.dev>
In-Reply-To: <442066.rc2366276118@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.rc2366276118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366290041
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -290,31 +290,116 @@ in
> [...]
> +            linux_ham = {
> +              type = "alias";
> +              release = "25.11";
> +              reason = "in favour of the standard kernel packages";
> +            };
> +          };
> +        in
> +        (lib.mapAttrs (lib.makeAlias kernels) aliases) // { _isAlias = name: aliases ? ${name}; }

Yes, I am not happy with this, yet, either. I added this to have a look at how this would look like... but yeah, don't like it, yet.

My current idea would be: These kinds of aliases don't need to support non by-name structures at all. Let's implement them with by-name in mind, and then work on migrating everything to by-name. This renders this case void.
