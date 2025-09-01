From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cosmic: `assertion 'GDK_IS_WAYLAND_DISPLAY (display)' failed` on Chromium and Electron apps
Date: Mon, 01 Sep 2025 19:02:40 +0000
Message-ID: <439294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439294
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

As per the title, since at least dc9637876d0dcc8c9e5e22986b857632effeb727 (first commit my Flake locked on in which I noticed the issue) Chromium and Electron applications (e.g., Spotify, Insomnia, AnyType) crash with the `[2989:0901/202728.439664:ERROR:browser_main_loop.cc(276)] Gdk: gdk_wayland_display_get_wl_display: assertion 'GDK_IS_WAYLAND_DISPLAY (display)' failed` error, and the only way to start them is by unsetting GTK_IM_MODULE with `env -u GTK_IM_MODULE <app_name>`.

### Steps to reproduce

1. Try to start Chromium or an Electron application while running a Cosmic session
2. See that it hangs after logging the `[2989:0901/202728.439664:ERROR:browser_main_loop.cc(276)] Gdk: gdk_wayland_display_get_wl_display: assertion 'GDK_IS_WAYLAND_DISPLAY (display)' failed` error

### Expected behaviour

The application should start normally

### Screenshots

N/A

### Relevant log output

N/A

### Additional context

If relevant, Cosmic is installed through the `services.desktopManager.cosmic.enable` option and configured using Cosmic-Manager (though disabling it produces no effect on the issue, so it shouldn't be caused by it).

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.16.3-zen1, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`
- nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`

### Notify maintainers

@a-kenji @ahoneybun @drakon64 @griffi-gh @HeitorAugustoLN @nyabinary @Pandapip1 @alyssais @thefossguy @michaelBelsanti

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439294
