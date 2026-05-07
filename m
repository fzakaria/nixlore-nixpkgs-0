From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.desktopManager.plasma6: Polkit rule for lockscreen fingerprint not correct
Date: Thu, 07 May 2026 20:29:03 +0000
Message-ID: <517804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517804
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The lockscreen won't unlock with fingerprint if `services.fprintd.enable = true;` is set. This seems to be a polkit issue as setting 
```nix
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id.indexOf("net.reactivated.fprint.") > -1) {
        return polkit.Result.YES;
      }
    });
  '';

```

fixes it. I am no security expert and have no idea what the implications of this are! If this is fine from a security standpoint I think it should be default when plasma6 and fprintd are enabled.

### Steps to reproduce

Super+L and try to unlock with fingerprint.

### Expected behaviour

Unlock on Fingerprint

### Screenshots

_No response_

### Relevant log output

```console
May 07 22:10:14 notebook fprintd[17767]: Authorization denied to :1.904 to call method 'ListEnrolledFingers' for device 'Elan MOC Sensors': Not Authorized: net.reactivated.fprint.device.verify
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@NixOS/qt-kde 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517804
