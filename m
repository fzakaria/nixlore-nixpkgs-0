From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: termius: not working after removing kwallet
Date: Wed, 22 Apr 2026 16:24:39 +0000
Message-ID: <512453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512453
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I am currently using KDE Plasma 6 (Wayland). I removed KWallet because I dislike keyrings, but Termius uses KWallet for storing sessions. I am trying to replace this with D-Bus Secret Service and [pass-secret-service](https://github.com/grimsteel/pass-secret-service) to store these sessions in GPG. I created a daemon for pass-secret-service and attempted to run Termius. On the first run, it showed the standard message to delete the vault and resync. When I clicked the delete button, nothing happened. After restarting, the next run displayed a blue screen. I have tried many things to fix this, including deleting configs, fully uninstalling Termius, and reinstalling it, but nothing is working. Each time, it just shows a blue screen. I also tried running the pure .deb file with nix-ld, but the result is the same.

### Steps to reproduce

try run termius with D-Bus secret service on plasma6 ?

### Expected behaviour

working

### Screenshots

https://github.com/user-attachments/assets/1d802421-818a-46b6-9350-30c45608804c

### Relevant log output
```console
termius-app --disable-gpu 
[16589:0422/035132.076869:ERROR:object_proxy.cc(623)] Failed to call method: org.kde.KWallet.isEnabled: object_path= /modules/kwalletd: org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable [16589:0422/035132.076879:ERROR:kwallet_dbus.cc(100)] Error contacting kwalletd (isEnabled) [16589:0422/035132.076924:ERROR:object_proxy.cc(623)] Failed to call method: org.kde.KLauncher.start_service_by_desktop_name: object_path= /KLauncher: org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable [16589:0422/035132.076929:ERROR:kwallet_dbus.cc(72)] Error contacting klauncher to start kwalletd [16589:0422/035132.076962:ERROR:object_proxy.cc(623)] Failed to call method: org.kde.KWallet.close: object_path= /modules/kwalletd: org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable [16589:0422/035132.076966:ERROR:kwallet_dbus.cc(418)] Error contacting kwalletd (close)

journalctl --user -u pass-secret-service -f &
./opt/Termius/termius-app --disable-gpu --password-store=gnome-libsecret
[2] 80294 Apr 22 18:53:47 nixosHome systemd[2390]: Stopping Pass Secret Service... Apr 22 18:53:47 nixosHome systemd[2390]: Stopped Pass Secret Service. Apr 22 18:53:47 nixosHome systemd[2390]: Started Pass Secret Service. Apr 22 18:53:47 nixosHome pass-secret-service[66030]: [2026-04-22T15:53:47Z INFO  pass_secret_service] D-Bus session connection established. Unique name: :1.185 Apr 22 18:53:47 nixosHome pass-secret-service[66030]: [2026-04-22T15:53:47Z INFO  pass_secret_service] Acquired well-known name: org.freedesktop.secrets Apr 22 18:56:41 nixosHome systemd[2390]: Stopping Pass Secret Service... Apr 22 18:56:41 nixosHome systemd[2390]: Stopped Pass Secret Service. Apr 22 18:56:41 nixosHome systemd[2390]: Started Pass Secret Service. Apr 22 18:56:41 nixosHome pass-secret-service[80041]: [2026-04-22T15:56:41Z INFO  pass_secret_service] D-Bus session connection established. Unique name: :1.221 Apr 22 18:56:41 nixosHome pass-secret-service[80041]: [2026-04-22T15:56:41Z INFO  pass_secret_service] Acquired well-known name: org.freedesktop.secrets
```
### Additional context

overlay for pass-secret-service (original one use old python version)
```
final: prev: {
  pass-secret-service = prev.rustPlatform.buildRustPackage {
    pname = "pass-secret-service";
    version = "v0.7.0";

    src = final.fetchFromGitHub {
      owner = "grimsteel";
      repo = "pass-secret-service";
      rev = "3f9e2925b5a8d9fc81a8095b01dc16b5b663edd1";
      hash = "sha256-cBDGxF1ETyszwHZJwN8n+lwKcpOU8Xt1XTOGbUHj9UI=";
    };

    cargoHash = "sha256-Ko8LlgPG6kl+pZ47jrFnKdc+9i7/eh9DMRtG2SWQGjQ=";

    meta = {
      description = "Pass Secret Service (Rust implementation)";
      homepage = "https://github.com/grimsteel/pass-secret-service";
      license = prev.lib.licenses.gpl3Only;
      mainProgram = "pass-secret-service";
    };
  };
}
```
exact daemon
```
  systemd.user.services.pass-secret-service = { 
    description = "Pass Secret Service";
    after = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    wantedBy = [ "graphical-session.target" ];

    serviceConfig = {
      ExecStart = lib.mkForce [
        ""
        "${pkgs.pass-secret-service}/bin/pass-secret-service -n run-service"
      ];
      Restart = "on-failure";
      RestartSec = 3;
    };
  };
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.82, NixOS, 25.11 (Xantusia), 25.11.20260419.e07580d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/6db66vpld3nina2hjv4y4rdi67ckzs9j-source`

 - KDE Plasma Version: `"6.5.6"`
 - KDE Frameworks Version: `"6.20.0"`
 - Qt Version: `"6.10.2"`
 - Kernel Version: `"6.12.82 (64-bit)"`
 - Graphics Platform: `"Wayland"`
 - Processors: `"16 × AMD Ryzen 7 7800X3D 8-Core Processor"`
 - Memory: `"64 GiB of RAM (62.0 GiB usable)"`
 - Graphics Processor 1: `"NVIDIA GeForce RTX 4070 SUPER"`
 - Graphics Processor 2: `"AMD Ryzen 7 7800X3D 8-Core Processor"`

### Notify maintainers

@Rishik-Y @Th0rgal @Br1ght0ne

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512453
