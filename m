From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/anubis: challenge for every request
Date: Wed, 31 Dec 2025 22:05:04 +0000
Message-ID: <475724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475724
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When using the anubis service:
```nix
      anubis.instances = {
        git = {
          settings = {
            TARGET = "unix://${config.services.forgejo.settings.server.HTTP_ADDR}";
          };
        };
      };
```
The service issues challenge for every request, which breaks some websites.

### Steps to reproduce

1. Enable `forgejo`
2. Enable anubis according to the above instance configuration
3. Use `caddy` or another proxy to map `unix/${config.services.anubis.instances.git.settings.BIND}` to an HTTP port
4. Visit the port, and observe that a challenge is issued for every request

### Expected behaviour

The challenge gets issued only once

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Also filed at https://github.com/TecharoHQ/anubis/issues/1375.

Notably if the Anubis version is rolled back to 1.23.1, the problem vanishes. In 1.24 seems like the exemption of verification for certain browsers has been removed, causing this problem.

### System metadata

The server is managed remotely
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error:
       … while calling the 'import' builtin
         at «string»:1:18:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at «string»:1:25:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
```
### Notify maintainers

(solved)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475724
