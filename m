From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow setting locale via localectl
Date: Mon, 23 Mar 2026 13:10:25 +0000
Message-ID: <502636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502636
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically same as #26469 but for locale via `localectl`

I think it would be nice if the user could freely set their preferred language and/or formatting at runtime.

For example, a new option could be added to the `nixos/modules/config/i18n.nix` module:
```nix
i18n.imperativeLocale = lib.mkEnableOption "imperative locale management via localectl";
...
# config
systemd.services.systemd-localed.environment = lib.optionalAttrs (!config.i18n.imperativeLocale) {
  NIXOS_STATIC_LOCALE = "1";
};
```
The patch at `pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch` would then be adjusted to disable locale management conditionally, similar to how `NIXOS_STATIC_TIMEZONE` is used there.

COSMIC DE, for example, includes tools such as [cosmic-initial-setup](https://github.com/pop-os/cosmic-initial-setup) and [cosmic-settings](https://github.com/pop-os/cosmic-settings), which provide a GUI to freely adjust timezone and language.

IMO, the NixOS COSMIC module could simply set these defaults (provided imperative locale support is added):
```nix
time.timeZone = null;
i18n.imperativeLocale = true;
```

Which would then remove the need for NixOS-specific compilation flags such as https://github.com/pop-os/cosmic-initial-setup/pull/64/changes#diff-294fa088fb0ea271c487889f06cf466f0fa6670fc861e8a45ad1f22881b0309e


As #26469 is already present, I think it's logical to allow similar functionality for locale.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502636
