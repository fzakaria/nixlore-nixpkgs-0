From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Wed, 09 Sep 2026 19:53:48 +0000
Message-ID: <543078.rc3972440262@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3972440262
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -625,9 +625,13 @@ def window_is_visible(last_try: bool) -> bool:
> [...]
>      def _managed_screenshot(self) -> Generator[Path]:
> -        raise MachineError(f"Screenshots are not supported by {type(self).__name__}")
> -        yield Path()
> +        """
> +        Take a screenshot and yield the screenshot filepath.
> +        The file will be deleted when leaving the generator.
> +        """
> +        ...

This change seems odd here. Either it should go in the commit that created `_managed_screenshot` in the base class, or it should go away.

I would prefer leaving it with the explicit `raise`, as it seems easier to debug if folks ever add another Machine subclass.

Having a docstring is nice. It would be nice to mention the semantics of the yielded path (IIUC, it's a ppm file).
