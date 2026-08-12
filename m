From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/tests: support a few more running on darwin + hygiene
Date: Wed, 12 Aug 2026 13:15:36 +0000
Message-ID: <551799.rc3766730749@nixpkgs.nixlore.dev>
In-Reply-To: <551799.rc3765440716@nixpkgs.nixlore.dev>
References: <551799@nixpkgs.nixlore.dev> <551799.rc3765440716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551799#discussion_r3766730749
X-GitHub-Login: eveeifyeve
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

There is still going to be x86 emulation as of some patches I have seen to get wine working on MacOS kernel XNU.
