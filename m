From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-browser: init at 0-unstable-2025-06-14
Date: Wed, 13 Aug 2025 07:38:53 +0000
Message-ID: <432986.rc2272359055@nixpkgs.nixlore.dev>
In-Reply-To: <432986.patch.13ee3f55f132@nixpkgs.nixlore.dev>
References: <432986@nixpkgs.nixlore.dev> <432986.patch.13ee3f55f132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432986#discussion_r2272359055
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    name = "${finalAttrs.pname}-npm-deps";
> +    inherit (finalAttrs) src;
> +    hash = "sha256-UfQL7rN47nI1FyhgBlzH4QtyVCn0wGV3Rv5Y+aidRNE=";
> +  };
> +
> +  postPatch = ''
> +    export npmDeps="${finalAttrs.npmDeps}"
> +  '';

`__structuredAttrs` is enabled by default in elisp packages.
```suggestion
  env.npmDeps = fetchNpmDeps {
    name = "${finalAttrs.pname}-npm-deps";
    inherit (finalAttrs) src;
    hash = "sha256-UfQL7rN47nI1FyhgBlzH4QtyVCn0wGV3Rv5Y+aidRNE=";
  };
```
