From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-pds: init at 6.55
Date: Mon, 10 Nov 2025 06:45:38 +0000
Message-ID: <459560.rc2508950378@nixpkgs.nixlore.dev>
In-Reply-To: <459560.rc2506282305@nixpkgs.nixlore.dev>
References: <459560@nixpkgs.nixlore.dev> <459560.rc2506282305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459560#discussion_r2508950378
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1663,6 +1663,8 @@ let
>  
>          pcap-format = callPackage ../development/ocaml-modules/pcap-format { };
>  
> +        pds = callPackage ../development/ocaml-modules/pds { };

> That’s unrelated. This package provides a single binary whose behavior does not depend on the version of OCaml that is used for compiling it. It does not need to be included in the fixed-point computation of ocamlPackages and therefore should be defined outside of it.

Ah, I see. Dune also provides libraries, which do depend on the ocaml version. Agreed on moving out of `ocamlPackages` then.
