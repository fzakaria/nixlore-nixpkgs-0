From: "P02-1010751281" <P02-1010751281@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: peazip: cannot change localization(soft link may incorrect)
Date: Wed, 30 Jul 2025 05:47:50 +0000
Message-ID: <429532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429532
X-GitHub-Login: P02-1010751281
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I try changing peazip localization option, but it did not work and still keep the default language.

### Steps to reproduce

1. open peazip.
3. click Options -> Localization.
4. click Misc -> Localization and chose any in options list.
5. click OK.

### Expected behaviour

For example, changing  the localization option to chs.txt, peazip will display Chinese Simplified.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I think that `ln -s $out/share/peazip $out/lib/peazip/res/share` might be `ln -s $out/share/peazip/* $out/lib/peazip/res/share`. The previous will make a soft link `$out/lib/peazip/res/share/peazip`  link to  `$out/share/peazip` . According to "DETAILS ABOUT RES/SHARE" in https://peazip.github.io/peazip-sources.html, the translation files should be under `$out/lib/peazip/res/share/lang`.

I try this following to fix:
 ```
peazip = prev.peazip.overrideAttrs (
  finalAttrs: previousAttrs: {
    installPhase = previousAttrs.installPhase + ''
      rm $out/lib/peazip/res/share/peazip
      ln -s $out/share/peazip/* $out/lib/peazip/res/share
    '';
}
```
and it works.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250728.648f701`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/dws72c03fld2qk763wrlpahvp53sky6b-source`

### Notify maintainers

@auroraanna 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429532
