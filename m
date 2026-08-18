From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.update-copyright: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Tue, 18 Aug 2026 16:14:11 +0000
Message-ID: <529259.rc3805891441@nixpkgs.nixlore.dev>
In-Reply-To: <529259.rc3370163998@nixpkgs.nixlore.dev>
References: <529259@nixpkgs.nixlore.dev> <529259.rc3370163998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529259#discussion_r3805891441
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/update-copyright/default.nix b/pkgs/development/python-modules/update-copyright/default.nix
> @@ -3,27 +3,34 @@
> [...]
> -  # Has no tests
> -  doCheck = false;
> +  disabled = !isPy3k;
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;
>      sha256 = "17ybdgbdc62yqhda4kfy1vcs1yzp78d91qfhj5zbvz1afvmvdk7z";

Probably not too much practical advantage, especially for this package that likely won't get a new release.
It's mostly useful for maintenance, nix returns the SRI hash if you provide a fake/empty hash. Once I saw nix-update failing with an old hash which I tested now and it's still the case:
```console
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command', 'hash', 'to-sri', 'sha256:17YBDGBDC62Yqhda4kfy1vcs1yzp78d91qfhj5zbvz1afvmvdk7z']' returned non-zero exit status 1.
```
