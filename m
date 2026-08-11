From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fava: 1.30.13 -> 1.30.16, simplify frontend compilation
Date: Tue, 11 Aug 2026 22:01:05 +0000
Message-ID: <550920.rc3762030038@nixpkgs.nixlore.dev>
In-Reply-To: <550920.rc3761887096@nixpkgs.nixlore.dev>
References: <550920@nixpkgs.nixlore.dev> <550920.rc3761887096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550920#discussion_r3762030038
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
> @@ -14,50 +14,34 @@
> [...]
> -    '';
> -  });
> -in
> -buildPythonPackage {
> +buildPythonPackage (finalAttrs: {
>    pname = "fava";
> -  inherit (src) version;
> +  version = "3.10.14";

My bad, fixed. I also tried adding a `versionCheckHook`, but it seems like it is just checking this version against itself, as there is no other version source available.
