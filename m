From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] ci/github-script/commits: various fixes and improvements
Date: Wed, 16 Jul 2025 13:41:49 +0000
Message-ID: <425789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425789
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A collection of bugfixes and improvements for the check-cherry-picks job. I left those out of #425449 on purpose, to better highlight the actual changes.

Most notable are two changes:
- Ignoring white space for the patch-diff in the review comment. Here's an example diff.
  Before:
  ```diff
  @@ Commit message
   
       Tested building linux_5_4, linux, and linux_latest on x86_64.
   
  +    (cherry picked from commit d735743b3984a9b0a0808adab35ccc8c174bdd95)
  +
    ## nixos/tests/ax25.nix ##
  -@@ nixos/tests/ax25.nix: let
  -   socatPort = 1234;
  +@@ nixos/tests/ax25.nix: import ./make-test-python.nix (
  +     socatPort = 1234;
    
  -   createAX25Node = nodeId: {
  --    boot.kernelPackages = pkgs.linuxPackages_ham;
  -     boot.kernelModules = [ "ax25" ];
  +     createAX25Node = nodeId: {
  +-
  +-      boot.kernelPackages = pkgs.linuxPackages_ham;
  +       boot.kernelModules = [ "ax25" ];
    
  -     networking.firewall.allowedTCPPorts = [ socatPort ];
  +       networking.firewall.allowedTCPPorts = [ socatPort ];
   
    ## pkgs/os-specific/linux/kernel/common-config.nix ##
   @@ pkgs/os-specific/linux/kernel/common-config.nix: let
  ```
  After:
  ```diff
  @@ Commit message
   
       Tested building linux_5_4, linux, and linux_latest on x86_64.
   
  +    (cherry picked from commit d735743b3984a9b0a0808adab35ccc8c174bdd95)
  +
    ## nixos/tests/ax25.nix ##
  -@@ nixos/tests/ax25.nix: let
  +@@ nixos/tests/ax25.nix: import ./make-test-python.nix (
        socatPort = 1234;
    
        createAX25Node = nodeId: {
  +-
   -      boot.kernelPackages = pkgs.linuxPackages_ham;
          boot.kernelModules = [ "ax25" ];
    
  ```

- We now fail the job entirely on real "errors". Aka, if a commit hash is present, but can't be found in a pickable branch, we already report this as "error" instead of "warning" - but now we also set the exit code. With required status checks, this blocks a merge (unless overridden, which is possible right now). The rationale is, that warnings can be dismissed, but errors should not be!

## Things done

- [x] Tested locally.
- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425789
base-commit: 07ec2c3be3ce6971a6968b2948006d5f38bdc636
