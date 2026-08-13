From: "nierob" <nierob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intune-portal: login WebView fails TLS (OneAuth error 2604)
Date: Thu, 13 Aug 2026 08:28:24 +0000
Message-ID: <552207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552207
X-GitHub-Login: nierob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On a minimal WM setup (sway session), signing in through `intune-portal` fails immediately after HRD UI web navigation started with:
```
oneauth: , error:[0], httpStatus:[0], errorMessage:[(pii)]
oneauth: Generating description for errorCode 2604 subStatus 0
```
Running with `G_MESSAGES_DEBUG=all` shows the root cause in the WebView's network subprocess which fails to load TLS backend and use a dummy one:
```
(process:8802): GLib-GIO-DEBUG: 16:32:42.352: _g_io_module_get_default: Found default implementation dummy (GDummyTlsBackend) for ?gio-tls-backend?
```
the dummy implementation does not work at all, as the name suggests, and everything fails with 2604 connection error. Running `intune-portal` with exported:
```sh
GIO_EXTRA_MODULES=(nix-build '<nixpkgs>' -A glib-networking --no-out-link)/lib/gio/modules 
```
works. My current workaround is:
```nix
environment.sessionVariables.GIO_EXTRA_MODULES = ["${pkgs.glib-networking}/lib/gio/modules"];
```
### Steps to reproduce

Run `intune-portal` without gnome, just pure sway.

### Expected behaviour

GIO_EXTRA_MODULES should not be needed. `intune-portal` should have access to working TLS backend out of box.

AI (claude opus 4.8) suggests that it is missing usage of `wrapGAppsHook3` and `glib-networking`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260810.2fcb964`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/v3q54nkmkyvlrqihq7gjqpmsgan83049-source`

### Notify maintainers

@rhysmdnz could you look at that?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552207
