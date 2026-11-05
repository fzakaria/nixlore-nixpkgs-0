From: "r-skinner" <r-skinner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/clevisLuksAskpass: doesnt auto-unlock via tang without rd.neednet=1 kernel param
Date: Thu, 05 Nov 2026 01:04:33 +0000
Message-ID: <583414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583414
X-GitHub-Login: r-skinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

rd.neednet=1 kernel param is needed to auto-unlock via tang, however manually unlocking without the flag works. 

### Steps to reproduce

set up drive with `clevis luks bind ...`

use the config similar to:
```
  boot.initrd.systemd = {
    enable = true;
    network = {
      enable = true;
      networks."10-wired" = {
        matchConfig.Type = "ether";
        networkConfig.DHCP = "ipv4";
        linkConfig.RequiredForOnline = "routable";
      };
    };
  };

  boot.initrd.clevisLuksAskpass = {
    enable = true;
    useTang = true;
  };

  boot.initrd.network = {
    enable = true;
    ssh = {
      enable = true;
      hostKeys = [ ... ];
      authorizedKeys = [... ];
    };
  };
```
rebuild, reboot, no auto-unlock. `clevis luks unlock -d ...` will unlock the drive and boot will continue as expect

adding `boot.kernelParams =  [ "rd.neednet=1" ]; ` fixes the issue

### Expected behaviour

Additional kernal params should not be required, especially since manually running the unlock command works without the param

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

ill add this if requested, im having trouble running this in the rd env

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583414
