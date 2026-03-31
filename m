From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 08:37:16 +0000
Message-ID: <497465.rc3014376701@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3014376701
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +    chmod -R u+rwX node_modules
> +    patchShebangs node_modules
> +
> +    # Compile node-pty's native addon from the vendored bun store.
> +    cd node_modules/.bun/node-pty@*/node_modules/node-pty
> +    node-gyp rebuild
> +    node scripts/post-install.js
> +    cd "$NIX_BUILD_TOP/$sourceRoot"

Isn't `sourceRoot` already the absolute path to the root of the source code?  I'm not sure why `NIX_BUILD_TOP` is needed here.
