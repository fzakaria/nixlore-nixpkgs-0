From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: fix plugin.yaml for 1.1.0 platformCommand
Date: Mon, 22 Jun 2026 08:46:45 +0000
Message-ID: <527250.rc3450876357@nixpkgs.nixlore.dev>
In-Reply-To: <527250.patch.15d1ca216885@nixpkgs.nixlore.dev>
References: <527250@nixpkgs.nixlore.dev> <527250.patch.15d1ca216885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527250#discussion_r3450876357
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

One of the reasons why this was missed was because `sed -i` doesn't fail when nothing is replaced. Neither `yq -i` does, so we are still prone to fail as upstream modifies their `plugin.yaml`.

Considering this, do you think we could have this patch as an actual patch file applied through `patches =` attribute?
