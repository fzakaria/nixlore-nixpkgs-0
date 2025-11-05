From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 11:12:13 +0000
Message-ID: <458083.rc2494022264@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2493205049@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2493205049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2494022264
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,262 @@
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    # Linux: Install traditional layout
> +    TUXGUITAR_DIR=$(ls -d target/tuxguitar-* | head -n 1)
>      mkdir -p $out/bin
> -    cp -r dist lib share $out/
> -    cp tuxguitar.sh $out/bin/tuxguitar
> +    cp -r $TUXGUITAR_DIR/dist $out/

> Hmm I tried something else and it launched for me. Please see my last force push.

The dist folder might not be necessary for launching but for later stages

the upstream launcher script add dist to CLASSPATH. the dist folder contains .cfg files and I found some code referencing those files
