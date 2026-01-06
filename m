From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Unstable "Switch Inhibitor" Failure
Date: Tue, 06 Jan 2026 17:56:12 +0000
Message-ID: <477507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477507
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running the latest NixOS unstable via a flake. I am unable to switch into a new configuration due to the new feature of "switch inhibitors." I have never run into this issue before.

Below is the error.  I don't know how to fix it as there is not enough documentation on this.
```
❯ nixos-rebuild switch
building the system configuration...
Checking switch inhibitors...
Found diff in switch inhibitors:

1,2d0
< /nix/store/9m6xh63j8mvragnhra8k7rchwxldcrry-systemd-258.2
< /nix/store/6b92wbixhx7dxmia7i3b3gh8kvhygr2v-dbus-1.14.10
\ No newline at end of file

The new configuration contains changes to packages that were
listed as switch inhibitors.

If you really want to switch into this configuration directly, then
you can set NIXOS_NO_CHECK=1 to ignore these pre-switch checks.

WARNING: doing so might cause the switch to fail or your system to become unstable.

Pre-switch check 'switchInhibitors' failed
Pre-switch checks failed
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/r8plbw1rczgs5zfpa7637dw2lw14q0xr-nixos-system-nixos-26.05.20260105.9f0c42f/bin/switch-to-configuration switch' returned non-zero exit status 1

```
Thank you.

@r-vdp  I think is the creator of this new feature.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477507
