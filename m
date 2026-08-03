From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Mon, 03 Aug 2026 23:41:10 +0000
Message-ID: <548530.rc3708415042@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3708415042
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +  prePatch = ''
> +    # The npm hook uses $TMP/MEOW as a temporary cache-map path; ensure $TMP exists.
> +    export TMP=''${TMP:-$TMPDIR}
> +  '';
> +
> +  npmDeps = fetchNpmDeps {
> +    inherit (finalAttrs) src postPatch;
> +    sourceRoot = "${finalAttrs.src.name}/frontend";

```suggestion
    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
```
