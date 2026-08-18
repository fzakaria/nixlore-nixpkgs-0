From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perses: 0.53.1 -> 0.54.0
Date: Tue, 18 Aug 2026 14:05:42 +0000
Message-ID: <552704.rc3804798344@nixpkgs.nixlore.dev>
In-Reply-To: <552704.patch.6cdd063a17d5@nixpkgs.nixlore.dev>
References: <552704@nixpkgs.nixlore.dev> <552704.patch.6cdd063a17d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552704#discussion_r3804798344
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perses/package.nix b/pkgs/by-name/pe/perses/package.nix
> @@ -86,6 +86,11 @@ buildGoModule (finalAttrs: {
>    '';
>  
>    preBuild = ''
> +    # Since @rspack/cli 2.x the CLI shim is installed in the workspace-level
> +    # node_modules (ui/app/node_modules), which npmConfigHook's shebang
> +    # patching (scoped to ui/node_modules) does not cover.

This is fine for now, but I'm wondering if the modules in `perses/shared` need patching, too?
