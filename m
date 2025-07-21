From: "Qwerty-Space" <Qwerty-Space@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/freshrss-extensions: Extensions Broken
Date: Mon, 21 Jul 2025 17:47:43 +0000
Message-ID: <427211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427211
X-GitHub-Login: Qwerty-Space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I've enabled the freshrss service, and attempted to install some extensions using the [recommended method](https://search.nixos.org/options?channel=unstable&show=services.freshrss.extensions&from=0&size=50&sort=relevance&type=packages&query=freshrss) and replicating the config [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/web-apps/freshrss/extensions/default.nix), but freshrss can't load any of the extension files.  They show as being installed, the metadata is there, but when I enable the extension, they don't work (see error below)

### Steps to reproduce

My config:
```nix
{ pkgs, config, lib, ... }:

let
  subdomain = "rss";

  official_extensions_version = "unstable-2024-04-27";
  official_extensions_src = pkgs.fetchFromGitHub {
    owner = "FreshRSS";
    repo = "Extensions";
    rev = "236f14f944b61ed788e95ffb613aa5e659adc961";
    hash = "sha256-QJlxrWzwwVrgCe/0jd3npXpXv4FOBSY7Y2Vd4C3mf3Y=";
  };
in
{
  services.freshrss = {
    enable = true;
    webserver = "caddy";
    virtualHost = "${subdomain}.example.com";
    baseUrl = "https://${subdomain}.example.com";
    passwordFile = "/run/secrets/freshrss";
    extensions = with pkgs.freshrss-extensions; [
      title-wrap
      youtube
    ] ++ [
      (pkgs.freshrss-extensions.buildFreshRssExtension {
        FreshRssExtUniqueId = "ThreePanesView";
        pname = "threepanesview";
        version = "1.14";
        src = pkgs.fetchFromGitLab {
          domain = "framagit.org";
          owner = "nicofrand";
          repo = "xextension-threepanesview";
          rev = "3863ec5e3c0acdc33f0378cb8985b20dc9c810b7";
          hash = "sha256-3dva36Wgia3/qJB1tH/7trja7KFY9DVrnCQwD6/dNPs=";
        };
      })
      (pkgs.freshrss-extensions.buildFreshRssExtension {
        FreshRssExtUniqueId = "TogglableMenu";
        pname = "toggleablemenu";
        version = "1.2";
        src = pkgs.fetchFromGitLab {
          domain = "framagit.org";
          owner = "nicofrand";
          repo = "xextension-togglablemenu";
          rev = "9b48be00b09b1009334e4b5ebd34360b192a49a5";
          hash = "sha256-K/nL2CyAVbmQ8/nDpQwNxAuoo3GQ4DZ4cpBtCn6OjT0=";
        };
      })
      (pkgs.freshrss-extensions.buildFreshRssExtension {
        FreshRssExtUniqueId = "ColorfulList";
        pname = "colorful-list";
        version = official_extensions_version;
        src = official_extensions_src;
        sourceRoot = "${official_extensions_src.name}/xExtension-ColorfulList";
      })
    ];
  };
}
```
### Expected behaviour

The extension would enable.  I should have three panes in the RSS view, a new button, etc etc.  None of them apply.

### Screenshots

Browser console error:
https://github.com/user-attachments/assets/2697d956-8f10-4c25-ab0f-9bf8f2acee6d

Opening the link in my browser:
https://github.com/user-attachments/assets/1ab5c3e0-0c8c-4462-9445-493430d95b1c

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-25.05.tar.gz, nixos"`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`
```
### Notify maintainers

@Stunkymonkey @mattchrist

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427211
