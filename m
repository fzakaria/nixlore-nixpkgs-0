From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: build with webui
Date: Mon, 02 Mar 2026 17:04:30 +0000
Message-ID: <487449.rc2873590974@nixpkgs.nixlore.dev>
In-Reply-To: <487449.patch.8c76463804da@nixpkgs.nixlore.dev>
References: <487449@nixpkgs.nixlore.dev> <487449.patch.8c76463804da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487449#discussion_r2873590974
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kluctl/package.nix b/pkgs/by-name/kl/kluctl/package.nix
> @@ -44,6 +45,31 @@ buildGoModule (finalAttrs: {
> [...]
>  
> +  preBuild =
> +    let
> +      webui = buildNpmPackage {
> +        pname = "kluctl-webui";
> +        version = finalAttrs.version;
> +
> +        src = finalAttrs.src;

```suggestion
        inherit (finalAttrs) version src;
```
