From: "legymhueck" <legymhueck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: veracrypt: xpm icon does not render in noctalia launcher
Date: Wed, 14 Oct 2026 20:51:39 +0000
Message-ID: <574140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574140
X-GitHub-Login: legymhueck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hi.
Noctalia launcher does not support xpm icon files and therefore does not show a proper launch icon.
The original veracrypt package has proper svg/png assets but they seem to be discarded during build.

Could you please include these svg/png app icons during build so that launchers render them?

Thanks
MicLeh

### Steps to reproduce

Install the stock veracrypt package and launch noctalia launcher

### Minimal reproducer

```nix

```

### Expected behaviour

Show correct package icon in launcher instead of generic no-icon

My fix:
# nixpkgs only ships a 256x256 .xpm and points the desktop entry at
# "veracrypt.xpm". Noctalia's icon resolver only handles .svg/.png, so the
# icon never resolves.
# To fix, I installed the upstream PNG/SVG set into hicolor and
# referenced the icon by name.
# I appended it to installPhase (not postInstall):
    # VeraCrypt overrides installPhase, which bypasses the postInstall hook.
    (
      veracrypt.overrideAttrs (old: {
        installPhase = (old.installPhase or "") + ''
          for size in 16 22 24 32 48 64 128 256 512; do
            install -Dm444 "Resources/Icons/VeraCrypt-''${size}x''${size}.png" \
              "$out/share/icons/hicolor/''${size}x''${size}/apps/veracrypt.png"
          done
          install -Dm444 "Resources/Icons/VeraCrypt.svg" \
            "$out/share/icons/hicolor/scalable/apps/veracrypt.svg"
          install -Dm444 "Resources/Icons/VeraCrypt-symbolic.svg" \
            "$out/share/icons/hicolor/symbolic/apps/veracrypt-symbolic.svg"
          substituteInPlace "$out/share/applications/veracrypt.desktop" \
            --replace-fail "Icon=veracrypt.xpm" "Icon=veracrypt"
        '';
      })
    )

I'm not adept at writing good code, but this fixed the issue.

### Screenshots

Look at expected behavior

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261011.7fd4004`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/r5l65vg4gi4dnx54zkwagfb8jmlqniy5-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574140
