From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wpa_supplicant: does not work with multiple explicit interfaces
Date: Tue, 09 Jun 2026 11:21:20 +0000
Message-ID: <529889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529889
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

If there are multiple interfaces in `networking.wireless.interfaces`, the generated wpa_supplicant services cannot be started at the same time.

### Steps to reproduce

Put multiple interfaces in `networking.wireless.interfaces`, start those wpa_supplicant services

### Expected behaviour

It works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

All the generated wpa_supplicant services try to use `/run/wpa_supplicant` as their working directory and therefore conflicts with each other.

Notably the first started wpa_supplicant service will create `/run/wpa_supplicant/client`, and subsequent services will fail to create this directory and fail in `ExecStartPre`.

```
Jun 09 12:12:14 node-04 systemd[1]: Starting WPA Supplicant instance for interface wlan2...
Jun 09 12:12:14 node-04 mkdir[769286]: mkdir: cannot create directory ‘/run/wpa_supplicant/client’: File exists
Jun 09 12:12:14 node-04 systemd[1]: wpa_supplicant-wlan2.service: Control process exited, code=exited, status=1/FAILURE
Jun 09 12:12:14 node-04 systemd[1]: wpa_supplicant-wlan2.service: Failed with result 'exit-code'.
Jun 09 12:12:14 node-04 systemd[1]: Failed to start WPA Supplicant instance for interface wlan2.
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.11 (Zokor), 26.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - channels(shui): `"nixpkgs"`

### Notify maintainers

@rnhmjoj 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529889
