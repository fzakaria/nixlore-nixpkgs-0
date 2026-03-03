From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:32:56 +0000
Message-ID: <495715.rc2877472107@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877361055@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877361055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877472107
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiri/package.nix b/pkgs/by-name/am/amiri/package.nix
> @@ -13,13 +14,13 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      runHook preInstall
>  
> -    mkdir -p $out/share/fonts/truetype
> -    mv *.ttf $out/share/fonts/truetype/
> -    mkdir -p $out/share/doc/${pname}-${version}
> -    mv {*.html,*.txt,*.md} $out/share/doc/${pname}-${version}/
> +    install -Dm644 {*.html,*.txt,*.md} \
> +      --target-directory=$out/share/doc/${pname}-${version}

Is `$doc` always preferred over `$out/share/doc`?
