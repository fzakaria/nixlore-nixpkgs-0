From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qca-swiss-army-knife: init at 0-unstable-2026-11-26
Date: Tue, 01 Dec 2026 22:56:44 +0000
Message-ID: <596081.rc4762211605@nixpkgs.nixlore.dev>
In-Reply-To: <596081.patch.b31512c13a78@nixpkgs.nixlore.dev>
References: <596081@nixpkgs.nixlore.dev> <596081.patch.b31512c13a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596081#discussion_r4762211605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qc/qca-swiss-army-knife/package.nix b/pkgs/by-name/qc/qca-swiss-army-knife/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    runHook preAutoreconf
> +    (cd tools/edump && autoreconf -f -i -v)
> +    runHook postAutoreconf
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    (cd tools/edump && ./configure --prefix=$out CFLAGS="-std=gnu17")

and if we set sourceRoot, we can also use the standard configurePhase
