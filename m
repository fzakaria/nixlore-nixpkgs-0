From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.python-roborock: Incompatible with home-assistant 2026.2.x, requires 2026.3.x
Date: Mon, 16 Mar 2026 12:57:25 +0000
Message-ID: <500395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500395
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

python-roborock requires home assistant 2026.3 which hasn't been updated yet. This causes vacuum entities to become unavailable, and thus unusable in home-assistant.

[Currently home-assistant is at 2026.2.3, which specifies python-roborock==4.8.0](https://github.com/home-assistant/core/blob/2026.2.3/requirements_all.txt#L2596-L2597)

The latest version that seems to work from my testing testing is 4.15.0

After this a breaking change was introduced that causes home-assistant 2026.2.3 to fail to work, however this is [fixed in 2026.3.0 where the package is updated to 4.17.1](https://github.com/home-assistant/core/blob/2026.3.0/requirements_all.txt#L2632-L2633)

I think this means we either need to override the home assistant package until it's updated, or downgrade python-roborock.

pyrate-limiter also appears to be required to be downgraded as the older versions require 3.x but nixpkgs now ships 4.x.

### Steps to reproduce

1. Enable Home Assistant
2. Add the roborock component
3. In the Home Assistant UI add a vacuum
4. Check the logs and see the error, and that the vacuum is unavailable.

### Expected behaviour

The vacuum should be available and no stack trace should appear.

### Screenshots

_No response_

### Relevant log output

```console
Traceback (most recent call last):
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/helpers/entity_platform.py", line 680, in _async_add_entities
    await self._async_add_entity(
        entity, False, entity_registry, config_subentry_id
    )
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/helpers/entity_platform.py", line 915, in _async_add_entity
    capabilities=entity.capability_attributes,
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/components/vacuum/__init__.py", line 285, in capability_attributes
    return {ATTR_FAN_SPEED_LIST: self.fan_speed_list}
                                 ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/components/roborock/vacuum.py", line 157, in fan_speed_list
    return self._device_status.fan_power_options
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'StatusTrait' object has no attribute 'fan_power_options'. Did you mean: 'fan_speed_options'?
```

### Additional context

[- PR that broke it here #495067](https://github.com/NixOS/nixpkgs/pull/495067)
There's a pending PR to update it again, which I will just ping for notice :) #500320 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260314.e802360`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/melody/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/melody/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/melody/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/melody/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0zqbw17irvj0c71wn6cjbmcg2v04gzvd-lix-2.94.0/share`
 - nixpkgs: `/nix/store/iyzvfr3ifmgaliazg1vc5jdsp0m760rk-source`

### Notify maintainers

@fabaff 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500395
