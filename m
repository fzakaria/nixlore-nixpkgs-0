From: "applejag" <applejag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Wed, 13 Aug 2025 11:27:49 +0000
Message-ID: <433199.rc2273071255@nixpkgs.nixlore.dev>
In-Reply-To: <433199.rc2272921250@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.rc2272921250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2273071255
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
> @@ -0,0 +1,51 @@
> [...]
> +    patchShebangs $out/${finalAttrs.pname}/plugin.complete
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    platforms = lib.platforms.all;
> +    mainProgram = "schema";

It is more conventional to use `/bin`, but the path must match what's written in the `plugin.yaml`: https://github.com/losisin/helm-values-schema-json/blob/340f6cf3c7b3e7e5206d1d8183cc40c8ec0cf918/plugin.yaml#L6-L13

Most plugins specify `bin` dir in their command, such as helm-diff here: https://github.com/databus23/helm-diff/blob/af5a97ed82f0d88e4014de44ac5fc9412ef6a354/plugin.yaml#L8

But losisin/helm-values-schema-json does not specify that
