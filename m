From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant: `udp/5353` should be enabled by default
Date: Mon, 21 Sep 2026 07:15:27 +0000
Message-ID: <565436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565436
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Many devices advertise their capabilities over `udp/5353` (multicast DNS) and HA uses this as part of device discovery on network. 

Currently, it’s only opened if you happen to include the `homekit` component in your configuration and enable `openFirewallForComponents` in NixOS module:

https://github.com/NixOS/nixpkgs/blob/54ff5e3806c52043493ab1ce5f540a7c09a38e4e/nixos/modules/services/home-automation/home-assistant.nix#L853-L856

Suggestion: perhaps this can be automatically set if user configuration has `services.home-assistant.config.default_config` set to non-null value.  The `default_config` in HA automatically includes zeroconf integration [1].

### Steps to reproduce

use minimal configuration to enable home-assistant as described in wiki [2]:

```

{
  services.home-assistant = {
    enable = true;
    extraComponents = [
      # Components required to complete the onboarding
      "analytics"
      "google_translate"
      "met"
      "radio_browser"
      "shopping_list"
      # Recommended for fast zlib compression
      # https://www.home-assistant.io/integrations/isal
      "isal"
    ];
    config = {
      # Includes dependencies for a basic setup
      # https://www.home-assistant.io/integrations/default_config/
      default_config = {};
    };
  };
}
```


### Expected behaviour

In home assistant, visit:

```
Settings > System > Network > Zeroconf browser
```

Should show all/most of the discoverable devices on your network. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

* [1] https://www.home-assistant.io/integrations/zeroconf/#configuration
* [2] https://wiki.nixos.org/wiki/Home_Assistant

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.41, NixOS, 26.11 (Zokor), 26.11.20260803.104240a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p9br0y2kmil5j5k85jczva3kdqy6hmnj-source`

### Notify maintainers

@dotlambda @hexa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565436
