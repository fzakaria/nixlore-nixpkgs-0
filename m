From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: build from source, 1.21.1 -> 1.22.0
Date: Sun, 17 May 2026 00:21:33 +0000
Message-ID: <521117.rc3253780170@nixpkgs.nixlore.dev>
In-Reply-To: <521117.patch.a24a4dcc9789@nixpkgs.nixlore.dev>
References: <521117@nixpkgs.nixlore.dev> <521117.patch.a24a4dcc9789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521117#discussion_r3253780170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailspring/mailsync.nix b/pkgs/by-name/ma/mailspring/mailsync.nix
> @@ -0,0 +1,93 @@
> [...]
> +  sqlite,
> +  xz,
> +  zlib,
> +}:
> +let
> +  # libetpan and mailcore2 have both been modified from their upstream sources, so we must provide the vendored derivations
> +  # See: https://github.com/Foundry376/Mailspring/blob/master/mailsync/Vendor/README.md
> +  mailspring-libetpan = callPackage ./libetpan.nix { inherit src version; };

We already imported that once. Can we somehow dedupe that?
