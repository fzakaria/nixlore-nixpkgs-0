From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: infinite recursion on useNetworkd default value
Date: Thu, 28 Aug 2025 04:34:46 +0000
Message-ID: <437780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437780
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

There is an infinite recursion on useNetworkd after recent updates. It happens when no value is explicitly set and the default one is used
I attached the screenshot from another person in the community. The person also encountered this problem on nixos
https://github.com/user-attachments/assets/2f2f2e40-789c-4855-9027-a5e7ec2029a5

triggering conditions: systemd.network.wait-online.enable = false; and networkmanager.enable = true; and useNetworkd is not set (default value is used)

My relevant config:
```

  networking = {
    hostName = "xxx"; # Define your hostname.
    # Generate host ID from hostname
    hostId = builtins.substring 0 8 (builtins.hashString "sha256" config.networking.hostName);
    # Configure network connections interactively with nmcli or nmtui.
    networkmanager.enable = true;
    networkmanager.wifi.backend = "iwd";
    networkmanager.wifi.powersave = true;
    #useNetworkd = true; # workaround: break infinite recursion
  };

  systemd.network.wait-online.enable = false;

```
### Steps to reproduce

Update nixpkgs

### Expected behaviour

No infinite recursion

### Screenshots

_No response_

### Relevant log output
```console

```
Log output of another person - https://github.com/god464/flake/pull/513/checks?check_run_id=49055592492

### Additional context

Workaround: `networking.useNetworkd = true;`

### System metadata

TODO: wait for me to collect metadata at home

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437780
