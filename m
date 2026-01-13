From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025 -> 2025-1
Date: Tue, 13 Jan 2026 01:22:16 +0000
Message-ID: <474227.rc2684470865@nixpkgs.nixlore.dev>
In-Reply-To: <474227.rc2683305998@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev> <474227.rc2683305998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227#discussion_r2684470865
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -21,13 +22,39 @@
> [...]
> +      "--enable-intinf-as-int"
> +      "--with-gmp"
> +      "--disable-shared"
> +    ];
> +    buildFlags = [ "compiler" ];
> +  };
> +
> +  vampire' = (vampire.override { stdenv = gcc14Stdenv; }).overrideAttrs (_: {

From my understanding, we try to mirror Isabelle's binaries as much as possible, which bundle specific versions of tools that are known to work. In this case, the version of vampire we use is a specific variant not in the normal release path, it is vampire 4.8 with higher order logic support added. This support might have been merged into later releases, but given the isabelle team haven't verified this, or that these later releases work with the isabelle environment at runtime, it's better to match what isabelle expects. Hopefully @jvanbruegge can add a comment reflecting this, and the other overrides we use?
