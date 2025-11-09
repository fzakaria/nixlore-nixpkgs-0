From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cen64: 0-unstable-2023-05-29 -> 0.3-unstable-2025-10-24
Date: Sun, 09 Nov 2025 20:55:28 +0000
Message-ID: <459554.rc2508320366@nixpkgs.nixlore.dev>
In-Reply-To: <459554.patch.8811aee7dbc6@nixpkgs.nixlore.dev>
References: <459554@nixpkgs.nixlore.dev> <459554.patch.8811aee7dbc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459554#discussion_r2508320366
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cen64/package.nix b/pkgs/by-name/ce/cen64/package.nix
> @@ -1,53 +1,56 @@
> [...]
> +    install -D ${finalAttrs.meta.mainProgram} \
> +      --target-directory=$out/bin
> +
>      runHook postInstall
>    '';
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```

If you want nix-update-script to use the latest commit as the update instead of failing because it can't find a tag.
