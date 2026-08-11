From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openexr: init at 3.4.13
Date: Tue, 11 Aug 2026 15:12:37 +0000
Message-ID: <546021.rc3759202464@nixpkgs.nixlore.dev>
In-Reply-To: <546021.rc3751827836@nixpkgs.nixlore.dev>
References: <546021@nixpkgs.nixlore.dev> <546021.rc3751827836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546021#discussion_r3759202464
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openexr/default.nix b/pkgs/development/python-modules/openexr/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    repo = "OpenEXR";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-uzeppRB8vpTjAuqlpvoTehdGL/ng1rTm7kbYdaQHKUw=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "==" ">=" \

No, the dependencies being relaxed are in `build-system` and `pythonRelaxDeps` doesn't work for that.
