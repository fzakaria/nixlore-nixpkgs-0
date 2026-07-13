From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sublime4: plugin_host-3.8 crash
Date: Mon, 13 Jul 2026 13:02:01 +0000
Message-ID: <541440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541440
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On startup, sublime shows an error message saying the plugin host has crashed. The basic editing works, but no plugins are loaded and you can't even open your settings file.

### Steps to reproduce

Open sublime, either normally or in `--safe-mode`.

### Expected behaviour

Sublime starts up normally and plugins are loaded.

### Screenshots

_No response_

### Relevant log output

```console
startup, version: 4200 linux x64 channel: stable
executable: /nix/store/3zika5clc1dsfz0sa5yrcihkmc2aph0p-sublimetext4-bin-4200/.sublime_text-wrapped
application: /nix/store/3zika5clc1dsfz0sa5yrcihkmc2aph0p-sublimetext4-bin-4200
working dir: ~
packages path: ~/.config/sublime-text/Packages
state path: ~/.config/sublime-text/Local
zip path: /nix/store/3zika5clc1dsfz0sa5yrcihkmc2aph0p-sublimetext4-bin-4200/Packages
zip path: ~/.config/sublime-text/Installed Packages
ignored_packages: ["Vintage"]
pre session restore time: 0.178997
startup time: 0.231164
first paint time: 0.282067
plugin host 3.3 is disabled
error: plugin_host-3.8 has exited unexpectedly, some plugin functionality won't be available until Sublime Text has been restarted
```

### Additional context

I have `"disable_plugin_host_3.3": true` in my config, and have for a while. This problem only started after I updated NixOS to a version including https://github.com/NixOS/nixpkgs/pull/531298 and removed `openssl-1.1.1w` from my `permittedInsecurePackages`. Before this version, Sublime was still starting up with `plugin host 3.3 is disabled`. I'm pretty sure that PR is the cause of this. I noticed someone worked around this by re-adding OpenSSL 1.1.1 to sublime's `rpath` in https://github.com/Rayzeq/nixos-config/commit/50d1e16b379d31a8ffac8a8d1e414819a9bece6e.

Note that I'm using the version of sublime from the unstable channel.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260712.569d578`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/0vm9kjjc1k72ck5cm0rg5hb2wv2b78mc-source`

### Notify maintainers

@jtojnar
@wmertens
@demin-dmitriy
@zimbatm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541440
