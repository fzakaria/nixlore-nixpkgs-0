From: "ChandlerSwift" <ChandlerSwift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-network-displays: Missing glib-networking dependency?
Date: Sun, 22 Mar 2026 02:27:28 +0000
Message-ID: <502092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502092
X-GitHub-Login: ChandlerSwift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

gnome-network-displays seems to rely on `glib-networking` for TLS, which isn't a dependency.

### Steps to reproduce

```console
$ G_MESSAGES_DEBUG=all gnome-network-displays
[…]
(gnome-network-displays:73925): GLib-GIO-DEBUG: 20:59:57.425: _g_io_module_get_default: Found default implementation dummy (GDummyTlsBackend) for ‘gio-tls-backend’

(gnome-network-displays:73925): Gnd-WARNING **: 20:59:57.425: CcComm: Failed to create TLS connection:
```
but I get a bit farther with this:
```console
$ GIO_EXTRA_MODULES=$GIO_EXTRA_MODULES:/nix/store/x1kw7kh9mfyiyib08zi2vai78j720fgq-glib-networking-2.80.1/lib/gio/modules G_MESSAGES_DEBUG=all gnome-network-displays
(gnome-network-displays:77793): GLib-GIO-DEBUG: 21:19:19.646: _g_io_module_get_default: Found default implementation gnutls (GTlsBackendGnutls) for ‘gio-tls-backend’
```
(I'm still currently failing to connect, but I suspect that's a separate issue!)

I'm assuming that we're missing a reference to the gnutls module in `glib-networking`, but I'm not exactly sure how to add that, hence this being an issue and not a PR!

### Expected behaviour

Should not fail on TLS connection

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05pre963459.f59e980846fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/r9h02bgvslx68k9irb924cqsaqwnv5a2-nixos/nixos`

### Notify maintainers

@doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502092
