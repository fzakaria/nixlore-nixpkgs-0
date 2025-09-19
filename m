From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: reuse lib.normalizeHashes
Date: Fri, 19 Sep 2025 13:27:04 +0000
Message-ID: <444328.rc2362891826@nixpkgs.nixlore.dev>
In-Reply-To: <444328.rc2362774630@nixpkgs.nixlore.dev>
References: <444328@nixpkgs.nixlore.dev> <444328.rc2362774630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444328#discussion_r2362891826
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -144,54 +144,23 @@ let
> [...]
> -      }
> -    else if cacert != null then
> -      {
> -        outputHashAlgo = "sha256";
> -        outputHash = "";
> -      }
> -    else
> -      throw "fetchurl requires a hash for fixed-output derivation: ${lib.generators.toPretty { } urls_}";

Sorry, I've realized I should refactor the code a bit to improve the error messaging for other fetchers too. Can you check it out again?
