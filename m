From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Mon, 01 Sep 2025 02:55:54 +0000
Message-ID: <438728.rc2312792861@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312792861
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/wrapper.nix b/pkgs/by-name/te/television/wrapper.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +    paths = [ television ];
> +
> +    nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +    postBuild = ''
> +      wrapProgram $out/bin/tv \
> +        --prefix PATH : "${lib.makeBinPath (f pkgs)}"

```suggestion
        --prefix PATH : "${lib.makeBinPath extraPackages}"
```
