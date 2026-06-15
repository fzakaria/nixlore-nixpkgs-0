From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-unwrapped: migrate from fastfetch.minimal
Date: Mon, 15 Jun 2026 16:59:52 +0000
Message-ID: <531869.rc3415180229@nixpkgs.nixlore.dev>
In-Reply-To: <531869.patch.5bf95102a5f0@nixpkgs.nixlore.dev>
References: <531869@nixpkgs.nixlore.dev> <531869.patch.5bf95102a5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531869#discussion_r3415180229
X-GitHub-Login: Defelo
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

So, does this mean we now unconditionally depend on all these packages at build time? I guesss that's fine if they don't end up in the runtime closure, but it felt a bit counterintuitive to me at first, given that before the build time dependencies were only added when the respective feature toggles were enabled. But yeah, makes sense if you want runtime discovery support.
