From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 17:23:16 +0000
Message-ID: <537075.rc3500641922@nixpkgs.nixlore.dev>
In-Reply-To: <537075.rc3500492398@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev> <537075.rc3500492398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#discussion_r3500641922
X-GitHub-Login: l0b0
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

I was just trying to separate things to make sure I wasn't running into precedence issues, since I'm still running into infinite loops. But I'll get rid of them, as they don't seem to help any.
