From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-unwrapped: migrate from fastfetch.minimal
Date: Mon, 15 Jun 2026 17:55:56 +0000
Message-ID: <531869.rc3415489768@nixpkgs.nixlore.dev>
In-Reply-To: <531869.rc3415180229@nixpkgs.nixlore.dev>
References: <531869@nixpkgs.nixlore.dev> <531869.rc3415180229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531869#discussion_r3415489768
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    sqlite
> +    yyjson
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    dbus
> +    dconf
> +    ddcutil
> +    enlightenment.efl

Yeah, the idea is that we compile with support for everything, but closure stays small for the delivered binary. The consumer can wrap and provide the runtime dependencies that they want and won't require rebuilding the actual underlying package itself, just wrap it with whatever deps you need.
