From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tiddlywiki: fails to start service (wrong path to node wrapper)
Date: Fri, 28 Nov 2025 21:04:52 +0000
Message-ID: <466058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466058
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Service fails to start`Failed to start TiddlyWiki nodejs server.`.


### Steps to reproduce

Somewhere in `configuration.nix`:

```nix
{ ... }:
{
  services.tiddlywiki = {
    enable = true;
    listenOptions = {
      host = "0.0.0.0";
    };
  };
}
```

### Expected behaviour

Normal start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

From `/etc/systemd/system/tiddlywiki.service`

```ini
ExecStart=/nix/store/xqqmzkcv4wibkwf7mkknjdj1q1sccb63-tiddlywiki-5.3.8/lib/node_modules/.bin/tiddlywiki /var/lib/tiddlywiki --listen  'host=0.0.0.0' 
```

But location of wrapper apparently moved.

```bash
find /nix/store/xqqmzkcv4wibkwf7mkknjdj1q1sccb63-tiddlywiki-5.3.8 -name tiddlywiki
```
```plain
/nix/store/xqqmzkcv4wibkwf7mkknjdj1q1sccb63-tiddlywiki-5.3.8/bin/tiddlywiki
/nix/store/xqqmzkcv4wibkwf7mkknjdj1q1sccb63-tiddlywiki-5.3.8/lib/node_modules/tiddlywiki
/nix/store/xqqmzkcv4wibkwf7mkknjdj1q1sccb63-tiddlywiki-5.3.8/lib/node_modules/tiddlywiki/plugins/tiddlywiki
/nix/store/xqqmzkcv4wibkwf7mkknjdj1q1sccb63-tiddlywiki-5.3.8/lib/node_modules/tiddlywiki/plugins/tiddlywiki/codemirror-mode-x-tiddlywiki/files/mode/tiddlywiki
/nix/store/xqqmzkcv4wibkwf7mkknjdj1q1sccb63-tiddlywiki-5.3.8/lib/node_modules/tiddlywiki/themes/tiddlywiki
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11.20251124.a320ce8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(mykola): `"nixpkgs-unstable-21.11pre310022.14b0f20fa1f"`
 - channels(root): `"nixos-21.11.334684.1158f346391"`
 - nixpkgs: `/nix/store/mj8s60rh7ramcjvq2ipaks1wxsmzkxh6-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/466058
