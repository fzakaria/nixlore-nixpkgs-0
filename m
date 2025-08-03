From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luma-core: init at 2.5.1
Date: Sun, 03 Aug 2025 06:02:56 +0000
Message-ID: <430477.rc2249569479@nixpkgs.nixlore.dev>
In-Reply-To: <430477.patch.8b9255a3e085@nixpkgs.nixlore.dev>
References: <430477@nixpkgs.nixlore.dev> <430477.patch.8b9255a3e085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430477#discussion_r2249569479
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luma-core/default.nix b/pkgs/development/python-modules/luma-core/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A component library providing a Pillow-compatible drawing canvas, and other functionality to support drawing primitives and text-rendering capabilities for small displays on the Raspberry Pi and other single board computers";
> +    homepage = "https://luma-core.readthedocs.io/";
> +    changelog = "https://github.com/rm-hull/luma.core/blob/${version}/CHANGES.rst";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ eymeric ];
> +  };

```suggestion
  meta = {
    description = "Pillow-compatible drawing canvas library for SBCs";
    longDescription = ''
      A component library providing a Pillow-compatible drawing canvas,
      and other functionality to support drawing primitives and text-rendering
      capabilities for small displays on the Raspberry Pi and other single
      board computers.
    '';
    homepage = "https://luma-core.readthedocs.io/";
    changelog = "https://github.com/rm-hull/luma.core/blob/${version}/CHANGES.rst";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ eymeric ];
  };
```
1. `with lib` is getting removed from everywhere, let's not introduce it back.
2. your `description` is too long and better fits for `longDescription`, I came up with a shorter `description`
