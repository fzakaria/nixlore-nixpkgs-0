From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-rs: init at 0-unstable-2025-10-09
Date: Sat, 21 Feb 2026 12:12:17 +0000
Message-ID: <491595.rc2836132317@nixpkgs.nixlore.dev>
In-Reply-To: <491595.patch.e2607465548e@nixpkgs.nixlore.dev>
References: <491595@nixpkgs.nixlore.dev> <491595.patch.e2607465548e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491595#discussion_r2836132317
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weechat-matrix-rs/package.nix b/pkgs/by-name/we/weechat-matrix-rs/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    tests = {
> +      load-plugin =
> +        runCommand "${finalAttrs.pname}-test-load"
> +          {
> +            nativeBuildInputs = [ weechat ];
> +          }
> +          ''
> +            TMP_DIR=$(mktemp -d) weechat -t -d "$HOME" \

You probably want

```suggestion
            weechat -t -d "$(mktemp -d)" \
```
