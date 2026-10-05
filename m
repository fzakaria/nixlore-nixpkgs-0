From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Mon, 05 Oct 2026 12:36:05 +0000
Message-ID: <568656.rc4184031224@nixpkgs.nixlore.dev>
In-Reply-To: <568656.rc4173851756@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.rc4173851756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4184031224
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Serverless peer-to-peer terminal sharing with tmate-like semantics";
> +    homepage = "https://comrade.makrotopia.org/";
> +    license = lib.licenses.agpl3Plus;
> +    platforms = lib.platforms.unix;

> I'm not going to maintain support for non-unix systems, so unless there is another maintainer that wants to sign on to do that, then it is true for now.

But practiaclly speaking you won't need to setup Nix on a non-unix system, this package won't even evaluate on non-linux due to the `libdht` gate. This `meta.platforms` entry simply states what is officially supposed to work - if we will find out problems in one of the upstream-supported platforms we can set a conditional `meta.broken` attribute.
