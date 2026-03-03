From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:35:27 +0000
Message-ID: <495715.rc2877483287@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877361055@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877361055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877483287
X-GitHub-Login: doronbehar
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

If you are not fluent in multiple outputs, postpone it to a different PR.
