From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Tue, 25 Aug 2026 22:25:28 +0000
Message-ID: <555011.rc3857987922@nixpkgs.nixlore.dev>
In-Reply-To: <555011.rc3847641610@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev> <555011.rc3847641610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#discussion_r3857987922
X-GitHub-Login: deadbaed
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

The wanted outcome is to completely remove the lines matching the regexes, is that possible with substituteInPlace?

Judging by the documentation it's only to search and replace text (and optionally variables).
