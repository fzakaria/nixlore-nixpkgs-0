From: "Lukezi104" <Lukezi104@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-calculator: currency exchange rates do not load
Date: Sun, 30 Aug 2026 16:08:30 +0000
Message-ID: <558094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558094
X-GitHub-Login: Lukezi104
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

GNOME Calculator 50.0 does not load currency exchange rates.

After clicking the refresh button in Currency Conversion mode, the interface keeps loading, but no exchange rates appear.

### Steps to reproduce

 1. Install `gnome-calculator` from Nixpkgs 26.05.
 2. Open GNOME Calculator.
 3. Switch to Conversion mode.
 4. Select Currency.
 5. Click the refresh button.
 6. Observe that the exchange rates do not load.

### Expected behaviour

GNOME Calculator should download the exchange rates and allow currency conversion.

### Screenshots

_No response_

### Relevant log output

```console
** (gnome-calculator:148061): WARNING **: 00:14:01.508: currency-provider.vala:207: Couldn't download IMF currency rate file: TLS support is not available

** (gnome-calculator:148061): WARNING **: 00:14:01.508: currency-provider.vala:207: Couldn't download ECB currency rate file: TLS support is not available

** (gnome-calculator:148061): WARNING **: 00:14:01.508: currency-provider.vala:207: Couldn't download UNT currency rate file: TLS support is not available

** (gnome-calculator:148061): WARNING **: 00:14:01.508: currency-provider.vala:207: Couldn't download BC-TWD currency rate file: TLS support is not available
```

### Additional context

An AI-assisted investigation suggested that this may be related to missing TLS support in the Nixpkgs package.

A similar Nixpkgs issue was previously fixed in #476875 and backported in #504987.

A local workaround that makes `glib-networking` available to GNOME Calculator restored currency exchange-rate downloads on my system. I do not understand Nix packaging well enough to independently verify the exact root cause, so maintainers should verify whether this is the same packaging regression.

Tested with:

- GNOME Calculator 50.0
- NixOS 26.05
- Nixpkgs revision `d57af924f160a5084293c71c2043f058bd1cdb60`

AI disclosure: OpenAI Codex (`gpt-5.6-sol`) assisted with troubleshooting and drafting this report. I reproduced the user-visible problem, confirmed that the local  workaround restored the feature, and reviewed this report before submission.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.1, NixOS, 26.05 (Yarara), 26.05.20260827.d57af92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p2zzpis4b9gr029pffclrgc4b696h4rc-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/558094
