From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Thu, 29 Jan 2026 07:50:03 +0000
Message-ID: <458083.rc2740375184@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2740375184
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,237 @@
> [...]
>      mkdir -p $out/bin
> -    cp -r dist lib share $out/
> -    cp tuxguitar.sh $out/bin/tuxguitar
> +    cat > $out/bin/tuxguitar <<EOF
> +    #!/bin/sh
> +    exec "$out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh" "\$@"
> +    EOF
> +    chmod +x $out/bin/tuxguitar

Are we sure that using `makeWrapper` here won't work? I think we may have talked about this.
