From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 02 Mar 2026 17:52:34 +0000
Message-ID: <495637.rc2873853839@nixpkgs.nixlore.dev>
In-Reply-To: <495637.patch.e3be55090c58@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.patch.e3be55090c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2873853839
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-fail ', "setuptools_changelog_shortener"' ""
> +  '';
> +
> +  build-system = [ setuptools ];
> +
> +  # some transitive deps incompatible <3.12
> +  disabled = pythonOlder "3.12";

```suggestion
```

We don't support Python 3.11 and earlier, so OK to remove.
