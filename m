From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden-cli: manually prune deps
Date: Sun, 01 Nov 2026 23:04:35 +0000
Message-ID: <581914.rc4437735070@nixpkgs.nixlore.dev>
In-Reply-To: <581914.patch.e2a208698fef@nixpkgs.nixlore.dev>
References: <581914@nixpkgs.nixlore.dev> <581914.patch.e2a208698fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581914#discussion_r4437735070
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -56,6 +54,9 @@ buildNpmPackage (finalAttrs: {
>      "--ignore-scripts"
>    ];
>  
> +  # We manually prune since the standard prune doesn't work for some reason

Just a nit about the comment wording: we can replace "for some reason" with the actual cause. `npmInstallHook` passes `--workspace=apps/cli`, which leaves root-level dev dependencies behind even though the root `node_modules` is copied into the output. The manual prune is fine, this would just make the reason clearer.

Something like:

```nix
# The default prune is scoped to npmWorkspace and leaves root devDependencies behind.
# Prune from the repository root before installing node_modules.
```
