From: "ElseMelanore" <ElseMelanore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Username "else" is invalid - unexpected ELSE in config parsing
Date: Sun, 12 Apr 2026 19:28:53 +0000
Message-ID: <509356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509356
X-GitHub-Login: ElseMelanore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Platform
Intel CPU x86_64
Linux: KDE Plasma

## Additional information

During installation, i tried to use the username for the new user : "else"
The username else seems to be parsed improperly as an if - else statement by the parser.

This is quite funny, as my online username is usually Else Melanore.
I suppose i'll use another name, but this seems to show a very worrying syntax parsing error in the config system :joy: .

## Output

Output

After wiping the drives, the installer seems to start nix configs and throws the error :
```log
copying channel...
building the configuration in /tmp/calamares-root-u0qqog1o/etc/nixos/configuration.nix...
error:
       … while evaluating the attribute 'config.system.build.toplevel'
         at /nix/store/a2bcg6x8kncnwx4761rlp35hda39k0wr-nixos-25.11.9067.54170c54449e/nixos/lib/modules.nix:361:9:
          360|         options = checked options;
          361|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          362|         _module = checked (config._module);

       … while calling the 'seq' builtin
         at /nix/store/a2bcg6x8kncnwx4761rlp35hda39k0wr-nixos-25.11.9067.54170c54449e/nixos/lib/modules.nix:361:18:
          360|         options = checked options;
          361|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          362|         _module = checked (config._module);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: syntax error, **unexpected ELSE**, expecting ID or OR_KW or DOLLAR_CURLY or '"'
       at /tmp/calamares-root-u0qqog1o/etc/nixos/configuration.nix:70:15:
           69|   # Define a user account. Don't forget to set a password with ‘passwd’.
           70|   users.users.else = {
             |               ^
           71|     isNormalUser = true;
```
## Checklist

- [x] checked [latest Nix manual] \([source])
- [x] checked [open installer issues and pull requests] for possible duplicates

[latest Nix manual]: https://nix.dev/manual/nix/development/
[source]: https://github.com/NixOS/nix/tree/master/doc/manual/source
[open installer issues and pull requests]: https://github.com/NixOS/nix/labels/installer

---

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509356
