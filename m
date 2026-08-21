From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Fri, 21 Aug 2026 19:08:16 +0000
Message-ID: <478061.rc3832960302@nixpkgs.nixlore.dev>
In-Reply-To: <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r3832960302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -184,23 +222,21 @@ stdenv.mkDerivation rec {
> [...]
>        # Use a public document class
>        sed -i -E 's/\\documentclass\[11pt,report\]\{SANDreport\}/\\documentclass\[11pt,letterpaper\]\{scrreprt\}/' $d.tex
>        sed -i -E 's/\\usepackage\[sand\]\{optional\}/\\usepackage\[report\]\{optional\}/' $d.tex
>        sed -i -E 's/\\SANDauthor/\\author/' $d.tex
>        pushd $(dirname $d)
>        make
> -      install -t $doc/share/doc/${pname}-${version}/ $(basename $d.pdf)
> +      install -t $doc/share/doc/${finalAttrs.pname}-${finalAttrs.version}/ $(basename $d.pdf)

pname should not be used like this. Please replace it with the literal string
