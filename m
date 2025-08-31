From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 21:16:11 +0000
Message-ID: <438728.rc2312631064@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2312193182@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2312193182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312631064
X-GitHub-Login: RossSmyth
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

Good idea.
