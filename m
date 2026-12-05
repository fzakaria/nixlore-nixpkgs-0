From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 12:47:58 +0000
Message-ID: <595444.rc4811041126@nixpkgs.nixlore.dev>
In-Reply-To: <595444.rc4811032466@nixpkgs.nixlore.dev>
References: <595444@nixpkgs.nixlore.dev> <595444.rc4811032466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595444#discussion_r4811041126
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatbuffers/package.nix b/pkgs/by-name/fl/flatbuffers/package.nix
> @@ -23,13 +24,23 @@ stdenv.mkDerivation rec {
>    ];
>  
>    cmakeFlags = [
> -    "-DFLATBUFFERS_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
> +    "-DFLATBUFFERS_BUILD_TESTS=${if finalAttrs.doCheck then "ON" else "OFF"}"

Oh and shouldn't this be `finalAttrs.finalPackage.doCheck`?
