From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/rpcs3
Date: Sat, 04 Oct 2025 22:48:56 +0000
Message-ID: <448667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448667
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the proposed module

A simple module for the RPCS3 PlayStation 3 emulator/debugger. This module removes certain limits (RLIMIT_MEMLOCK) that allow RPCS3 to run with much better performances and without errors linked to said limits.
```rpcs3.nix
{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.programs.rpcs3;
in
{
  options.programs.rpcs3 = {
    enable = lib.mkEnableOption "RPCS3, a PS3 emulator/debugger. If true, system limits will be configured to ensure RPCS3 runs properly.";

    package = lib.mkPackageOption pkgs "rpcs3" {};
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ];

    security.pam.loginLimits = [
      {
        domain = "*";
        type = "hard";
        item = "memlock";
        value = "unlimited";
      }
      {
        domain = "*";
        type = "soft";
        item = "memlock";
        value = "unlimited";
      }
  };

  meta = {
    description = "NixOS module to install the RPCS3 PS3 emulator/debugger.";
    maintainers = with lib.maintainers; [ /*the eventual maintainer's name here*/ ];
  };
}
```

### Additional context

Whilst the user could apply these settings on their own (like I was doing until now), I feel that having this done automatically would be nice, hence this module's existence.

It is to note that I am not very knowledgeable about these limits, and simply use what RPCS3 developers have recommended for a while now; Which I first saw when encountering this very issue. If this is somehow a bad idea, feel free to close this issue and educate me on the matter. Cheers.

### Notify maintainers

@ilian

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448667
