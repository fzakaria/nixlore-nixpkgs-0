From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakesip: init at 0.9.1
Date: Wed, 05 Nov 2025 00:28:10 +0000
Message-ID: <457160.rc2492404191@nixpkgs.nixlore.dev>
In-Reply-To: <457160.rc2492137566@nixpkgs.nixlore.dev>
References: <457160@nixpkgs.nixlore.dev> <457160.rc2492137566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457160#discussion_r2492404191
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fakesip/package.nix b/pkgs/by-name/fa/fakesip/package.nix
> @@ -39,12 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    meta = {
> -    description = "Obfuscate all your TCP connections into HTTP protocol";
> -    homepage = "https://github.com/MikeWang000000/FakeHTTP";
> -    changelog = "https://github.com/MikeWang000000/FakeHTTP/releases/tag/${finalAttrs.src.tag}";
> +    description = "Disguise your UDP traffic as SIP protocol to evade DPI detection";
> +    homepage = "https://github.com/MikeWang000000/FakeSIP";
> +    changelog = "https://github.com/MikeWang000000/FakeSIP/releases/tag/${finalAttrs.src.tag}";

After digging through nixpkgs issues for a while, I found that this problem [hasn’t been resolved yet](https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2941978115). Both approaches have their own issues, but from a semantic perspective, I tend to prefer finalAttrs.src.tag, even though it may have the overrideAttrs problem you mentioned. However, due to lazy evaluation, this is usually not an issue locally. Metadata is typically extracted from nixpkgs and used in places like Repology — we just need to ensure it’s correct within nixpkgs itself.

FYI:
 - https://github.com/NixOS/nixpkgs/issues/277994
 - https://github.com/NixOS/nixpkgs/issues/367739
 - https://github.com/NixOS/nixpkgs/pull/355973
 - https://github.com/NixOS/nixpkgs/pull/368177
