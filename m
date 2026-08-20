From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perses: 0.53.1 -> 0.54.0
Date: Thu, 20 Aug 2026 11:45:52 +0000
Message-ID: <552704.rc3821212825@nixpkgs.nixlore.dev>
In-Reply-To: <552704.rc3804798344@nixpkgs.nixlore.dev>
References: <552704@nixpkgs.nixlore.dev> <552704.rc3804798344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552704#discussion_r3821212825
X-GitHub-Login: byteflavour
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

Checked this — `patchShebangs "$npmRoot"` already runs recursively over the whole `ui/` tree (that's exactly why it caught the `@rspack/cli` shim nested under `ui/app/node_modules` rather than the top-level `ui/node_modules` that `npmConfigHook` covers), so any binary landing anywhere under `ui/` from a `perses/shared`-sourced package would already be patched by this same call.

Also checked whether there's currently anything to patch there in the first place: none of the `perses/shared`-published packages we now depend on (`@perses-dev/plugin-system`, `-dashboards`, `-explore`, `-components`, `-spec`, `-client`) declare a `bin` field on npm, so there's no known shebang shim coming from that side today.

Happy to revisit if a future `perses/shared` release adds one — but I don't think a separate/narrower patch is needed for that case right now.
