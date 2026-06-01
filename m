From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Mon, 01 Jun 2026 20:41:11 +0000
Message-ID: <514080.rc3337050011@nixpkgs.nixlore.dev>
In-Reply-To: <514080.rc3227002875@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.rc3227002875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3337050011
X-GitHub-Login: ShamrockLee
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

Still, that would make it harder to discover, and we'll lose the `pos` information.
