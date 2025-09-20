From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 13:24:54 +0000
Message-ID: <444603.rc2365629514@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.df7054275532@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.df7054275532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2365629514
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +        fetchSubmodules = true;
> +      };
> +
> +      # some linphone packages have custom find modules
> +      # for libraries which conflict with Nix' functionality
> +      preConfigure =
> +        (builtins.concatStringsSep "\n" (map (e: "rm cmake/Find${e}.cmake || true") removeFindModules))
> +        + (lib.optionalString (args ? preConfigure) args.preConfigure);

I'd just write this out. The only derivation which passes something here is `rm -f cmake/FindJSON_CPP.cmake` and that would be clearer as a preConfigure in that derivation.
