From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: module overwrites settings
Date: Sun, 27 Jul 2025 09:25:30 +0000
Message-ID: <428808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428808
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When using the given block in the configuration of the module, the module sets the gui settings using curl and overwrites the api key and gui address.

This is caused by using PUT in this line:
https://github.com/NixOS/nixpkgs/blob/3ff0e34b1383648053bba8ed03f201d3466f90c9/nixos/modules/services/networking/syncthing.nix#L247-L252

### Steps to reproduce

```nix
services.syncthing.settings.gui = {
  user = "admin";
  password = "password";
  insecureSkipHostcheck = true;
};
```

### Expected behaviour

Do not overwrite existing data, which should not be updated.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

According to the [official documentation](https://docs.syncthing.net/rest/config.html#rest-config-options-rest-config-ldap-rest-config-gui), it should use a PATCH request instead:
> GET returns the respective object, PUT replaces the entire object and PATCH replaces only the given child objects.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250718.f01fe91`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/4878dzkl1bdxv6wqavzy7bdracvl9q16-source`

### Notify maintainers

@Jayman2000 @jfly @h33p @Sveske-Juice 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428808
