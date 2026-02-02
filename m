From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20250703 -> 2025.20260202
Date: Mon, 02 Feb 2026 17:36:21 +0000
Message-ID: <479358.rc2755500101@nixpkgs.nixlore.dev>
In-Reply-To: <479358.patch.5851fddc7f0b@nixpkgs.nixlore.dev>
References: <479358@nixpkgs.nixlore.dev> <479358.patch.5851fddc7f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479358#discussion_r2755500101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -142,17 +146,18 @@ let
> [...]
>        {
>          inherit tlpdbxz;
>          tl2nix = ./tl2nix.sed;
> +        nixfmt = lib.getExe nixfmt;
>        }
>        ''
> -        xzcat "$tlpdbxz" | sed -rn -f "$tl2nix" | uniq | ${lib.getExe nixfmt} > "$out"
> +        xzcat "$tlpdbxz" | sed -rn -f "$tl2nix" | uniq | "$nixfmt" > "$out"

```suggestion
        xzcat "$tlpdbxz" | sed -rn -f "$tl2nix" | uniq | nixfmt > "$out"
```
