From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Sat, 06 Jun 2026 22:30:25 +0000
Message-ID: <528303.rc3368377661@nixpkgs.nixlore.dev>
In-Reply-To: <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev> <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#discussion_r3368377661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +  postPatch = ''
> +    # build-system.requires
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"z3-solver' '# "z3-solver' \
> +      --replace-fail '"patchelf' '# "patchelf'
> +
> +    sed -i '/def get_git_commit_id()/a\\    return None' version_provider.py
> +  '';

```suggestion
  postPatch =
  # Remove unnecessary build-system dependencies (pythonRelaxDeps doesn't work for those)
  ''
    substituteInPlace pyproject.toml \
      --replace-fail '"z3-solver' '# "z3-solver' \
      --replace-fail '"patchelf' '# "patchelf'
  ''
  # Disable git commit deduction logic
  + ''
    sed -i '/def get_git_commit_id()/a\\    return None' version_provider.py
  '';
```
Styling suggestion
