From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Mon, 13 Jul 2026 11:52:28 +0000
Message-ID: <541027.rc3570391108@nixpkgs.nixlore.dev>
In-Reply-To: <541027.patch.be9a23a3b2db@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.patch.be9a23a3b2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3570391108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
> @@ -73,8 +75,10 @@ buildGoModule (finalAttrs: {
> [...]
>  
> -    # copy for go:embed in internal/server/ui_embed.go
> -    cp -r ${finalAttrs.passthru.ui}/ui_dist internal/server/
> +    ${lib.optionalString withUi ''
> +      # copy for go:embed in internal/server/ui_embed.go
> +      cp -r ${finalAttrs.passthru.ui}/ui_dist internal/server/
> +    ''}
>    '';

```suggestion
  '' = lib.optionalString withUi ''
    # copy for go:embed in internal/server/ui_embed.go
    cp -r ${finalAttrs.passthru.ui}/ui_dist internal/server/
  '';
```
