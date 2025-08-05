From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: add warning for usage with non-stdenv derivations
Date: Tue, 05 Aug 2025 19:50:24 +0000
Message-ID: <431189.rc2255201448@nixpkgs.nixlore.dev>
In-Reply-To: <431189.patch.f24cab4b46a6@nixpkgs.nixlore.dev>
References: <431189@nixpkgs.nixlore.dev> <431189.patch.f24cab4b46a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431189#discussion_r2255201448
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
> @@ -69,12 +69,15 @@ if lib.isDerivation attrs && attrs ? overrideAttrs then
> [...]
>    let
> -    # TODO(@sternenseemann): remove drvAttrs special casing
>      # If we don't have overrideAttrs, it is extremely unlikely that we are seeing
>      # a derivation constructed by stdenv.mkDerivation. Since srcOnly assumes
>      # that we are using stdenv's setup.sh, it therefore doesn't make sense to
>      # have derivation specific logic in this branch.
> -    args = attrs.drvAttrs or attrs;
> +    # TODO(@sternenseemann): remove drvAttrs special casing in NixOS 26.05

(perhaps off topic): I can think of a couple of changes that would fit this description. What do you have in mind?

Would that change `attrs.drvAttrs or attrs` to just `attrs`?
That would seem like a step back to me, because I'd like to stop mixing actually relevant attrs like the outputs with the entirety of the implementation details. Or would passing `.drvAttrs` be the responsibility of the caller?
If you mean changing it to just `attrs.drvAttrs`, that sounds great to me.
