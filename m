From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 15:33:51 +0000
Message-ID: <497465.rc3016699941@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3012738762@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3012738762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3016699941
X-GitHub-Login: SuperSandro2000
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

Nothing is going to change OLDPWD and using NIX_BUILD_TOP should be usually avoided at all.
