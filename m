From: "lucasfcnunes" <lucasfcnunes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dnscrypt-proxy: `settings.listen_addresses` does not merge across modules
Date: Fri, 22 May 2026 20:57:09 +0000
Message-ID: <523152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523152
X-GitHub-Login: lucasfcnunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue

When defining `services.dnscrypt-proxy.settings.listen_addresses` in multiple `.nix` modules, the values do not merge during evaluation. Instead, one definition overrides the other, even though users may reasonably expect list concatenation.

```nix
# a.nix
  services.dnscrypt-proxy.settings.listen_addresses = [ "127.0.0.2:53" ];

# b.nix
  services.dnscrypt-proxy.settings.listen_addresses = [ "127.0.0.3:53" ];

# and on...
```

Evaluating the configuration shows only one of the entries:

```sh
$ nix eval .#nixosConfigurations.'nixos-01'.config.services.dnscrypt-proxy.settings --json | yq -P
...
listen_addresses:
  - 127.0.0.2:53 # only one value is kept
  # - 127.0.0.3:53 # missing value
...
```


### Related code

https://github.com/NixOS/nixpkgs/blob/f83fc3c307e74bc5fd5adb7eb6b8b13ffd2a36e1/nixos/modules/services/networking/dnscrypt-proxy.nix#L24-L41


### Notes

This appears to be caused by the option being typed as `lib.types.attrs`, which results in attribute-level overriding rather than deep merging of nested lists. While this may be technically expected, it is surprising from a user perspective because other service options do merge lists across modules.

It may be worth clarifying the intended behavior or adjusting the option type so that list merging works consistently.


**System**

```sh
$ nixos-version
25.11.20260510.8fd9daa (Xantusia)
$ nix-channel --list
nixos https://nixos.org/channels/nixos-25.11
# simple vanilla/out-of-the-box usage of dnscrypt-proxy (no patching, no overriding, etc)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523152
