From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 02:39:56 +0000
Message-ID: <438728.rc2312193182@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312193182
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/wrapper.nix b/pkgs/by-name/te/television/wrapper.nix
> @@ -0,0 +1,29 @@
> [...]
> +    nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +    postBuild = ''
> +      mv "$out/bin" "$out/share"
> +
> +      mkdir -p "$out/bin"
> +      makeWrapper ${lib.getExe television} $out/bin/tv \
> +        --prefix PATH : "$out/share"

```suggestion
      wrapProgram $out/bin/tv \
        --prefix PATH : "${lib.makeBinaryPath (f pkgs)}"
```
And we can simplify this whole step a fair bit
