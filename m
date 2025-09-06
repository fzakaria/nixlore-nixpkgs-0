From: "boredsquirrel" <boredsquirrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: polkit native privilege escalation
Date: Sat, 06 Sep 2025 16:10:19 +0000
Message-ID: <440701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440701
X-GitHub-Login: boredsquirrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-rebuild does not work without elevated privileges. When being ran as the user, it should request privilege elevation via polkit.

This is necessary so that it can be ran without sudo but still not require a password.

Currently the only way to do this seems to be setting setuid for nixos-rebuild

otherwise the output is
```
nixos-rebuild --flake /etc/nixos build
building the system configuration...
error:
       … while fetching the input 'path:/etc/nixos'

       error: cannot read directory "/etc/nixos/settings": Permission denied
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."PC".config.system.build.toplevel'' returned non-zero exit status 1.
```

If the program were polkit-native, one could grant a password exception like this:

```nix
security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
        if (action.id == "org.nixos.nixos-rebuild") {
            if (subject.isInGroup("wheel")) {
                return polkit.Result.YES;
            }
        }
    });
'';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440701
