From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioptdevices: init at 2026.7.1
Date: Fri, 11 Sep 2026 11:40:13 +0000
Message-ID: <529027.rc3988761562@nixpkgs.nixlore.dev>
In-Reply-To: <529027.patch.7580ca4afd8c@nixpkgs.nixlore.dev>
References: <529027@nixpkgs.nixlore.dev> <529027.patch.7580ca4afd8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529027#discussion_r3988761562
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    tag = "v2026.07.1";
> +    hash = "sha256-6vF64lmPSU95YpkrqNh5jAWnoUHZqXn7WK9xtc4sKs8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail ", 'versioningit'" "" \
> +      --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'

```suggestion
```
Use `pyprojectVersionPatchHook` instead.
