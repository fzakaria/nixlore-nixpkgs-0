From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wayland & prismlauncher
Date: Fri, 24 Oct 2025 14:12:07 +0000
Message-ID: <455247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455247
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

run `nix build nixpkgs#wayland` on x86_64-darwin.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix build nixpkgs#wayland
error:
       … in the condition of the assert statement
         at «github:NixOS/nixpkgs/d5faa84122bc0a1fd5d378492efce4e289f8eac1»/lib/customisation.nix:431:9:
          430|       drvPath =
          431|         assert condition;
             |         ^
          432|         drv.drvPath;

       … while evaluating the attribute 'handled'
         at «github:NixOS/nixpkgs/d5faa84122bc0a1fd5d378492efce4e289f8eac1»/pkgs/stdenv/generic/check-meta.nix:749:9:
          748|         # or, alternatively, just output a warning message.
          749|         handled = (
             |         ^
          750|           if valid == "yes" then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘wayland-1.24.0’ in /nix/store/n0xyf9ssh7hk2bq55jnmwmzqrqb25fm0-source/pkgs/development/libraries/wayland/default.nix:98 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```

### Additional context

Wayland-1.24.0 was broken.  
I want to install `prismlauncher`.  
After I run `nix build nixpkgs#prismlauncher`, it told me wayland had been broken.

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.7.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.11.3) 2.31.2`
 - nixpkgs: `/nix/store/47pv0wn0z28s0raw7nwa1mlw9049r9fd-zrfsqn9i68kwvb6idjdfk5nhdbdcf6xk-source`

### Notify maintainers

@Minion3665 @Scrumplex @getchoo  

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455247
