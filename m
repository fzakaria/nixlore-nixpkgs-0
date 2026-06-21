From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Sun, 21 Jun 2026 22:38:25 +0000
Message-ID: <534051.rc3449165624@nixpkgs.nixlore.dev>
In-Reply-To: <534051.rc3449130917@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev> <534051.rc3449130917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#discussion_r3449165624
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -82,6 +86,17 @@ lib.extendMkDerivation {
> [...]
> +          + lib.optionalString disallowOCamlReferences ''
> +            for output in $outputs; do
> +              [ -d "''${!output}" ] || continue
> +              find "''${!output}" -type f \( -name '*.cmt' -o -name '*.cmti' \) -exec remove-references-to -t ${ocaml} {} +
> +            done
> +          '';
> +
> +        disallowedReferences = [ ocaml ];

even with optional guard, this seem to break every ocaml pkg with binary output that needs bytecode interpreter (?), need to manually set `disallowOCamlReferences = false` on all of them (which i think its a bad idea)

i think it might be better to not do the reference check strictly, and move the stripping to findlib hook (consumed by all ocaml builds)
