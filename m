From: "Wasabi375" <Wasabi375@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: font-manager
Date: Thu, 27 Aug 2026 19:37:53 +0000
Message-ID: <557142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557142
X-GitHub-Login: Wasabi375
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

add font-manager to enviroment.systemPackages in a nixosSystem using the latest unstable.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343723204

### Relevant log output

```console
error: Cannot build '/nix/store/1yj9h1j4cy6ivngxyzka60da114zv0z4-font-manager-0.9.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/shnkplzgyh5ns1xny3n8sxn095g4kysd-font-manager-0.9.4
       Last 25 log lines:
       >    41 |         Gtk.EntryCompletion family_completion = new Gtk.EntryCompletion();
       >       |                                                     ^~~~~~~~~~~~~~~~~~~
       > ../src/font-manager/preferences/Substitutions.vala:41.29-41.45: warning: `Gtk.EntryCompletion' has been deprecated since 4.10
       >    41 |         Gtk.EntryCompletion family_completion = new Gtk.EntryCompletion();
       >       |                             ^~~~~~~~~~~~~~~~~
       > ../src/font-manager/preferences/Substitutions.vala:24.5-24.51: warning: `Gtk.ListStore' has been deprecated since 4.10
       >    24 |     internal Gtk.ListStore? family_completion_model = null;
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/font-manager/preferences/Substitutions.vala:28.43-28.55: warning: `Gtk.ListStore' has been deprecated since 4.10
       >    28 |             family_completion_model = new Gtk.ListStore(1, typeof(string));
       >       |                                           ^~~~~~~~~~~~~
       > ../src/font-manager/preferences/Substitutions.vala:32.30-32.33: warning: `Gtk.TreeIter' has been deprecated since 4.10
       >    32 |                 Gtk.TreeIter iter;
       >       |                              ^~~~
       > ../src/font-manager/preferences/Substitutions.vala:66.13-66.33: warning: `Gtk.Entry.set_completion' has been deprecated since 4.10
       >    66 |             target.set_completion(get_family_completion());
       >       |             ^~~~~~~~~~~~~~~~~~~~~
       > ../src/font-manager/Application.vala:88.17-88.53: warning: `Gtk.Settings.gtk_application_prefer_dark_theme' has been deprecated since 4.20
       >    88 |                 gtk.gtk_application_prefer_dark_theme = prefer_dark_theme;
       >       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > Compilation failed: 2 error(s), 22 warning(s)
       > [160/208] Compiling C object src/common/libvala-common.a.p/meson-generated_WaterfallSettings.c.o
       > [161/208] Compiling C object src/font-viewer/font-viewer.p/meson-generated_MainWindow.c.o
       > [162/208] Compiling C object src/font-viewer/font-viewer.p/meson-generated_Application.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/1yj9h1j4cy6ivngxyzka60da114zv0z4-font-manager-0.9.4.drv
```

### Additional context

This might be related to https://github.com/NixOS/nixpkgs/pull/556842 but I'm not sure

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260718.61b7c44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fh26k9i5639i5hp5lp0f1bxwzlrj40by-source`

### Notify maintainers


@romildo
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557142
