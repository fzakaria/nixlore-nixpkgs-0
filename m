From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Mon, 05 Oct 2026 17:19:01 +0000
Message-ID: <533027.rc4186764514@nixpkgs.nixlore.dev>
In-Reply-To: <533027.patch.bb8b5148f12c@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.patch.bb8b5148f12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r4186764514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncro/package.nix b/pkgs/by-name/nc/ncro/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  // lib.optionalAttrs hasWild {
> +    RUSTFLAGS = "-Clinker=${clang}/bin/clang -Clink-arg=--ld-path=wild";
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/manic-systems/ncro";
> +    description = "Lightweight HTTP proxy, optimized for Nix binary cache routing";
> +    changelog = "https://github.com/manic-systems/ncro/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/manic-systems/ncro/releases/tag/${finalAttrs.src.tag}";
```
