From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidekeeper-cli: init at v2026.5.17.4
Date: Sat, 23 May 2026 21:06:45 +0000
Message-ID: <522094.rc3293482496@nixpkgs.nixlore.dev>
In-Reply-To: <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
References: <522094@nixpkgs.nixlore.dev> <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522094#discussion_r3293482496
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidekeeper-cli/package.nix b/pkgs/by-name/ti/tidekeeper-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "tidekeeper-cli";
> +  version = "v2026.5.17.4";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

See https://github.com/NixOS/nixpkgs/issues/253154.

This will also require setting `build-system = with python3Packages; [ setuptools ];` as per the [upstream `pyproject.toml`](https://github.com/OpenNerdz/tidekeeper/blob/v2026.5.17.4/TIDALDL-PY/pyproject.toml). (`wheel` is not necessary.)
