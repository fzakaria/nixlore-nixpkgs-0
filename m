From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Tue, 26 Aug 2025 16:13:55 +0000
Message-ID: <436597.rc2301495925@nixpkgs.nixlore.dev>
In-Reply-To: <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2301495925
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/log4brains/package.nix b/pkgs/by-name/lo/log4brains/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    # subdir), but w/o `version` the yarn hooks refuse to run.
> +    jq '.version = "${finalAttrs.version}"' < package.json | sponge package.json
> +
> +    # This replaces a version check by accessing package.json, which
> +    # in the nix packaging is not at the expected path
> +    substituteInPlace packages/web/nextjs/next.config.js \
> +      --replace-fail '@NIX_LOG4BRAINS_VERSION@' '${finalAttrs.version}'
> +  '';

```suggestion
  patches = [
    (replaceVars ./0001-replace-version-check-using-package.json.patch {
        NIX_LOG4BRAINS_VERSION = finalAttrs.version;
    })
    ./0002-move-nextjs-build-into-temporary-directory.patch
  ];

  postPatch = ''
    # Top-level is just a workspace (actual packages reside in packages/
    # subdir), but w/o `version` the yarn hooks refuse to run.
    jq '.version = "${finalAttrs.version}"' < package.json | sponge package.json
  '';
```
