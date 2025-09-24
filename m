From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/i18n: Can't set default locale
Date: Wed, 24 Sep 2025 00:02:42 +0000
Message-ID: <445666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445666
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

My locale is `eo/UTF-8`. However when I set `i18n.defaultLocale = "eo/UTF-8";` in my configuration.nix, It complains: `Error: unsupported locales detected: eo/UTF-8/UTF-8` (i.e., with an additional `/UTF-8` appended which I did not append myself). It says "You should choose from the list above the error." And the list above the error shows a list of locales, one of which is `eo/UTF-8`. So I think this NixOS module is appending `/UTF-8` to try to be helpful, but it is in fact making it redundant. 

FWIW I've tried everything else: setting my `defaultLocale` to `eo`, sedding it to `eo.UTF-8`, etc, but nothing works. See Additional Context below. 

### Steps to reproduce

Set `i18n.defaultLocale = "eo/UTF-8";` in configuration.nix and note that it fails. 

### Expected behaviour

It should build my system with the correct locale. 

### Screenshots

_No response_

### Relevant log output

```console
See above description.
```

### Additional context

Here are lots of different configurations, and what does/doesn't work: 

```
  console.useXkbConfig = true;

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "eo.UTF-8";
    supportedLocales = [ "eo/UTF-8" "en_US.UTF-8/UTF-8" ];
  };
```

This works, but emits an warning about `supportedLocales` being deprecated.

```
evaluation warning: `i18n.supportedLocales` is deprecated in favor of `i18n.extraLocales`,
                    and it seems you are using `i18n.supportedLocales` and forgot to
                    include some locales specified in `i18n.defaultLocale`,
                    `i18n.extraLocales` or `i18n.extraLocaleSettings`.

                    If you're trying to install additional locales not specified in
                    `i18n.defaultLocale` or `i18n.extraLocaleSettings`, consider adding
                    only those locales to `i18n.extraLocales`.
```

```nix
  # console.useXkbConfig = true;
  i18n = {
    defaultLocale = "eo";
    defaultCharset = "UTF-8";
  };
```

This works, but my console now has a different keymap, which makes it hard to enter my login password.

```nix
  console.useXkbConfig = true;

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "eo.UTF-8";
    extraLocales = [ "eo/UTF-8" "en_US.UTF-8/UTF-8" ];
  };
```

This results in: 

```
       > Error: unsupported locales detected:
       > eo.UTF-8/UTF-8 \
       > You should choose from the list above the error.
       For full logs, run:
```

So it seems like it's auto-appending `UTF-8` to the locale, which is bad. 

```
  console.useXkbConfig = true;

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "eo";
    defaultCharset = "UTF-8";
  };
```

This results in: 

       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > unknown keysym 'leftquote'
       > unknown keysym 'leftquote'
       > unknown keysym 'leftquote'
       > unknown keysym 'leftquote'
       > unknown keysym 'leftquote'
       > unknown keysym 'leftquote'
       > unknown keysym 'left_double_quotation_mark'
       > lk_add_key called with bad keycode -1
       For full logs, run:
         nix log /nix/store/rj468yn68dppci0k22skvfsb98khny1v-keymap.drv

See my earlier issue #179607 from 2022. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20250921.554be64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/445666
