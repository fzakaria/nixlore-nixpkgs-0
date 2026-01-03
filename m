From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run: add missing dependency libxshmfence
Date: Sat, 03 Jan 2026 16:26:46 +0000
Message-ID: <476643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476643
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Electron apps (e.g., https://github.com/lutzroeder/netron) seem to require this Xorg library (xorg.libxshmfence) as a dependency.

The [current appimage-run](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/build-support/appimage/default.nix) implementation seems to be missing this package. [This merge request](https://github.com/NixOS/nixpkgs/pull/118846) seemed to be the one that would solve this problem but it seems it never got applied.

This is used by several Appimage Linux apps and seems to be affecting several users: https://discourse.nixos.org/t/add-package-to-appimage-run-without-write-a-new-derivation/11888

As an override, the fix is simply:
```nix
environment.systemPackages = with pkgs; [
    (appimage-run.override {
      extraPkgs = pkgs: [ pkgs.xorg.libxshmfence ];
    })
  ];
```

So adding the package to the FHS should be enough.

### Notify Maintainers

@philiptaron 
@dasJ 
@melvyn2 
@LordGrimmauld 


I'm just notifying who has been active on the file recently, let me know if there is someone different I should notify or if this is an improper way, thanks a lot for the effort!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476643
