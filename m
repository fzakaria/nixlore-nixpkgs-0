From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Tue, 24 Mar 2026 09:39:30 +0000
Message-ID: <502650.rc2980257222@nixpkgs.nixlore.dev>
In-Reply-To: <502650.patch.6c0eb16a329a@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev> <502650.patch.6c0eb16a329a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r2980257222
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
> @@ -2,37 +2,93 @@
> [...]
> +      inherit pnpm;
> +      sourceRoot = "${finalAttrs.src.name}/${ui.pnpmRoot}";
> +      fetcherVersion = 3;
> +      hash = "sha256-fgqNaFQ4+uJxXzDJJq+D0+EFaLaYR+WUzi5kGq5ezjs=";
> +    };
> +
> +    postUnpack = ''
> +      cp -r ${ui}/${ui.distRoot} /build/source/web/

Same here regarding `finalAttrs.finalPackage.passthru.ui`.
