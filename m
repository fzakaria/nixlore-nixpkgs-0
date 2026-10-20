From: "Summanis" <Summanis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coolercontrol-gui: could not find QtWebEngineProcess/QtWebEngine Resources
Date: Tue, 20 Oct 2026 15:57:19 +0000
Message-ID: <576460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576460
X-GitHub-Login: Summanis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

coolercontrol fails to launch

### Steps to reproduce

1. build system with packages.coolercontrol.enable = true; (on nixos-unstable-small, probably nixos-unstable as well)
2. run coolercontrol in terminal

### Expected behaviour

The GUI should launch normally and allow system fan configuration.

### Relevant log output

```console
coolercontrol FATAL [default]: The following paths were searched for Qt WebEngine Process:
  /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/libexec/QtWebEngineProcess
  /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/bin/QtWebEngineProcess
  /nix/store/39d300nylvajwk3kql9q25zgrfnn8xy4-coolercontrol-5.0.1/bin/QtWebEngineProcess
but could not find it.
You may override the default search path by using QTWEBENGINEPROCESS_PATH environment variable.

coolercontrol FATAL [default]: The following paths were searched for Qt WebEngine resources:
  /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/resources
  /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0
  /nix/store/lfj7wg5brrfmljzdy9018xby590z72gq-coolercontrol-5.0.1/bin
  /home/user/.CoolerControl
but could not find any.
You may override the default search paths by using QTWEBENGINE_RESOURCES_PATH environment variable.
```

### Additional context

I was able to solve the issue with an overlay using overrideAttrs. 
Note: this was created with ChatGPT and I do not know if this is the optimal fix
```
(final: prev: {
      coolercontrol = prev.coolercontrol // {
        coolercontrol-gui =
          prev.coolercontrol.coolercontrol-gui.overrideAttrs (old: {
            nativeBuildInputs =
              (old.nativeBuildInputs or [ ])
              ++ [ final.makeWrapper ];

            postFixup = (old.postFixup or "") + ''
              wrapProgram "$out/bin/coolercontrol" \
                --set QTWEBENGINEPROCESS_PATH \
                  "${final.qt6.qtwebengine}/libexec/QtWebEngineProcess" \
                --set QTWEBENGINE_RESOURCES_PATH \
                  "${final.qt6.qtwebengine}/resources"
            '';
          });
      };
    })
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0-rc6-cachyos, NixOS, 26.11 (Zokor), 26.11.20261018.713b207`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.23.3) 2.35.3`
 - nixpkgs: `/nix/store/r5l65vg4gi4dnx54zkwagfb8jmlqniy5-source`

### Notify maintainers

@codifryed @OPNA2608 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576460
