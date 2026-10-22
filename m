From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: php
Date: Thu, 22 Oct 2026 06:06:53 +0000
Message-ID: <577195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577195
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

#107044 added a way to override all php packages in `pkgs.phpPackages`, `pkgs.php8*Packages`, `pkgs.phpExtensions`, `pkgs.php8*Extensions`:
https://github.com/NixOS/nixpkgs/blob/70c6afab8ca3a4db4fa2510ac0a9021b146d0e9e/doc/languages-frameworks/php.section.md#overriding-php-packages-ssec-php-user-guide-overriding-packages
> ### Overriding PHP packages {#ssec-php-user-guide-overriding-packages}
> 
> `php-packages.nix` form a scope, allowing us to override the packages defined
> within. For example, to apply a patch to a `mysqlnd` extension, you can
> pass an overlay-style function to `php`’s `packageOverrides` argument:
> 
> ```nix
> php.override {
>   packageOverrides = final: prev: {
>     extensions = prev.extensions // {
>       mysqlnd = prev.extensions.mysqlnd.overrideAttrs (attrs: {
>         patches = attrs.patches or [ ] ++ [
>           # ...
>         ];
>       });
>     };
>   };
> }
> ```

I'm trying to apply #576853 with overlays for preventing https://wiki.nixos.org/wiki/Nixpkgs/Patching_Nixpkgs, to achieve commit a5fc1be5b6c2d0c934143b57363aef9a15cce508 I've to `overrideAttrs` the `postConfigure` drv attr of `pkgs.php*Extensions.filter` with `packageOverrides`:
```nix
nixpkgs.overlays = [
  (final: prev: {
    php85 = prev.php85.override {
      version = "8.5.12";
      hash = "sha256-/7YO3EN87WO1E35JhNs3moERxQBJxxFRDYuVgnfvwag=";
      packageOverrides = _: prev: {
        extensions = prev.extensions // {
          filter = prev.extensions.filter.overrideAttrs {
            postConfigure = ''
              substituteInPlace \
                tests/oom_filter_input.phpt \
                tests/oom_filter_input_array.phpt \
                tests/oom_filter_default_encoded.phpt \
                --replace-fail "'-n'," "'-n', '-d', 'extension=$PWD/modules/filter.so',"
            '';
          };
        };
      };
    };
  })
];
```
But the output hash of both `pkgs.php85Extensions.filter` and `pkgs.php85.extensions.filter` remains unchanged.
Seems the value of `packageOverrides` didn't get evaluated at all as I wrapped it with [`lib.traceVal`](https://noogle.dev/f/lib/traceVal/) but nothing logged.

I also tried the option 1 of https://discourse.nixos.org/t/devenv-overlay-to-override-php-extension-version/69146/2:
```nix
nixpkgs.overlays = [
  (final: prev: {
    php85 = prev.php85.buildEnv {
      extensions =
      { all, enabled }:
      enabled
      ++ [
        (all.filter.overrideAttrs {
          postConfigure = ''
            substituteInPlace \
              tests/oom_filter_input.phpt \
              tests/oom_filter_input_array.phpt \
              tests/oom_filter_default_encoded.phpt \
              --replace-fail "'-n'," "'-n', '-d', 'extension=$PWD/modules/filter.so',"
          '';
        })
      ];
    };
  })
];
```
but no luck.

This could override `pkgs.php85Extensions.filter` but won't affect `pkgs.php85.extensions.filter` so building `pkgs.php85` still fails with tests of `filter` extension: https://github.com/NixOS/nixpkgs/pull/576853#issuecomment-6318122817
```nix
nixpkgs.overlays = [
  (final: prev: {
    php85Extensions = prev.php85Extensions // {
      filter = prev.php85Extensions.filter.overrideAttrs {
        postConfigure = ''
          substituteInPlace \
            tests/oom_filter_input.phpt \
            tests/oom_filter_input_array.phpt \
            tests/oom_filter_default_encoded.phpt \
            --replace-fail "'-n'," "'-n', '-d', 'extension=$PWD/modules/filter.so',"
        '';
      };
    };
  })
];
```

### Proposed solution

```
```

### Notify maintainers

@Ma27 @aanderse @piotrkwiecinski @talyz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577195
