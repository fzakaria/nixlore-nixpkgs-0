From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uucp: modernize
Date: Wed, 28 Jan 2026 05:04:37 +0000
Message-ID: <484536.rc2734871283@nixpkgs.nixlore.dev>
In-Reply-To: <484536.patch.8b44a42746c7@nixpkgs.nixlore.dev>
References: <484536@nixpkgs.nixlore.dev> <484536.patch.8b44a42746c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484536#discussion_r2734871283
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uucp/default.nix b/pkgs/development/ocaml-modules/uucp/default.nix
> @@ -13,64 +13,57 @@
> [...]
> -  }
> +  meta = {
> +    description = "OCaml library providing efficient access to a selection of character properties of the Unicode character database";
> +    homepage = "https://erratique.ch/software/uucp";
> +    inherit (ocaml.meta) platforms;
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.vbgl ];
> +    broken = lib.versionOlder ocaml.version minimalOCamlVersion;

This is a convoluted way to express that the package is not broken. Please drop the `meta.broken` attribute (and the unused variable `minimalOCamlVersion`).
