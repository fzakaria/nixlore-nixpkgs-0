From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxpwa: no text on menu/ no menu
Date: Thu, 15 Jan 2026 12:59:23 +0000
Message-ID: <480364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480364
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

no text on firefoxpwa banner;cannot see dropdown menu

### Steps to reproduce

configure home-manager
```

  programs.firefoxpwa =
    # https://github.com/skiletro/erebus/blob/907d48452890768264733c194b25728582b87552/modules/home/pwa.nix#L29C11-L52C7
    let
      genUlid =
        string:
        "0123456789${
          lib.pipe (builtins.hashString "md5" string) [
            (builtins.substring 0 16)
            lib.toUpper
          ]
        }";

      mkWebapp =
        name: cfg:
        lib.nameValuePair "${genUlid cfg.url}" {
          sites."${genUlid cfg.manifestUrl}" = {
            inherit name;
            inherit (cfg) url manifestUrl;
            desktopEntry = {
              enable = true;
              inherit (cfg) categories icon;
            };
          };
        };
    in
    {
      enable = true;
      profiles = lib.mapAttrs' mkWebapp {
        "ChatGPT" = {
          url = "https://chatgpt.com/";
          manifestUrl = "https://chatgpt.com/data/manifest.json";
          categories = [ "Network" ];
          icon = pkgs.fetchurl {
            url = "https://upload.wikimedia.org/wikipedia/commons/thumb/6/66/OpenAI_logo_2025_%28symbol%29.svg/1280px-OpenAI_logo_2025_%28symbol%29.svg.png";
            sha256 = "sha256-PO3Bl6IS3vq4aP+wsy9sA86a41lyss5yHl9b0FzwXyQ=";
          };
        };
      };
    };
```
open the pwa

try to open drop down menu
try to enter password

### Expected behaviour

can see drop down menu

### Screenshots

https://github.com/user-attachments/assets/52ec8242-a0ec-4250-a6d2-5ddd00b0f22d

https://github.com/user-attachments/assets/632d6d96-8bb3-45d9-8c8d-bb897ca567ef

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5-cachyos, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source`

### Notify maintainers

@camillemndn @pasqui23

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480364
