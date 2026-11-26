From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antigravity-hub: terminal sandbox fails on NixOS (`localcert: no CA bundle found` / `exec /proc/self/exe: no such file or directory`)
Date: Thu, 26 Nov 2026 12:10:26 +0000
Message-ID: <593591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593591
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

On NixOS, every sandboxed terminal command in `antigravity-hub` fails immediately with:
```text
Command failed to run: connecting to sandbox server: read unix @->@: recvmsg: connection reset by peer.
```
In `~/.config/Antigravity/logs/language_server.log`, the embedded sandbox (`sbox`) fails during initialization with:

1. First:
   ```text
   sbox: installing certificate: localcert: no CA bundle found
   ```
   (Even when launching `antigravity` with `SSL_CERT_FILE` pointing directly to `/nix/store/.../ca-bundle.crt`, `localcert` ignores `SSL_CERT_FILE`.)

2. Once `/etc/ssl/certs/ca-certificates.crt` is materialized as a regular file instead of a symlink into `/etc/static` -> `/nix/store`, `sbox` gets past `localcert` and immediately fails one step later with:
   ```text
   sbox: exec /proc/self/exe: no such file or directory
   ```
### Root cause

`sbox` mounts standard FHS directories (`/usr`, `/etc`, etc.) read-only into the sandbox mount namespace, but does **not** mount `/nix` (or `/run/current-system` / `/etc/static`):

- `/etc/ssl/certs/ca-certificates.crt` -> `/etc/static/ssl/certs/ca-certificates.crt` -> `/nix/store/.../ca-bundle.crt` becomes a dangling symlink inside the sandbox, causing `localcert: no CA bundle found`.
- `language_server` is patched by `autoPatchelfHook` with interpreter `/nix/store/...-glibc-.../lib/ld-linux-x86-64.so.2`. Without `/nix/store` mounted in the sandbox, `execve("/proc/self/exe", ...)` returns `ENOENT`.

### Workaround

According to the Antigravity docs, any path allowed under `read_file` is mounted read-only into the terminal sandbox.

1. In Antigravity, open **Settings → General → Global Permissions** (or **Permissions → This Computer**) and add `read_file` **Allow** rules for:
   - `/nix`
   - `/run/current-system`
   - `/etc/static`

   *(If `localcert` still complains about the CA bundle symlinks, materializing them in NixOS config via `environment.etc."ssl/certs/ca-certificates.crt".mode = "0444";` also resolves it while preserving `security.pki.certificateFiles`.)*

With those read-only rules in place, sandboxed commands execute normally without bypassing the sandbox.

### Steps to reproduce

Tell gemini to try to run any sandboxed command.

### Minimal reproducer
```nix

```
### Expected behaviour

Sandboxed commands execute successfully.

### Screenshots

https://github.com/user-attachments/assets/e05bf8c4-e14f-455e-a70c-7e4f01cbeec9

### Relevant log output
```console
sbox: installing certificate: localcert: no CA bundle found

connecting to sandbox server: read unix @->@: recvmsg: connection reset by peer
```
### Additional context

Since `sbox` is compiled into the closed-source `language_server` binary and Antigravity does not currently expose a CLI flag or environment variable for default sandbox read mounts, this likely needs an upstream fix (mounting `/nix` read-only if present and/or respecting `SSL_CERT_FILE`). Opening this issue to document the problem and workaround for other NixOS users.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.64, NixOS, 26.05 (Yarara)`
- package: `antigravity-hub` `2.32.1`

### Notify maintainers

@BohdanTkachenko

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
GitHub: https://github.com/NixOS/nixpkgs/issues/593591
