From: "garretraziel" <garretraziel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system.nssModules does not work for getpwent enumeration, preventing SDDM from listing SSSD users
Date: Fri, 18 Sep 2026 10:59:44 +0000
Message-ID: <564552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564552
X-GitHub-Login: garretraziel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

On NixOS, an SSSD user can be resolved by a named NSS lookup but can be missing from passwd enumeration (`getpwent`), which prevents SDDM from showing the user in its user selector.

`services.sssd.enable` adds SSSD to `system.nssModules`. This makes `libnss_sss.so.2` available to `nsncd`, so named lookups work. However, passwd enumeration performed in-process by SDDM does not find `libnss_sss.so.2` unless the SSSD library directory is also in SDDM's `LD_LIBRARY_PATH`.

## Steps to reproduce

Configure SSSD with an LDAP identity provider, enable enumeration, and use SDDM. The relevant shape of the configuration is:

```nix
services.sssd = {
  enable = true;
  settings = {
    sssd = {
      services = "nss, pam";
      domains = "example.com";
    };
    "domain/example.com" = {
      id_provider = "ldap";
      ldap_uri = "ldaps://ldap.example.com";
      ldap_search_base = "dc=example,dc=com";
      enumerate = true;
    };
  };
};
```

After rebuilding and restarting/rebooting:

```console
$ getent passwd ldapuser
ldapuser:*:1000:100:Example User:/home/ldapuser:/run/current-system/sw/bin/bash

$ getent passwd | grep '^ldapuser:'
# no output

$ LD_LIBRARY_PATH=/nix/store/...-sssd-2.13.0/lib getent passwd | grep '^ldapuser:'
ldapuser:*:1000:100:Example User:/home/ldapuser:/run/current-system/sw/bin/bash
```

SSDM consequently shows only a username text field (possibly prefilled from the previous session), not a selectable user tile. The greeter uses passwd enumeration, so the successful named lookup is insufficient.

## Expected behavior

NSS modules configured through `system.nssModules` should be available to consumers of passwd enumeration, including SDDM. An enumerable SSSD user should appear in SDDM's user selector.

## Verified workaround

```nix
systemd.services.display-manager.environment.LD_LIBRARY_PATH =
  lib.makeLibraryPath [ pkgs.sssd ];
```

After rebuilding and rebooting, the LDAP/SSSD user appears in SDDM with the expected user tile and icon.

This workaround is deliberately scoped to the display manager. A proper fix likely belongs in the interaction between `system.nssModules`, `nsncd`, and services that perform in-process NSS enumeration.

## System information

- NixOS 26.05.20260916.4c78701 (Yarara)
- nixpkgs revision `4c7870105e7f1fdf9c48688c8d7efc21abf0688a`
- Nix 2.34.8
- SSSD 2.13.0
- SDDM 0.21.0
- Plasma 6.6.6
- Kernel 7.2.6
- x86_64-linux

## Related issues checked

- #230110 discusses `libnss_sss.so.2` visibility for programs installed through Nix, but not this NixOS/SDDM enumeration case.
- #94744 concerns SSSD PAM login failures.
- #218813 concerns an nsncd regression affecting lookups/PAM.

I did not find an existing issue covering this exact `getpwent`/SDDM behavior.

## Automation disclosure

This report was drafted with assistance from OpenAI Codex. I reproduced the issue, reviewed the report, and verified the workaround on the affected system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564552
