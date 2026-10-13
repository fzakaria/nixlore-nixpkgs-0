From: "Bauke" <Bauke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban: Dovecot jail does not work since dovecot2.service was removed
Date: Tue, 13 Oct 2026 08:45:38 +0000
Message-ID: <573528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573528
X-GitHub-Login: Bauke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

In https://github.com/NixOS/nixpkgs/commit/e323a8264448bc1b21ed5b0f321e9a695602d207 the `dovecot2.service` systemd alias was removed.

In the fail2ban derivation a substituteInPlace is done to replace `dovecot.service` with `dovecot2.service` (https://github.com/NixOS/nixpkgs/blob/7993f34ee47e28a3d607a525aadc6c94b73be728/pkgs/by-name/fa/fail2ban/package.nix#L56-L57), resulting in that enabling the dovecot jail now will silently do nothing.

### Steps to reproduce

1. Enable Dovecot and the fail2ban Dovecot jail
2. Check the fail2ban config and logs for which systemd unit it is matching against

```
grep journalmatch /etc/fail2ban/filter.d/dovecot.conf
```

```
sudo journalctl -u fail2ban.service --since today | grep '_SYSTEMD_UNIT=dovecot'
# fail2ban.filtersystemd[878213]: INFO [dovecot] Added journal match for: '_SYSTEMD_UNIT=dovecot2.service'
```

3. Check if that systemd unit actually exists

```
sudo systemctl status dovecot2.service
Unit dovecot2.service could not be found.
```

### Expected behaviour

The jail should use the correct systemd unit.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This can manually be fixed by setting a jail-level `journalmatch` in the meantime:

```
services.fail2ban.jails.dovecot = {
  enabled = true;
  settings = {
    journalmatch = "_SYSTEMD_UNIT=dovecot.service";
  };
};
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.05 (Yarara), 26.05.9592.21a67dc47014`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"agenix, nixos-26.05"`
 - nixpkgs: `/nix/store/a2f1kmyff3b2nkbnv49b94df8wmnkiy3-nixos-26.05/nixos`

### Notify maintainers

It appears there are no maintainers listed for fail2ban :(

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573528
