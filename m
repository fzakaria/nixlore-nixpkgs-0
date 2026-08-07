From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vizaio: init at 0.6.1
Date: Fri, 07 Aug 2026 21:04:20 +0000
Message-ID: <550231.rc3738757813@nixpkgs.nixlore.dev>
In-Reply-To: <550231.patch.12e92179e9fb@nixpkgs.nixlore.dev>
References: <550231@nixpkgs.nixlore.dev> <550231.patch.12e92179e9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550231#discussion_r3738757813
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vizaio/default.nix b/pkgs/development/python-modules/vizaio/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    hash = "sha256-NgiSbADKscieLGK8tfTD8uXM1df4lnIDL5dP13puigQ=";
> +  };
> +
> +  # The release workflow sets the version from the tag when publishing.
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'version = "0.3.1"' 'version = "${finalAttrs.version}"'
> +  '';

```suggestion
  nativeBuildInputs = [ pyprojectVersionPatchHook ];
```
