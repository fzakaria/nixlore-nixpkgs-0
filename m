From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:02:43 +0000
Message-ID: <525997.rc3378041275@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376810462@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376810462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378041275
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +let
> +  version = "0.2.0";
> +  distInfoMeta = writeText "prototext-codec-METADATA" ''
> +    Metadata-Version: 2.4
> +    Name: prototext-codec
> +    Version: ${version}
> +  '';

Done. Factored the dist-info generation into pkgs/by-name/pr/prototools/make-dist-info.nix, a small helper that takes pname and version and   returns a writeText store path for the METADATA file. Both fdp-scan and prototext-codec now receive distInfoMetadata as an argument wired from python-packages.nix.
