From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Fri, 29 May 2026 20:04:18 +0000
Message-ID: <461881.rc3326654396@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3326654396
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    It's set to true by default to avoid any piracy-related discussion.
> +*/
> +
> +# REMINDER: If you ever bump polymc to a release tag don't forget to adjust the changelog.
> +
> +assert lib.assertMsg (
> +  gamemodeSupport -> stdenv.hostPlatform.isLinux
> +) "gamemodeSupport is only available on Linux.";

We can get away with this because of `gamemodeSupport`'s default value, but these kinda strict assertions are generally discouraged.

Typically we prefer lazier assertions that get evaluated on instantiation, allowing users to inspect things like `passthru` and `meta` attrs without tripping the assertion.

I believe as of https://github.com/NixOS/nixpkgs/pull/478539, `meta.problems` is currently best practice. However, I suspect https://github.com/NixOS/nixpkgs/issues/523712 blocks using it?

I'm mainly just commenting this to raise awareness of best practices (strict vs lazy). We already have similar assertions, e.g. [in prismlauncher](https://github.com/NixOS/nixpkgs/blob/541e3213745b4b7548ec89a472a7fa93f4b34456/pkgs/by-name/pr/prismlauncher/package.nix#L46-L52) so I don't consider this feedback blocking.
