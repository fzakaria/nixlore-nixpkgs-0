From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 19:34:49 +0000
Message-ID: <513858.rc3213785609@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213728286@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213728286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213785609
X-GitHub-Login: llakala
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

How about I just drop this commit for now and we come back to it when we're confident on what's best?
