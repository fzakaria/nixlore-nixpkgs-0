From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Wed, 13 May 2026 20:54:06 +0000
Message-ID: <453892.rc3237388657@nixpkgs.nixlore.dev>
In-Reply-To: <453892.patch.8ea8d55e476e@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev> <453892.patch.8ea8d55e476e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#discussion_r3237388657
X-GitHub-Login: SuperSandro2000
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

```suggestion
  # Permit loopback networking inside the darwin Nix sandbox so unplugin-macros can run during the build
```
This is really, really common to do
