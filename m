From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beets-filetote: 1.1.1 -> 1.3.5, add returntoreality as maintainer
Date: Sat, 13 Jun 2026 17:45:55 +0000
Message-ID: <530492.rc3408343718@nixpkgs.nixlore.dev>
In-Reply-To: <530492.rc3401734769@nixpkgs.nixlore.dev>
References: <530492@nixpkgs.nixlore.dev> <530492.rc3401734769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530492#discussion_r3408343718
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
> @@ -22,18 +22,19 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-NsYBsP60SiCfQ63C4WMkshyreFqOSmx3LP5Gwq6ECF0=";
> +    hash = "sha256-qMHjcBrXkVG7U5a1E0yRwNgmg7XinRnK3gnV7jAZLTk=";
>    };
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml --replace-fail "poetry-core<2.0.0" "poetry-core"
> +    rm beetsplug/__init__.py

> Unfortunately the patch does not apply cleanly and would need me to pull in this pull request: [gtronset/beets-filetote#275](https://github.com/gtronset/beets-filetote/pull/275), I just added a comment now.

I didn't find this change in that PR, but I did find it here:

- https://github.com/gtronset/beets-filetote/commit/762cf0c4b60b8f6b38cf39b027de4241f12cef37

And I can imagine why it won't apply. You can use `fetchpatch` with the `excludes` or `includes` argument and make it work.
