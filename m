From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roundcube: skin css is not compiled
Date: Tue, 13 Oct 2026 12:45:23 +0000
Message-ID: <573585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573585
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Served html often refers to css files as eg `skins/elastic/styles/styles.css`. However, the upstream complete tarball only contains `styles.less` and `styles.min.css`. Consequently, the css fetch gets a 404 and the skin doesn't work. There are 3 such files.

A workaround is:

```nix
        package = pkgs.roundcube.overrideAttrs (oldAttrs: {
          nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [ pkgs.lessc ];
          installPhase = oldAttrs.installPhase + ''
            (
              cd $out/skins/elastic/styles
              lessc styles.less styles.css
              lessc print.less print.css
              lessc embed.less embed.css
            )
          '';
        });
```

### Steps to reproduce

1. Install the roundcube service.
2. Set the skin to `"elastic"` via extraConfig:
    ```nix
      services.roundcube = {
        enable = true;
        extraConfig = ''
          $config['skin'] = 'elastic';
        '';
      };
    ```
3. Attempt to use it. Even the login page has broken css.

### Expected behaviour

The CSS resources should be served normally.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.05 (Yarara), 26.05.11767.7993f34ee47e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05, nixos-unstable"`
 - channels(matthew): `"android-nixpkgs"`
 - nixpkgs: `/nix/store/gfivvf7ps9041ykvalv314p8g3414vcl-nixos-26.05/nixos`
```

### Notify maintainers


@Vskilet @Ma27 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/573585
