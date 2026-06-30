From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 16:57:46 +0000
Message-ID: <537075.rc3500492398@nixpkgs.nixlore.dev>
In-Reply-To: <537075.patch.0a7001f10724@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev> <537075.patch.0a7001f10724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#discussion_r3500492398
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -597,10 +597,28 @@ with pkgs;
> [...]
> +              m4 = m4.override { inherit fetchurl; };
> +            in
> +            let
> +              autoconf = autoconf.override { inherit fetchurl m4; };
> +            in
> +            let
> +              automake = automake.override { inherit autoconf fetchurl; };
> +            in

why 4 `let in`s? Could be one.
