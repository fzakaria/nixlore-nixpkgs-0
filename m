From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkermit: init at 2.01
Date: Mon, 05 Jan 2026 05:06:46 +0000
Message-ID: <477027.rc2660298600@nixpkgs.nixlore.dev>
In-Reply-To: <477027.rc2660237868@nixpkgs.nixlore.dev>
References: <477027@nixpkgs.nixlore.dev> <477027.rc2660237868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477027#discussion_r2660298600
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gkermit/package.nix b/pkgs/by-name/gk/gkermit/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    ./gwart gproto.w gproto.c
> +    ${lib.getExe stdenv.cc} -DPOSIX -DNEEDUNISTD -o gkermit \
> +      gproto.c gkermit.c gunixio.c gcmdline.c
> +  '';
> +
> +  installPhase = ''
> +    install -Dm555 gkermit -t $out/bin
> +  '';

Is there a more succinct spelling that just replaces the core of the `installPhase` without needing the repetition of the `runHook {pre,post}Install` framing?
