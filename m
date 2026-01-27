From: "AlexNabokikh" <AlexNabokikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM ignores hyprland-uwsm session and defaults to standard hyprland
Date: Tue, 27 Jan 2026 09:52:22 +0000
Message-ID: <484328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484328
X-GitHub-Login: AlexNabokikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When enabling Hyprland with UWSM (`programs.hyprland.withUWSM = true;`) and using GDM as the display manager, the session launched is the standard `hyprland` session rather than `hyprland-uwsm`.

This bypasses the UWSM wrapper, causing critical failures for user services configured via systemd, as the environment is not correctly initialized for them.

### Steps to reproduce

1.  On **NixOS Unstable**, configure the system with GDM and Hyprland+UWSM:
    ```nix
    services.displayManager.gdm.enable = true;
    
    programs.hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    ```
2.  Rebuild and reboot.
3.  Log in via GDM.
4.  Observe that the session started is raw Hyprland, not the UWSM-wrapped session.

### Expected behaviour

GDM should respect the session selection and launch `hyprland-uwsm` to ensure proper systemd integration.

### Additional context

- **Channel:** NixOS Unstable
- **Config Reference:** [https://github.com/AlexNabokikh/nix-config](https://github.com/AlexNabokikh/nix-config)
- **Troubleshooting attempts:**
    - Setting `services.displayManager.defaultSession = "hyprland-uwsm";` had no effect.
    - Attempting to modify `/var/lib/AccountsService/users/` did not resolve the issue.
- **Isolation:** This issue appears to be specific to GDM. When switching the display manager to other options (e.g., SDDM or greetd), `hyprland-uwsm` launches correctly.
- **Related references:** I noticed recent changes to Hyprland-UWSM discussed in [Issue #476375](https://github.com/NixOS/nixpkgs/issues/476375), though I am unsure if this GDM behavior is a direct regression from that.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`

### Notify maintainers

@fufexan 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484328
