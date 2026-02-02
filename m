From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: convfont: wrong license
Date: Mon, 02 Feb 2026 14:34:34 +0000
Message-ID: <486295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486295
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The package `convfont` is marked as having an `unfree` license. However, the convfont repository lists a “[Do What The Fuck You Want To Public License](https://github.com/drdnar/convfont/blob/master/LICENSE)”.

### Steps to reproduce

1. Try to build `convfont`
2. Get an error about it being unfree
3. Check the repository for a license (linked on NixOS search)

### Expected behaviour

Nix should build `convfont` and not complain about `unfree`-ness

### Screenshots

https://github.com/user-attachments/assets/788cb9bf-33bf-467f-8c96-71d939c7796c

https://github.com/user-attachments/assets/ca124372-119d-48e1-a061-071b7d73fa5b

https://github.com/user-attachments/assets/744cfac7-2164-44b1-b4e5-ff6fbcda0040

### Relevant log output
```console
╭─linus@stickerbox ~/code/ti84/ce-toolchain-flake ‹main●› 
╰─$ nix shell nixpkgs#convfont                                                                                                                                                          1 ↵
error:
       … in the condition of the assert statement
         at /nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source/lib/customisation.nix:447:9:
          446|       drvPath =
          447|         assert condition;
             |         ^
          448|         drv.drvPath;

       … while evaluating the attribute 'handled'
         at /nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source/pkgs/stdenv/generic/check-meta.nix:737:9:
          736|         valid = "no";
          737|         handled = handled;
             |         ^
          738|       };

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘convfont-1.2’ in /nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source/pkgs/by-name/co/convfont/package.nix:25 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "convfont"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`

### Notify maintainers

@myclevorname was historically the maintainer for the `convfont` Nix package, and also added the `LICENSE` file to upstream.
Since their self-removal, the package is unmaintained.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486295
