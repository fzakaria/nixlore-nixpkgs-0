From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: init at 1.0.143
Date: Mon, 08 Jun 2026 16:42:51 +0000
Message-ID: <524065.rc3374889014@nixpkgs.nixlore.dev>
In-Reply-To: <524065.patch.a4702f0b5a03@nixpkgs.nixlore.dev>
References: <524065@nixpkgs.nixlore.dev> <524065.patch.a4702f0b5a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524065#discussion_r3374889014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # Use bun as the runtime so globalThis.Bun is set at startup, which causes
> +    # db-base.js to use bun:sqlite instead of better-sqlite3 (unavailable in
> +    # nixpkgs). The server.bundle.mjs shebang says "node" but we override here.
> +    # Prepend bun to PATH so the server's runtime detection finds it and avoids
> +    # printing a spurious "Install Bun" performance tip.
> +    makeWrapper ${bun}/bin/bun $out/bin/context-mode \
> +      --add-flags "$out/lib/context-mode/server.bundle.mjs" \
> +      --prefix PATH : ${bun}/bin

```suggestion
      --prefix PATH : ${lib.makeBinPath [ bun ]}
```
