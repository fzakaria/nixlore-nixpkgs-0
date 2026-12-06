From: "anton-rudeshko" <anton-rudeshko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dux-greeter: login fails when the cache is owned by the previous greeter user
Date: Sun, 06 Dec 2026 12:53:56 +0000
Message-ID: <598301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598301
X-GitHub-Login: anton-rudeshko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

After switching from the standalone Dux Greeter module to the Nixpkgs module, graphical login failed. Both used Dux Greeter 2.1.2. The service account changed from `greeter` to `dms-greeter`, but `/var/lib/dms-greeter/.cache` was still owned by `greeter:greeter` with mode `0700`.

### Steps to reproduce

1. Use the standalone Dux Greeter NixOS module with niri. Log in once so `/var/lib/dms-greeter/.cache` exists under `greeter:greeter`.
2. Replace the standalone module with `services.displayManager.dux-greeter.enable = true;` and `services.displayManager.dux-greeter.compositor.name = "niri";`. Keep the existing state directory.
3. Run `nixos-rebuild switch` and log out. The greeter exits before showing the login screen.

### Expected behaviour

The new greeter account can write to the existing cache and display the login screen.

### Screenshots

_No response_

### Relevant log output

```console
Error: extracting embedded UI: mkdir /var/lib/dms-greeter/.cache/dms-greeter-shell: permission denied
```

### Additional context

The module sets ownership on the parent directory, but its `chown` glob skips hidden entries. Changing ownership of `.cache`, `.config` and `.local` to `dms-greeter:dms-greeter` and restarting `greetd` restored login.

The standalone module fixed the reverse migration in https://github.com/duxlabs-dev/dux-greeter/commit/2b5b565c1a895facdc3ccde798f5967900dbf0bd. I can submit a PR with a regression test if useful.

I used OpenAI Codex to help diagnose the failure and draft this report.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/8pzpdfjsqyh9scmnn2irimk7iyfig9sr-source`

### Notify maintainers

@luckshiba @marcusramberg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598301
