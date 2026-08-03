From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ananicy-cpp: cpu controller for cgroup2 missing, cpu controller not available from start
Date: Mon, 03 Aug 2026 02:49:08 +0000
Message-ID: <548648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548648
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I think the comments that I have given below in the nix code will explain better:

```nix
     ananicy-cpp = {
        # Fix weird startup error "Cgroup not supported + no cpu controller"
        serviceConfig.Delegate = "yes";
        # Clean up the cgroup dirs ananicy-cpp creates so the next start is silent
        # (otherwise it warns "cgroup cpu80 already exists, ignoring" on every
        # restart). rmdir --ignore-fail-on-non-empty is a no-op if a process is
        # still in the cgroup.
        serviceConfig.ExecStopPost =
          let
            cleanup = pkgs.writeShellScript "ananicy-cpp-cgroup-cleanup" ''
              for d in /sys/fs/cgroup/cpu80 /sys/fs/cgroup/cpu85 /sys/fs/cgroup/cpu90; do
                [ -e "$d" ] && rmdir --ignore-fail-on-non-empty "$d" 2>/dev/null
              done
            '';
          in
          [ "${cleanup}" ];
      };


    ananicy = {
      enable = true;
      package = pkgs.ananicy-cpp;
      rulesProvider = pkgs.ananicy-rules-cachyos_git;
      settings = {
        apply_latnice = true;
        check_freq = 15;
        loglevel = "info";
        log_applied_rule = false;
        cgroup_realtime_workaround = lib.mkForce false;
      };
    };

```


### Steps to reproduce

Just do the following:

```nix
    services.ananicy = {
      enable = true;
      package = pkgs.ananicy-cpp;
      rulesProvider = pkgs.ananicy-rules-cachyos_git;
    };
```

### Expected behaviour

Should work without those overrides.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5-cachyos, NixOS, 26.11 (Zokor), 26.11.20260801.148bab9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/j3wl46dgzlyr8bhqh0k24any86x0wn1j-source`

### Notify maintainers

@Artturin @johnrtitor @diniamo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548648
