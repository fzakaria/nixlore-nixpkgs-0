From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 02:03:34 +0000
Message-ID: <497465.rc3013046664@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3012738762@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3012738762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3013046664
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +    chmod -R u+rwX node_modules
> +    patchShebangs node_modules
> +
> +    # Compile node-pty's native addon from the vendored bun store.
> +    cd node_modules/.bun/node-pty@*/node_modules/node-pty
> +    node-gyp rebuild
> +    node scripts/post-install.js
> +    cd "$NIX_BUILD_TOP/$sourceRoot"

I am keeping the explicit `cd "$NIX_BUILD_TOP/$sourceRoot"` here. `cd -` depends on `OLDPWD` state and prints the previous directory, while the absolute return path is explicit and deterministic in the builder shell.
