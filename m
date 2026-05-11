From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Mon, 11 May 2026 06:56:17 +0000
Message-ID: <514080.rc3216854227@nixpkgs.nixlore.dev>
In-Reply-To: <514080.rc3214376952@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.rc3214376952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3216854227
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -111,14 +111,36 @@ rec {
> [...]
> +          let
> +            handle =
> +              if lib.oldestSupportedReleaseIsAtLeast 2611 then
> +                throw
> +              else if lib.oldestSupportedReleaseIsAtLeast 2605 then
> +                lib.warn
> +              else
> +                message: lib.id;

> This is to align it with `lib.warn` and `throw`. It should drop the message and return the second argument.

Hmm are you sure? I'd put an explicit function there like `(message: val: val)`.
