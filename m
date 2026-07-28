From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:58 +0000
Message-ID: <504804.rc3668512703@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007305681@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007305681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668512703
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openepub/default.nix b/pkgs/development/python-modules/openepub/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    "test_epub_get_text"
> +    "test_epub_get_text_2"
> +    "test_open_epub_from_stream"
> +    "test_open_get_epub_obj_valid_path"

Added:

```nix
# These tests read the EPUB fixtures test/mock/tödliche_lektion.epub and
# test/mock/philosophers_stone.epub, which are copyrighted books that
# upstream does not redistribute in the repository.
```

Confirmed against the v0.0.9 tarball — `test/mock/` ships only the `hola_*`, `not_an_epub` and Project Gutenberg fixtures, so those four tests can't pass from a source checkout.
