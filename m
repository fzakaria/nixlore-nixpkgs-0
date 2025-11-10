From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-pds: init at 6.55
Date: Mon, 10 Nov 2025 10:21:18 +0000
Message-ID: <459560.rc2509766836@nixpkgs.nixlore.dev>
In-Reply-To: <459560.rc2506282305@nixpkgs.nixlore.dev>
References: <459560@nixpkgs.nixlore.dev> <459560.rc2506282305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459560#discussion_r2509766836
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

@schonfinkel to expand a bit more on the reasoning here, with your current approach (putting it into `ocamlPackages`), every `ocamlPackages` (there's one for each ocaml version) will get a different `pds` derivation, each compiled with the corresponding compiler. This is undesirable for packages whose behavior does not depend on the compiler version, since it is duplicate work (rebuilding the package every time) and duplicate storage. If you place it outside the `ocamlPackages`, there will be just one package for all ocaml versions, which is fine in this case.
