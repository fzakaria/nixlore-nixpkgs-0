From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security/pam.nix: after typing user login it takes a while for "Password: " prompt to show up
Date: Mon, 25 Aug 2025 18:54:28 +0000
Message-ID: <436844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436844
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Using origin/nixos-25.05 / b1b329146.

Because of the combination of nullok & try_first_pass (which are on by default on for `pam_unix.so` even if `security.pam.login.allowNullPassword = false`), an empty password login is attempted before the "Password: " prompt is even displayed to the user. If you use a slow hash algorithm for your password, this can take several seconds before the prompt even appears. Worse: in LightDM, if you start typing the password it gets wiped midway through once the empty password check fails!

### Steps to reproduce

Set your password algo to something like yescrypt with rounds=11, change  your password, attempt to login.
Simulate loging in (sudo login) and you will notice it takes a while for your "Password: " prompt to even show up (after typing in login name). In LightDM you will get to start typing your password and observe it gets wiped midway through. 

### Expected behaviour

I expect the password to immediately be prompted and LightDM to not clear the password field while I'm typing it.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

https://bbs.archlinux.org/viewtopic.php?pid=2258110

I've worked around the problem by commenting out `allowNullPassword = true` in `nixos/modules/programs/shadow.nix` and setting

```nix
  security = {
    pam = {
      services = {
        sudo = {
          allowNullPassword = false;
          nodelay = true;
        };
        su = {
          allowNullPassword = false;
          nodelay = true;
        };
        login = {
          allowNullPassword = false;
          nodelay = true;
        };
        lightdm-greeter = {
          allowNullPassword = false;
          nodelay = true;
        };
      };
    };
    loginDefs.settings.ENCRYPT_METHOD = "YESCRYPT";
    loginDefs.settings.YESCRYPT_COST_FACTOR = "11";
  };
```

I don't think that's necessarily the right solution so will wait for a PAM expert to opine.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05.git.pkgs-2868d27.conf-2460680`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-21.11pre295280.fa0326ce523"`
 - nixpkgs: `/home/$USER/src/nix/pkgs`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436844
