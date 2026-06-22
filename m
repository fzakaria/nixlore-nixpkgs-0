From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: add `virtualisation.writableStore`
Date: Mon, 22 Jun 2026 17:11:49 +0000
Message-ID: <528685.rc3454108074@nixpkgs.nixlore.dev>
In-Reply-To: <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
References: <528685@nixpkgs.nixlore.dev> <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528685#discussion_r3454108074
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -63,6 +63,24 @@ in
> [...]
> +        If enabled, the Nix store in the container is made writable: instead
> +        of bind-mounting the host's `/nix/store` read-only, the launcher
> +        stages a per-container store directory (bind-mounting each store path
> +        in the container's boot closure into it as a real path) and binds that
> +        writable at `/nix/store`. This lets a deployment push new paths into
> +        the running container (e.g. via `nix-copy-closure --to`) at the cost of
> +        the read-only bind's efficiency.
> +

This should be made more concise, e.g., the concept of a _deployment_ is not strictly necessary to explain this.
