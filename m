From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: fix plugin.yaml for 1.1.0 platformCommand
Date: Mon, 22 Jun 2026 09:21:55 +0000
Message-ID: <527250.rc3451082335@nixpkgs.nixlore.dev>
In-Reply-To: <527250.patch.15d1ca216885@nixpkgs.nixlore.dev>
References: <527250@nixpkgs.nixlore.dev> <527250.patch.15d1ca216885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527250#discussion_r3451082335
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
> @@ -22,9 +22,13 @@ buildGoModule {
> [...]
>    vendorHash = "sha256-LZOvss6wiZZi5USuXfivqtt69dTKzEmm7lM2LUDACfY=";
>  
> -  # NOTE: Remove the install and upgrade hooks.
> +  nativeBuildInputs = [ yq-go ];
> +
>    postPatch = ''
> -    sed -i '/^hooks:/,+2 d' plugin.yaml
> +    # 1.1.0 switched from a single `command` to `platformCommand`/`platformHooks`

This is not _exactly_ correct: 1.0.3 also used `platformCommand` (with a single entry for all Unix flavors). I'd suggest to avoid referring to a particular version or prior state, and instead explain why we need this change: we do not create platform specific executables in the same derivation and use the same executable name for all platforms.
