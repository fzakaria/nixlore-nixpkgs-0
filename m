From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Sat, 17 Oct 2026 17:27:58 +0000
Message-ID: <574658.rc4303726509@nixpkgs.nixlore.dev>
In-Reply-To: <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev> <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#discussion_r4303726509
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    src = fetchurl {
> +      url = "https://registry.npmjs.org/rea-agents/-/rea-agents-${version}.tgz";
> +      hash = srcHash;
> +    };
> +
> +    postPatch = ''
> +      cp ${lockfile} package-lock.json
> +    '';

The release tag builds `dist/` from source; the compiled output is byte-identical to the published tarball, so the prebuilt one and the `postPatch` copy are no longer needed.

```suggestion
    src = fetchFromGitHub {
      owner = "morluto";
      repo = "rea";
      tag = "rea-agents-${finalAttrs.version}";
      hash = "sha256-fPe+tqkSRR5K+zSVWb6kjI6/HbQSJ8DHjLJwSWu8NzI=";
    };
```
