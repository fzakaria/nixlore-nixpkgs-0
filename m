From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Mon, 24 Aug 2026 21:32:11 +0000
Message-ID: <555011.rc3847641610@nixpkgs.nixlore.dev>
In-Reply-To: <555011.patch.25e71db801c5@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev> <555011.patch.25e71db801c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#discussion_r3847641610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/generic.nix b/pkgs/by-name/op/opencloud/generic.nix
> @@ -0,0 +1,248 @@
> [...]
> +      --replace-fail 'node-generate-prod: assets' 'node-generate-prod:'
> +    # tries to download something web assets ..
> +    substituteInPlace services/web/Makefile \
> +      --replace-fail 'node-generate-prod: download-assets' 'node-generate-prod:'
> +
> +    # tries to build some random binaries off the internet and
> +    # no need to build protobuf bindings anyway, as they are in-repo already
> +    sed -i -e '/\$(BINGO) get/d' -e '/\$(BUF) generate/d' .make/protobuf.mk

Can we use substituteInPlace here?
