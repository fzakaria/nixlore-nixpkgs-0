From: "control-o" <control-o@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix guile hoot binary
Date: Thu, 26 Mar 2026 21:09:35 +0000
Message-ID: <502871.rc2997682618@nixpkgs.nixlore.dev>
In-Reply-To: <502871.rc2996034246@nixpkgs.nixlore.dev>
References: <502871@nixpkgs.nixlore.dev> <502871.rc2996034246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502871#discussion_r2997682618
X-GitHub-Login: control-o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
> @@ -20,12 +25,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      go = map (x: "${x}/lib/guile/${guile-version}/site-ccache") libs;
> +    in
> +    ''
> +      cp ./repl/repl.js $out/share/guile-hoot/0.8.0/repl/repl.js
> +      wrapProgram $out/bin/hoot \
> +        --prefix GUILE_LOAD_PATH : ${lib.concatStringsSep ":" scm} \
> +        --prefix GUILE_LOAD_COMPILED_PATH : ${lib.concatStringsSep ":" go}
> +    '';

thank you for the neat suggestion!
