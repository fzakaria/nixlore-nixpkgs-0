From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: add `virtualisation.writableStore`
Date: Mon, 22 Jun 2026 17:13:35 +0000
Message-ID: <528685.rc3454118044@nixpkgs.nixlore.dev>
In-Reply-To: <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
References: <528685@nixpkgs.nixlore.dev> <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528685#discussion_r3454118044
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -63,6 +63,24 @@ in
> [...]
> +        writable at `/nix/store`. This lets a deployment push new paths into
> +        the running container (e.g. via `nix-copy-closure --to`) at the cost of
> +        the read-only bind's efficiency.
> +
> +        A writable overlayfs (the approach `qemu-vm.nix` uses) is not viable
> +        here: the kernel rejects an overlay upper inside the nested user
> +        namespaces of the Nix build sandbox, where these containers run.
> +      '';

Implementation detail, should not be part of user-facing documentation.
