From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Mon, 11 May 2026 07:42:17 +0000
Message-ID: <485482.rc3217088511@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.0a4ab3ac2934@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.0a4ab3ac2934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r3217088511
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    hash = "sha256-EzPojJNFTptqxIeGuqbA2ZlcTmj1BI6IUcOeld64apk=";
> +  };
> +
> +  postPatch = ''
> +    # Tests have not been updated to use the new class name
> +    substituteInPlace tests/test_cli.py \
> +      --replace-fail "ParameterTemplate" "PartParameterTemplate"
> +  '';

```suggestion
  # Tests have not been updated to use the new class name
  postPatch = ''
    substituteInPlace tests/test_cli.py \
      --replace-fail "ParameterTemplate" "PartParameterTemplate"
  '';
```
It's better to leave comments outside of nix strings so that they can be changed without leading to any useless rebuilds.
