From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Sun, 10 May 2026 11:34:31 +0000
Message-ID: <514080.rc3214778738@nixpkgs.nixlore.dev>
In-Reply-To: <514080.rc3214385878@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.rc3214385878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3214778738
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -111,14 +111,36 @@ rec {
> [...]
> +      let
> +        getDeprecatedPhase =
> +          warnVerNo: n: alt:
> +          let
> +            handle =
> +              if lib.oldestSupportedReleaseIsAtLeast 2611 then
> +                throw
> +              else if lib.oldestSupportedReleaseIsAtLeast 2605 then

> Shouldn't the `2611` and `2605` be `warnVerNo`?

Ah, yes.

> Also, maybe it is a bit too ambitious to generalize this deprecation case like this, I'm not sure.

Probably. Let's simplify it a bit, and generalize in the future if need be.
