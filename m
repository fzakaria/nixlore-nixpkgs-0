From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 18:53:43 +0000
Message-ID: <513858.rc3213728286@nixpkgs.nixlore.dev>
In-Reply-To: <513858.r4258356470@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.r4258356470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213728286
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -94,74 +94,68 @@ let
> [...]
>  
> -    // {
> +      ${if buildPlatform.isDarwin then "__sandboxProfile" else null} = stdenvSandboxProfile;
> +      ${if buildPlatform.isDarwin then "__impureHostDeps" else null} = __stdenvImpureHostDeps;
>  
> +      ${if config.contentAddressedByDefault then "__contentAddressed" else null} = true;
> +      ${if config.contentAddressedByDefault then "outputHashAlgo" else null} = "sha256";
> +      ${if config.contentAddressedByDefault then "outputHashMode" else null} = "recursive";

Are we sure these improve performance? @xokdvium has pointed out that with the recent Nix optimizations for `//`, a reduction in update operations doesn’t necessarily translate to memory use or wall time.

(I don’t necessarily hate doing it like this, but we should probably add a `lib` function in future so we can do `${optionalAttr cond "name"} = …;` or something if we’re going to be doing it a lot.)

Also, should we be avoiding the repeated lookups in `config` and `contentAddressedByDefault` here?
