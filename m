From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Fri, 25 Sep 2026 20:22:23 +0000
Message-ID: <566932.rc4108324420@nixpkgs.nixlore.dev>
In-Reply-To: <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4108324420
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -16,17 +17,31 @@
>    nixosTests,
>  }:
>  
> +let
> +  matcherPython = python3.withPackages (ps: [

Meh. Is there a good reason for `aurral` to pin it like they do?.. If not, then...

The right way is to reuse the stock package from nixpkgs:

1) `pythonRelaxDeps` this specific version pin;
2) patch `aurral` to not pin it with `PINNED_BEETS_VERSION` - either by removing the code that enforces this pin or injecting our `beets` version into their code.

(I would also question what upstream is doing here: perhaps they should rethink what they are trying to do with this pin? They already have `Dockerfile` where they can pin whatever they want in their "official" image builds. Why making life of downstream distributions hard? Can we talk them out of it?)
