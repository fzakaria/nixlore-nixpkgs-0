From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vanilla-dmz: cursor links missing
Date: Thu, 16 Oct 2025 06:35:40 +0000
Message-ID: <452489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452489
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I tried to use the DMZ-Black cursor theme and noticed that firefox and thunderbird are not picking up the new theme properly. As pointed out in the Arch wiki, important file links might be missing from the theme and therefore it's not picked up by (gtk) applications.

### Steps to reproduce

1. Install vanilla-dmz theme. I did this by specifying `gtk.cursorTheme.name = "DMZ-Black";  gtk.cursorTheme.package = pkgs.vanilla-dmz; home.pointerCursor.name = "DMZ-Black"; home.pointerCursor.package = pkgs.vanilla-dmz;` in home manager.
2. Then, I also made sure that the gnome settings are pointing to the correct theme `gsettings set org.gnome.desktop.interface cursor-theme DMZ-Black`
3. And configured `~/.Xresources` to include `Xcursor.theme: DMZ-Black`
4. I also created a manual link `ln -s ~/.icons/DMZ-Black ~/.icons/Adwaita` due to another bug or a misconfiguration - `strace -f thunderbird` shows that it's somehow still expecting the cursor theme to live in the Adwaita folder. (This isn't relevant for this bug, it might just be of help if you have trouble changing the cursor theme).

When I start KDE applications, the theme is properly configured. However, `strace -f thunderbird` shows numerous missing cursor theme files, which causes the application to fall back on the default cursor theme. Just search for `/cursors/` in the output.

### Expected behaviour

Cursor theme should include all required files to use the theme in all applications

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I was able to fix the issue by manually creating the following links:

```bash
    ln -s bottom_left_corner sw-resize
    ln -s bottom_right_corner se-resize
    ln -s bottom_side s-resize
    ln -s left_ptr default
    ln -s left_side w-resize
    ln -s right_side e-resize
    ln -s top_left_corner nw-resize
    ln -s top_right_corner ne-resize
    ln -s top_side n-resize
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.11, NixOS, 25.05 (Warbler), 25.05.20251010.7e297dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/7wf5s8skd51jfiym9j6mahxdk6b4ka9b-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452489
