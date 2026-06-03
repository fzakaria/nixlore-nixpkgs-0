From: "jws85" <jws85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/greetd: configuration switch from TOML to INI
Date: Wed, 03 Jun 2026 13:30:03 +0000
Message-ID: <527565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527565
X-GitHub-Login: jws85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

greetd switched from their prior TOML format to INI, apparently quite some time ago:
https://lists.sr.ht/~kennylevinsen/greetd-devel/%3C9bf809bb-c941-4672-8868-41d1e1d70b0b@arne.beer%3E

This can cause issues if Nix's TOML output incorporates multiple lines, as it'll create a multiline string as below, which breaks their parser:

```toml
[default_session]
command = """
/nix/store/5wpl6l86y4w7bdsc5s30qp7mpj4x6b03-greetd-0.10.3/bin/agreety
"""
```

In my case, it gave a confusing error message about an equals sign being expected "on line" and then it breaks hard enough that it didn't tell me what line.

Furthermore, the default config file name is now `greetd.conf`, not `config.toml` which was being read (with the INI-style parser) for backwards compatibility purposes.

It still isn't being documented; the last word on it was here:
https://lists.sr.ht/~kennylevinsen/greetd-devel/%3CDGHFGKA6RZ74.XA98PUY6NAW@rosiesworkshop.net%3E

### Steps to reproduce

- Set `services.greetd.enable = true`
- Not sure if you need to create a multiline `services.greetd.settings.default_session.command` but I had a multiline string like below
- Rebuild

Something like the below:
```nix
{
  services.greetd.enable = true;
  services.greetd.settings = {
    default_session.command = ''
      ${pkgs.tuigreet}/bin/tuigreet \
        --time \
        --asterisks \
        --remember-session
    '';
  };
}
```

I also tried setting the `default_session.command` to `${pkgs.greetd}/bin/agreety` as seen above in the process of trying to figure out where the issue was.

### Expected behaviour

greetd shows up and lets me log in

### Screenshots

_No response_

### Relevant log output

```console
# journalctl --unit greetd
Jun 02 22:52:51 nixos systemd[1]: Started greetd.service.
Jun 02 22:52:55 nixos greetd[1779]: expected equals sign on line, but found none
Jun 02 22:52:55 nixos systemd[1]: greetd.service: Main process exited, code=exited, status=1/FAILURE
Jun 02 22:52:55 nixos systemd[1]: greetd.service: Failed with result 'exit-code'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jws/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jws/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/jws/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jws/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jws/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@queezle 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527565
