From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kanboard: LDAP settings are not correctly quoted
Date: Sun, 27 Jul 2025 10:28:07 +0000
Message-ID: <428814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428814
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

If a value in `config.services.kanboard.settings` contains an equal sign, the generated phpfpm-kanboard.conf will not quote those values correctly. This makes it practically impossible to configure LDAP integration without workarounds.

### Steps to reproduce

```nix
config.services.kanboard.settings.LDAP_USER_BASE_DN = "ou=users,dc=example,dc=com";
```

leads to:

```shellSession
$ grep LDAP_USER_BASE_DN /nix/store/*-phpfpm-kanboard.conf
env[LDAP_USER_BASE_DN] = ou=users,dc=example,dc=com
```

instead of:


```shellSession
$ grep LDAP_USER_BASE_DN /nix/store/*-phpfpm-kanboard.conf
env[LDAP_USER_BASE_DN] = "ou=users,dc=example,dc=com"
```

### Expected behaviour

see above

### Screenshots

_No response_

### Relevant log output

```console
$ sudo journalctl -fu phpfpm-kanboard
Jul 27 12:10:30 bet php-fpm[23568]: PHP:  syntax error, unexpected '=' in Unknown on line 1
Jul 27 12:10:30 bet php-fpm[23568]: [27-Jul-2025 12:10:30] ERROR: failed to load configuration file '/nix/store/iz65c38y5vrb3iwli7p3462damcknws2-phpfpm-kanboard.conf'
Jul 27 12:10:30 bet php-fpm[23568]: [27-Jul-2025 12:10:30] ERROR: FPM initialization failed
Jul 27 12:10:30 bet systemd[1]: phpfpm-kanboard.service: Main process exited, code=exited, status=78/CONFIG
```

### Additional context

It's entirely possible that this is generic issue with PHPFPM, in which case please feel free to redirect this issue to the appropriate upstream module.

This issue is not a dealbreaker because it is possible to do the quoting manually as a workaround:

```nix
config.services.kanboard.settings.LDAP_USER_BASE_DN = "\"ou=users,dc=example,dc=com\"";
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.807027.3ff0e34b1383`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(stefan): `""`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/4s5cw79sxd318a9lcch3lr45knv5fcnd-nixos-25.05/nixos`

### Notify maintainers

@yzx9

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428814
