From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: fix plugin.yaml for 1.1.0 platformCommand
Date: Mon, 22 Jun 2026 08:58:46 +0000
Message-ID: <527250.rc3450943182@nixpkgs.nixlore.dev>
In-Reply-To: <527250.rc3450876357@nixpkgs.nixlore.dev>
References: <527250@nixpkgs.nixlore.dev> <527250.rc3450876357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527250#discussion_r3450943182
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
> @@ -22,9 +22,13 @@ buildGoModule {
> [...]
> +  nativeBuildInputs = [ yq-go ];
> +
>    postPatch = ''
> -    sed -i '/^hooks:/,+2 d' plugin.yaml
> +    # 1.1.0 switched from a single `command` to `platformCommand`/`platformHooks`
> +    # pointing to pre-built platform-specific binaries.  Nixpkgs builds from
> +    # source, so replace both with a single `command` for our built binary.
> +    yq -i 'del(.platformCommand, .platformHooks) | .command = "$HELM_PLUGIN_DIR/untt"' plugin.yaml

I also have a concern about using `command` which is [deprecated](https://github.com/helm/helm/blob/8fb76d6ab555577e98e23b7500009537a471feee/pkg/plugin/plugin.go#L96) and will break for helm 4.x. I think we should stick to `platformCommand`, but replace the list with a single entry with the right name.
