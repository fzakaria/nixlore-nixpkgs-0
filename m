From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/services/desktop-managers/plasma6 : "Region & Language" system settings GUI menu doesn't work with `i18n`
Date: Sun, 29 Mar 2026 20:17:53 +0000
Message-ID: <504794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504794
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Locales installed through [`i18n`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/i18n.nix) aren't discoverable by the KDE Plasma System Settings GUI "Region & Language" menu

### Steps to reproduce

1. Set a distinguishable `i18n` configuration, such as mine :
  ```nix
    i18n = {
      extraLocaleSettings = {
        LANGUAGE = "en:fr";
  
        LC_ADDRESS = "fr_CH.UTF-8";
        LC_IDENTIFICATION = "fr_CH.UTF-8";
        LC_MEASUREMENT = "fr_CH.UTF-8";
        LC_MONETARY = "fr_CH.UTF-8";
        LC_NAME = "fr_CH.UTF-8";
        LC_NUMERIC = "fr_CH.UTF-8";
        LC_PAPER = "fr_CH.UTF-8";
        LC_TELEPHONE = "fr_CH.UTF-8";
        LC_TIME = "fr_CH.UTF-8";
      };
      extraLocales = [
        "fr_FR.UTF-8/UTF-8"
        "en_GB.UTF-8/UTF-8"
      ];
    };
  ```
2. Observe that after `nixos-rebuild boot` and reboot, it correctly outputs the correct environment variables and installed the according packages
  ```console
  $ locale -a
  C
  C.utf8
  en_GB.utf8
  en_US.utf8
  fr_CH.utf8
  fr_FR.utf8
  POSIX
  
  $ locale
  LANG=en_US.UTF-8
  LC_CTYPE="en_US.UTF-8"
  LC_NUMERIC=fr_CH.UTF-8
  LC_TIME=fr_CH.UTF-8
  LC_COLLATE="en_US.UTF-8"
  LC_MONETARY=fr_CH.UTF-8
  LC_MESSAGES="en_US.UTF-8"
  LC_PAPER=fr_CH.UTF-8
  LC_NAME=fr_CH.UTF-8
  LC_ADDRESS=fr_CH.UTF-8
  LC_TELEPHONE=fr_CH.UTF-8
  LC_MEASUREMENT=fr_CH.UTF-8
  LC_IDENTIFICATION=fr_CH.UTF-8
  LC_ALL=
  ```
3. If you don't have default Region & Language system settings yet, execute `rm ~/.config/plasma-localerc` to clean it from former states
4. Observe that the KDE Plasma system settings GUI is broken as my screenshots show

### Expected behaviour

A working KDE Plasma system settings GUI for region & languages

### Screenshots

1. Displaying "American English" everywhere even though it's incorrect https://github.com/user-attachments/assets/14026c45-95df-4ee1-95bf-3f9cfb8b4c4f
2. In each option, no other languages is available https://github.com/user-attachments/assets/76aa078c-a54c-48e9-a388-056e6f8e0cc5
3. But yet, the KDE Plasma internationalization is properly taking the value of my `LC_*` values. only the system settings GUI is broken https://github.com/user-attachments/assets/5cc806cf-279c-49d9-be72-7f98a0d19b86

### Relevant log output
```console

```
### Additional context

I might already have found the culprit but not sure yet:

When investigating https://invent.kde.org/plasma/plasma-workspace/-/tree/master/kcms/region_language, it seems it is because KDE's Region & Language KCM does not populate its choice lists from the shell locale environment but from `QLocale::matchingLocales`, which uses `GlibcLocaleConstructor`, then mapped to the KCM's own `display` and `localeName` values

And from `localelistmodel.cpp`, it just asks Qt for all matching locales, which then, under glibc mode, gets filtered through `GlibcLocaleConstructor::instance()->hasGlibcLocale(locale.name())`

**But** you can check that `GlibcLocaleConstructor` only checks `/usr/share/i18n/locales`, and if empty fallbacks to `localectl list-locales --no-pager` (which both are not working when using `i18n` alone)
```console
$ cat /usr/share/i18n/locales
cat: /usr/share/i18n/locales: No such file or directory

$ localectl list-locales

$ localectl list-locales --no-pager

```
### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.19.8-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Determinate Nix 3.17.1) 2.33.3`
- channels(root): `""`
- nixpkgs: `/nix/store/7zfii5hhdj5lhrv02bbsqj70vcgq3c0r-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504794
