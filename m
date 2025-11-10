From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anvil-editor: 0.6 -> 0.6.3
Date: Mon, 10 Nov 2025 08:17:37 +0000
Message-ID: <459984.rc2509224630@nixpkgs.nixlore.dev>
In-Reply-To: <459984.rc2509212300@nixpkgs.nixlore.dev>
References: <459984@nixpkgs.nixlore.dev> <459984.rc2509212300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459984#discussion_r2509224630
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anvil-editor/package.nix b/pkgs/by-name/an/anvil-editor/package.nix
> @@ -12,29 +12,36 @@
> [...]
> +    vendorHash = "sha256-q/PunSBe+gWTWyf8rjfikK56rP2PeZqpuiFG9HIVMTk=";
> +    modRoot = "anvil/extras";
> +    # Include dependency on anvil api
> +    postPatch = ''
> +      pushd anvil/extras
> +      cp -r ${finalAttrs.src}/anvil/api/go/anvil ./_anvil_api
> +      echo "replace github.com/jeffwilliams/anvil/api/go/anvil => ./_anvil_api" >> go.mod
> +      go mod edit -require=github.com/jeffwilliams/anvil/api/go/anvil@v0.0.0

Their go code requires this module in another path. They have a custom build script but with a lot of compiler args baked in so I didn't bother with that.
