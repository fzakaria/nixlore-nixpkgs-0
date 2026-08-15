From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pihole-ftl: IPv6 ports do not work with `openFirewallWebserver`
Date: Sat, 15 Aug 2026 14:45:05 +0000
Message-ID: <553000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553000
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When configuring pihole-web like so while having `services.pihole-ftl.openFirewallWebserver = true` set

```nix
  services.pihole-web = {
    enable = true;
    ports = [
      "80r"
      "[::]:80r"
      "443s"
      "[::]:443s"
    ];
  };
```
Evaluation fails with
```
...
… while evaluating the option `networking.firewall.allowedTCPPorts':

       … while evaluating definitions from `/nix/store/pjjmnrgwbqhd6aspsbry23rc4nkc8w50-source/nixos/modules/services/networking/pihole-ftl.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: toInt: Could not convert "[::]:80" to int.
```

### Steps to reproduce

See above.

### Expected behaviour

I would expect that the ports would be opened correctly.
I think simply opening all defined ports for both IPv4 and IPv6 would be fine, but if possible only opening the ports for the relevant IPv4/6 versions would be better imo

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260530.8c50a71`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pjjmnrgwbqhd6aspsbry23rc4nkc8w50-sourc

### Notify maintainers

@averyvigolo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553000
