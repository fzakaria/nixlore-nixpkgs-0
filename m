From: "machitgarha" <machitgarha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/waybar: Custom modules do not have access to installed packages
Date: Wed, 16 Jul 2025 14:00:19 +0000
Message-ID: <425797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425797
X-GitHub-Login: machitgarha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I have enabled `waybar` using:

```nix
programs.waybar.enable = true;
```

With the default config and systemd user service, [custom modules](https://github.com/Alexays/Waybar/wiki/Module:-Custom) do not have access to installed packages, which makes them useless. Even the `#!/usr/bin/env sh` shebang does not work and your only option is to use `#!/bin/sh`.

The reason for this is obviously the `$PATH` environment variable.

### Steps to reproduce

1. Add `programs.waybar.enable = true;` and `programs.fish.enable = true;` to `/etc/nixos/configuration.nix`.
2. Create the file `~/.config/waybar/config.jsonc` with these contents:

    ```json
    {
        "height": 20,
        "modules-left": [
            "custom/test"
        ],
        "custom/test": {
            "exec": "$HOME/test",
            "format": "{text}"
        }
    }
    ```

3. Create the executable `~/.local/test` with the following content:

    ```fish
    #!/usr/bin/env fish

    echo 1
    ```

4. `chmod +x ~/.local/test`
5. Reload Waybar.

### Expected behaviour

Show the custom/test minimal module.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

There are some workarounds for this, one is:

```nix
systemd.user.services.waybar.path = [ "${pkgs.fish}" ];
# Or using systemd.user.services.waybar.environment
```

But I believe this should be the default behavior.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.05 (Warbler), 25.05.806273.650e572363c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nixos-25.05"`
 - nixpkgs: `/nix/store/3x68q0j63shg8nv5spx4i3mivdh71igs-nixos-25.05/nixos`


### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425797
