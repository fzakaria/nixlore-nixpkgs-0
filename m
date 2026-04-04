From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 04 Apr 2026 12:06:14 +0000
Message-ID: <500971.rc3035511867@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3007263246@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3007263246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3035511867
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/test_nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/test_nix_required_mounts.py
> @@ -0,0 +1,226 @@
> [...]
> +
> +class TreeBuilder:
> +    """Helper to create files and symlinks from a simple dict."""
> +
> +    def __init__(self, root: Path):
> +        self.root = root
> +
> +    def build(self, structure: dict):

This lets you call `build(a="dir")` instead of `build({"a": "dir"})`. Seeing as the only argument is a `dict`... That said, in most our cases the keys contain slashes and other weird characters, so they'd become clumsier: `build(**{"/a/b/c": "-> "/baz"})`.

Just an awareness suggestion, pick your poison
