From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Tue, 12 May 2026 14:00:30 +0000
Message-ID: <514080.rc3227002875@nixpkgs.nixlore.dev>
In-Reply-To: <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3227002875
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -111,14 +111,36 @@ rec {
> [...]
> +                lib.warn
> +              else
> +                message: val: val;
> +            pos = lib.unsafeGetAttrPos n finalAttrs;
> +          in
> +          lib.optionalString (finalAttrs ? ${n} && finalAttrs.${n} != "" && finalAttrs.${n} != null) (
> +            handle ''
> +              writeTextFile: ${name}: Deprecated ${n} found at ${pos.file}:${toString pos.line}

You know, it might not be a bad idea to put this warning message in the build log - just like we had with `substituteInPlace --replace{,--{fail,warn}}` etc.
