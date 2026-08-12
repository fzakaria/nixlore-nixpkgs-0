From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/tests: support a few more running on darwin + hygiene
Date: Wed, 12 Aug 2026 13:02:57 +0000
Message-ID: <551799.rc3766634745@nixpkgs.nixlore.dev>
In-Reply-To: <551799.rc3765440716@nixpkgs.nixlore.dev>
References: <551799@nixpkgs.nixlore.dev> <551799.rc3765440716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551799#discussion_r3766634745
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -94,13 +95,38 @@ let
> [...]
> +    [public]: https://nixos.org/manual/nixos/stable/#sec-call-nixos-test-outside-nixos
> +  */
> +  guestPkgs =
> +    if pkgs.stdenv.hostPlatform.isLinux then
> +      pkgs
> +    else
> +      let
> +        hostToGuest.aarch64-darwin = "aarch64-linux";

Not quite applicable I think. This is about choosing the kind of linux to run by default under `nixosTests`, and same-arch is the natural choice.
We could in theory create `nixosTestsFor.x86_64-linux` among other architectures, but I don't think that would see a lot of use, because generally the software behaves the same regardless of architecture, so the same-architecture-different-platform one is the one you want virtually always.
For the Rosetta 2 case specifically, Nixpkgs has already dropped it, and from what I hear, that's because Apple dropping Intel support soon.
