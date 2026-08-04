From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Tue, 04 Aug 2026 08:26:06 +0000
Message-ID: <548530.rc3710682456@nixpkgs.nixlore.dev>
In-Reply-To: <548530.rc3708415042@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.rc3708415042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3710682456
X-GitHub-Login: staticdev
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

Done.
