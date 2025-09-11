From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Thu, 11 Sep 2025 02:28:17 +0000
Message-ID: <439723.rc2338348300@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2338348300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix b/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  disabledTestPaths = [
> +    # we do not have brew and mkdocs-d2-plugin is also not packaged in nixpkgs,
> +    "test/plugin_d2/test_t2.py"
> +  ];
> +
> +  disabledTests = [
> +    # was not able to get them running
> +    "test_pages"

The issue is that `datetime` in https://github.com/fralau/super-collections/blob/v0.5.3/src/super_collections/__init__.py#L33 is not a type:

> TypeError: isinstance() arg 2 must be a type, a tuple of types, or a union

I suggest you open an upstream issue.
