From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `postgresql`: fix overrides being forgotten on `withPackages`
Date: Wed, 11 Feb 2026 19:43:48 +0000
Message-ID: <488692.rc2795151953@nixpkgs.nixlore.dev>
In-Reply-To: <488692.patch.a1c890271242@nixpkgs.nixlore.dev>
References: <488692@nixpkgs.nixlore.dev> <488692.patch.a1c890271242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488692#discussion_r2795151953
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -563,65 +563,65 @@ let
> [...]
> +        psqlSchema = lib.versions.major version;
> +
> +        withJIT =
> +          if jitSupport then
> +            finalAttrs.finalPackage.withPackages (_: [ finalAttrs.finalPackage.jit ])
> +          else
> +            null;
> +        withoutJIT = finalAttrs.finalPackage;

The old `withoutJIT = this;` line was somewhat intuitive because the fixed point is local to `passthru`, but when using `finalAttrs.finalPackage` i believe a comment is warranted so the reader doesn't waste time on investigating whether this is a logic error or not
