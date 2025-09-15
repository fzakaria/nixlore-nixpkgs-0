From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/anki: ankiAddons.recolor fails to build
Date: Mon, 15 Sep 2025 01:05:42 +0000
Message-ID: <443035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443035
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

This is my anki config that installs and configures the recolor addon. This fails to build:
```nix
{
  config,
  pkgs,
  ...
}: {
  programs.anki.addons = with pkgs.ankiAddons; [
    (recolor.withConfig {
      config = {
        colors = {
          ACCENT_CARD = [
            "Card mode"
            "#${config.lib.stylix.colors.base0B}"
            "#${config.lib.stylix.colors.base0B}"
            "--accent-card"
          ];
          ACCENT_DANGER = [
            "Danger"
            "#${config.lib.stylix.colors.base08}"
            "#${config.lib.stylix.colors.base08}"
            "--accent-danger"
          ];
          ACCENT_NOTE = [
            "Note mode"
            "#${config.lib.stylix.colors.base0C}"
            "#${config.lib.stylix.colors.base0C}"
            "--accent-note"
          ];
          BORDER = [
            "Border"
            "#45475a"
            "#45475a"
            "--border"
          ];
          BORDER_FOCUS = [
            "Border (focused input)"
            "#${config.lib.stylix.colors.base0D}"
            "#${config.lib.stylix.colors.base0D}"
            "--border-focus"
          ];
          BORDER_STRONG = [
            "Border (strong)"
            "#585b70"
            "#585b70"
            "--border-strong"
          ];
          BORDER_SUBTLE = [
            "Border (subtle)"
            "#313244"
            "#313244"
            "--border-subtle"
          ];
          BUTTON_BG = [
            "Button background"
            "#313244"
            "#313244"
            "--button-bg"
          ];
          BUTTON_DISABLED = [
            "Button background (disabled)"
            "#313244"
            "#313244"
            "--button-disabled"
          ];
          BUTTON_HOVER = [
            "Button background (hover)"
            "#45475a"
            "#45475a"
            [
              "--button-gradient-start"
              "--button-gradient-end"
            ]
          ];
          BUTTON_HOVER_BORDER = [
            "Button border (hover)"
            "#585b70"
            "#585b70"
            "--button-hover-border"
          ];
          BUTTON_PRIMARY_BG = [
            "Button Primary Bg"
            "#2f67e1"
            "#2f67e1"
            "--button-primary-bg"
          ];
          BUTTON_PRIMARY_DISABLED = [
            "Button Primary Disabled"
            "#4484ed"
            "#4484ed"
            "--button-primary-disabled"
          ];
          BUTTON_PRIMARY_GRADIENT_END = [
            "Button Primary Gradient End"
            "#2544a8"
            "#2544a8"
            "--button-primary-gradient-end"
          ];
          BUTTON_PRIMARY_GRADIENT_START = [
            "Button Primary Gradient Start"
            "#2f67e1"
            "#2f67e1"
            "--button-primary-gradient-start"
          ];
          CANVAS = [
            "Background"
            "#${config.lib.stylix.colors.base00}"
            "#${config.lib.stylix.colors.base00}"
            [
              "--canvas"
              "--bs-body-bg"
            ]
          ];
          CANVAS_CODE = [
            "Code editor background"
            "#${config.lib.stylix.colors.base01}"
            "#${config.lib.stylix.colors.base01}"
            "--canvas-code"
          ];
          CANVAS_ELEVATED = [
            "Review"
            "#${config.lib.stylix.colors.base01}"
            "#${config.lib.stylix.colors.base01}"
            "--canvas-elevated"
          ];
          CANVAS_GLASS = [
            "Background (transparent text surface)"
            "#${config.lib.stylix.colors.base01}66"
            "#${config.lib.stylix.colors.base01}66"
            "--canvas-glass"
          ];
          CANVAS_INSET = [
            "Background (inset)"
            "#${config.lib.stylix.colors.base02}"
            "#${config.lib.stylix.colors.base02}"
            "--canvas-inset"
          ];
          CANVAS_OVERLAY = [
            "Background (menu & tooltip)"
            "#${config.lib.stylix.colors.base02}"
            "#${config.lib.stylix.colors.base02}"
            "--canvas-overlay"
          ];
          FG = [
            "Text"
            "#${config.lib.stylix.colors.base06}"
            "#${config.lib.stylix.colors.base06}"
            [
              "--fg"
              "--bs-body-color"
            ]
          ];
          FG_DISABLED = [
            "Text (disabled)"
            "#${config.lib.stylix.colors.base05}"
            "#${config.lib.stylix.colors.base05}"
            "--fg-disabled"
          ];
          FG_FAINT = [
            "Text (faint)"
            "#${config.lib.stylix.colors.base04}"
            "#${config.lib.stylix.colors.base04}"
            "--fg-faint"
          ];
          FG_LINK = [
            "Text (link)"
            "#${config.lib.stylix.colors.base0D}"
            "#${config.lib.stylix.colors.base0D}"
            "--fg-link"
          ];
          FG_SUBTLE = [
            "Text (subtle)"
            "#${config.lib.stylix.colors.base03}"
            "#${config.lib.stylix.colors.base03}"
            "--fg-subtle"
          ];
          FLAG_1 = [
            "Flag 1"
            "#${config.lib.stylix.colors.base08}"
            "#${config.lib.stylix.colors.base08}"
            "--flag-1"
          ];
          FLAG_2 = [
            "Flag 2"
            "#${config.lib.stylix.colors.base09}"
            "#${config.lib.stylix.colors.base09}"
            "--flag-2"
          ];
          FLAG_3 = [
            "Flag 3"
            "#${config.lib.stylix.colors.base0A}"
            "#${config.lib.stylix.colors.base0A}"
            "--flag-3"
          ];
          FLAG_4 = [
            "Flag 4"
            "#${config.lib.stylix.colors.base0B}"
            "#${config.lib.stylix.colors.base0B}"
            "--flag-4"
          ];
          FLAG_5 = [
            "Flag 5"
            "#${config.lib.stylix.colors.base0D}"
            "#${config.lib.stylix.colors.base0D}"
            "--flag-5"
          ];
          FLAG_6 = [
            "Flag 6"
            "#${config.lib.stylix.colors.base0C}"
            "#${config.lib.stylix.colors.base0C}"
            "--flag-6"
          ];
          FLAG_7 = [
            "Flag 7"
            "#c9cbff"
            "#c9cbff"
            "--flag-7"
          ];
          HIGHLIGHT_BG = [
            "Highlight background"
            "#${config.lib.stylix.colors.base0F}"
            "#${config.lib.stylix.colors.base0F}"
            "--highlight-bg"
          ];
          HIGHLIGHT_FG = [
            "Highlight text"
            "#${config.lib.stylix.colors.base0D}"
            "#${config.lib.stylix.colors.base0D}"
            "--highlight-fg"
          ];
          SCROLLBAR_BG = [
            "Scrollbar background"
            "#1e1e2e"
            "#1e1e2e"
            "--scrollbar-bg"
          ];
          SCROLLBAR_BG_ACTIVE = [
            "Scrollbar background (active)"
            "#313244"
            "#313244"
            "--scrollbar-bg-active"
          ];
          SCROLLBAR_BG_HOVER = [
            "Scrollbar background (hover)"
            "#${config.lib.stylix.colors.base00}"
            "#${config.lib.stylix.colors.base00}"
            "--scrollbar-bg-hover"
          ];
          SELECTED_BG = [
            "Selected Bg"
            "#313244"
            "#313244"
            "--selected-bg"
          ];
          SELECTED_FG = [
            "Selected Fg"
            "#${config.lib.stylix.colors.base0A}"
            "#${config.lib.stylix.colors.base0A}"
            "--selected-fg"
          ];
          SHADOW = [
            "Shadow"
            "#1e1e2e"
            "#1e1e2e"
            "--shadow"
          ];
          SHADOW_FOCUS = [
            "Shadow  =focused input)"
            "#${config.lib.stylix.colors.base0D}"
            "#${config.lib.stylix.colors.base0D}"
            "--shadow-focus"
          ];
          SHADOW_INSET = [
            "Shadow (inset)"
            "#11111b"
            "#11111b"
            "--shadow-inset"
          ];
          SHADOW_SUBTLE = [
            "Shadow (subtle)"
            "#181825"
            "#181825"
            "--shadow-subtle"
          ];
          STATE_BURIED = [
            "Buried"
            "#7f849c"
            "#7f849c"
            "--state-buried"
          ];
          STATE_LEARN = [
            "Learn"
            "#${config.lib.stylix.colors.base08}"
            "#${config.lib.stylix.colors.base08}"
            "--state-learn"
          ];
          STATE_MARKED = [
            "Marked"
            "#${config.lib.stylix.colors.base09}"
            "#${config.lib.stylix.colors.base09}"
            "--state-marked"
          ];
          STATE_NEW = [
            "New"
            "#${config.lib.stylix.colors.base0C}"
            "#${config.lib.stylix.colors.base0C}"
            "--state-new"
          ];
          STATE_REVIEW = [
            "Review"
            "#${config.lib.stylix.colors.base0D}"
            "#${config.lib.stylix.colors.base0D}"
            "--state-review"
          ];
          STATE_SUSPENDED = [
            "Suspended"
            "#${config.lib.stylix.colors.base06}"
            "#${config.lib.stylix.colors.base06}"
            "--state-suspended"
          ];
        };
        version = {
          major = 3;
          minor = 1;
        };
      };
    })
  ];
}
```

### Steps to reproduce

- Add `pkgs.ankiAddons.recolor` to `programs.anki.ankiAddons`
I did not use the `programs.anki` module until recently. I used to use `pkgs.anki.withAddons` (see here: https://nixos.wiki/wiki/Anki) . I'm not sure if that has anything to do with it.

### Expected behaviour

The recolor addon was supposed to build, alongside with a configuration.

### Screenshots

_No response_

### Relevant log output

```console
ln: failed to create symbolic link '/nix/store/7y6mq2147x6byqx3x17awyp5g1qkrx3c-anki-addons/recolor': File exists
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-rc5, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/9rpmv51382mpp25p1n8ghmwbm75kcyay-source`

### Notify maintainers

@trueNAHO 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443035
