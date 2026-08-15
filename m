From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutter: apply patch to fix HDR with 50.4
Date: Sat, 15 Aug 2026 11:40:32 +0000
Message-ID: <552942.rc3789285310@nixpkgs.nixlore.dev>
In-Reply-To: <552942.patch.0638e1cb05cf@nixpkgs.nixlore.dev>
References: <552942@nixpkgs.nixlore.dev> <552942.patch.0638e1cb05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552942#discussion_r3789285310
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
> @@ -184,6 +184,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ]))
>    ];
>  
> +  patches = [ ./revert-hdr-metadata.patch ];

Can we fetchpatch with `revert = true` instead? https://nixos.org/manual/nixpkgs/stable/#fetchpatch

That'd be preferable as per `pkgs/README.md`.

(Note: Reviewing from phone, will review and test properly ASAP.)
