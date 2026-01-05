From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkermit: init at 2.01
Date: Mon, 05 Jan 2026 05:26:05 +0000
Message-ID: <477027.rc2660323371@nixpkgs.nixlore.dev>
In-Reply-To: <477027.rc2660237868@nixpkgs.nixlore.dev>
References: <477027@nixpkgs.nixlore.dev> <477027.rc2660237868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477027#discussion_r2660323371
X-GitHub-Login: pancaek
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

not really, sometimes people will set eg. only postInstall, but then it makes things a bit confusing if anyone wants to do their own overrides. there's been a couple talks around this kind of thing, but as of right now I don't think any of the proposals about changing how runHook works have gone particularly far.
