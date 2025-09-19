From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: reuse lib.normalizeHashes
Date: Fri, 19 Sep 2025 12:54:41 +0000
Message-ID: <444328.rc2362794079@nixpkgs.nixlore.dev>
In-Reply-To: <444328.rc2362774630@nixpkgs.nixlore.dev>
References: <444328@nixpkgs.nixlore.dev> <444328.rc2362774630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444328#discussion_r2362794079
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

Hm, good catch. I will add it back in.
