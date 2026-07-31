From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookorbit: init at 2.8.1, nixos/bookorbit: init module
Date: Fri, 31 Jul 2026 19:18:51 +0000
Message-ID: <531375.rc3692838026@nixpkgs.nixlore.dev>
In-Reply-To: <531375.rc3692750938@nixpkgs.nixlore.dev>
References: <531375@nixpkgs.nixlore.dev> <531375.rc3692750938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531375#discussion_r3692838026
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookorbit.nix b/nixos/modules/services/web-apps/bookorbit.nix
> @@ -0,0 +1,249 @@
> [...]
> +      default = false;
> +      description = "Open the appropriate ports in the firewall for BookOrbit.";
> +    };
> +
> +    bookPath = mkOption {
> +      type = types.path;
> +      description = "Path where books are stored.";
> +    };

Yes, I think I might even remove it. At first I added it because I had `ProtectSystem = "full";` with a `BindPaths = bookPath;`. But after using BookOrbit a bit I saw that you couldn't restrict it to this path so when creating a library it's not clear that you must use this path or it'll fail because everything is read-only. So I relaxed `ProtectSystem`, `bookPath` stayed but it's not really relevant anymore.
