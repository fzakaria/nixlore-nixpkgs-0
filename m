From: "SJ-Fang23" <SJ-Fang23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpsoffice-cn: Cannot connect to Internet properly
Date: Thu, 18 Dec 2025 06:04:08 +0000
Message-ID: <471899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471899
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The wpsoffice-cn package installed via Nix home manager cannot connect to Internet, but the cloudsvr is working, meaning that user can sync documents but cannot do anything from AI to online template choosing. I tried to also install steam-run and launch wps with it. This brings the exact opposite effect, meaning that Internet connection in app works, but cloudsvr breaks down, meaning user can not longer sync documents (I suspect it is because the cloudsvr process cannot be automatically launched in steam-run environment).

I am using a Wayland compositor, but doesn't know if that is relevant.

I tried to go around the launch script and run the wps binary directly to get some logs, and it says:
```bash
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
UNICODEMAP_JP is cp932
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
```
the one running under steam-run says:
```bash
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
QObject::connect: No such slot ThreadResponseSampler::endSample()
QObject::connect: No such slot ThreadResponseSampler::onMainThreadResponse()
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
QObject::connect: No such slot KEntryControl::getSysContentMenuControledIdListFromKfpccomb()
QObject::killTimer: Timers cannot be stopped from another thread
QObject::killTimer: Timers cannot be stopped from another thread
QObject::~QObject: Timers cannot be stopped from another thread
QObject::~QObject: Timers cannot be stopped from another thread
UNICODEMAP_JP is cp932
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
QObject::connect: No such slot ThreadResponseSampler::endSample()
QObject::connect: No such slot ThreadResponseSampler::onMainThreadResponse()
QObject::connect: No such slot KEntryControl::getSysContentMenuControledIdListFromKfpccomb()
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
QObject::killTimer: Timers cannot be stopped from another thread
QObject::killTimer: Timers cannot be stopped from another thread
QObject::~QObject: Timers cannot be stopped from another thread
QObject::~QObject: Timers cannot be stopped from another thread
```
### Steps to reproduce

1. Install wpsoffice-cn using home manager
2. Launch it and try any cloud-based features

### Expected behaviour

WPS and cloudsvr both working

### Screenshots

When running directly without steam-run
https://github.com/user-attachments/assets/2234ac5e-bbc4-44a6-8f52-db72d6d99edf

When running using ```steam-run wps```
https://github.com/user-attachments/assets/7d64e77d-dbb9-4a6d-8592-9ac19d476ac8

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.0-42-generic, Kylin, 银河麒麟桌面操作系统V11, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.13.2) 2.32.4`
 - nixpkgs: `/nix/store/sxx303my1hxx6zrbcrpwgjgvp9n1gd8v-source`

### Notify maintainers

@chillcicada
@pokon548
@wineee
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
GitHub: https://github.com/NixOS/nixpkgs/issues/471899
