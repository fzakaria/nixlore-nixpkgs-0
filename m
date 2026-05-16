From: "hetraeus" <hetraeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morphe-cli: init at 1.9.0
Date: Sat, 16 May 2026 15:29:47 +0000
Message-ID: <486632.rc3253014668@nixpkgs.nixlore.dev>
In-Reply-To: <486632.rc3251754588@nixpkgs.nixlore.dev>
References: <486632@nixpkgs.nixlore.dev> <486632.rc3251754588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486632#discussion_r3253014668
X-GitHub-Login: hetraeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-cli/package.nix b/pkgs/by-name/mo/morphe-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$prefix/bin" "$out/share/doc/${finalAttr.pname}"
> +
> +    makeWrapper ${jre}/bin/java $out/bin/morphe-cli \
> +      --add-flags "-jar $src" \

Copied with:
`    install -Dm644 "$src" $out/share/morphe-cli.jar`
is it ok?
