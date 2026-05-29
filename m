From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Fri, 29 May 2026 21:21:53 +0000
Message-ID: <453892.rc3326977988@nixpkgs.nixlore.dev>
In-Reply-To: <453892.rc3237388657@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev> <453892.rc3237388657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#discussion_r3326977988
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  # }` imports (notably in apps/ccusage/src/_pricing-fetcher.ts) by
> +  # spinning up a vite dev server via createServer(). vite defaults
> +  # `server.host` to `'localhost'`, and the darwin sandbox sees
> +  # neither /etc/hosts nor mDNSResponder, so the bind step throws
> +  # `getaddrinfo ENOTFOUND localhost` and rolldown aborts the build
> +  # before any macro body runs.
> +  #
> +  # Allowing loopback lets vite bind and the macro body runs.

Applied. I hadn't realized this is such a common pattern; good to know, and thanks.
