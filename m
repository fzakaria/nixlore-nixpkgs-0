From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:43 +0000
Message-ID: <504804.rc3668511122@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007302213@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007302213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668511122
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute3/package.nix b/pkgs/by-name/lu/lute3/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    DBNAME: test_lute.db
> +    DATAPATH: $(mktemp -d)" > lute/config/config.yml;
> +    export MECAB_PATH="${mecab}/lib/libmecab.so";
> +  '';
> +
> +  disabledTestPaths = [
> +    "tests/features/test_rendering.py"
> +    "tests/features/test_term_import.py"

`disabledTestPaths` is gone entirely. The reason those two files failed was simply that they're `pytest-bdd` step definitions and `pytest-bdd` wasn't in `nativeCheckInputs`. It is packaged in Nixpkgs, so I added it and enabled the tests instead of skipping them:

```
tests/features/test_rendering.py ......................................  [  7%]
tests/features/test_term_import.py ..................................... [ 14%]
...
502 passed
```
