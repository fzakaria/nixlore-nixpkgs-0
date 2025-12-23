From: "nuko2MB" <nuko2MB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dms-greeter: autologin does not work
Date: Tue, 23 Dec 2025 22:12:22 +0000
Message-ID: <473688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473688
X-GitHub-Login: nuko2MB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The autoLogin support of the module is broken. It tries to use the value of a non existent option `services.displayManager.autoLogin.command` [here](https://github.com/NixOS/nixpkgs/blob/49cb6101a8c2d9beba45d2ce3ada0af1adbfce7b/nixos/modules/services/display-managers/dms-greeter.nix#L203).

### Steps to reproduce

```
 services.displayManager.autoLogin = {
    enable = true;
    user = "alice";
  };

 services.displayManager.dms-greeter = {
    enable = true;
    compositor.name = "niri";
 };
```


### Expected behaviour

The configuration should build, and the system should boot with autoLogin enabled.

### Screenshots

_No response_

### Relevant log output

```console
error: attribute 'command' missing
       at /nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source/nixos/modules/services/display-managers/dms-greeter.nix:203:39:
          202|         initial_session = mkIf (cfgAutoLogin.enable && (cfgAutoLogin.user != null)) {
          203|           inherit (cfgAutoLogin) user command;
             |                                       ^
          204|         };
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`

### Notify maintainers

@LuckShiba 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473688
