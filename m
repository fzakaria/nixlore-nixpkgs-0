From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bertopic: init at 0.17.3 + pyqtree, pylabeladjust, datamapplot
Date: Wed, 06 Aug 2025 15:59:47 +0000
Message-ID: <431406.rc2257639359@nixpkgs.nixlore.dev>
In-Reply-To: <431406.patch.4bc179241c60@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev> <431406.patch.4bc179241c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406#discussion_r2257639359
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bertopic/default.nix b/pkgs/development/python-modules/bertopic/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  # pythonImportsCheck has no pre* hook, use checkPhase to workaround that.
> +  checkPhase = ''
> +    export NUMBA_CACHE_DIR="$(mktemp -d)"
> +  '';
> +
> +  pythonImportsCheck = [ "bertopic" ];
> +
> +  nativeCheckInputs = [

Actually no, there's a better way:
```suggestion
  pythonImportsCheck = [ "bertopic" ];

  nativeCheckInputs = [
    writableTmpDirAsHomeHook
```
setting writable `HOME` is also enough

Also, some tests fail, skip them (and write a comment with an explanation too)
