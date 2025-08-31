From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lldap: File permissions problem for the new required `ldap_user_pass_file` option
Date: Sun, 31 Aug 2025 10:45:17 +0000
Message-ID: <438857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438857
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The new required `ldap_user_pass_file` option expects a file that is readable by the lldap systemd service.

To do things in a secure way, one should create this file so that other users cannot read it.

However, since the lldap systemd service is configured with `DynamicUser = true` and no `lldap` user is created by the module, systemd dynamically creates a new user at runtime.
-> Thus, one cannot for example create a file readable only by the `lldap` user since this user does not exist.

One fix would be to create the `lldap` user (and group) in the NixOS module: since the systemd service is also configured with `User = "lldap"` and `Group = "lldap"`, systemd will use the existing user and group if they exist.
-> I have tested this by creating the `lldap` user and group, and everything seems to work

If that solution is chosen, it would also be nice to add `user` and `group` module options, like many other existing modules.

### Steps to reproduce

- Try to create a file readable by user and group `lldap` (`lldap:lldap` ownership and read-only permissions for the user)
- File is created with `root:root` ownership since `lldap:lldap` does not exist
- The `lldap` service fails to read the file as it cannot read it

### Expected behaviour

There is an easy way to create this file with restrictive permissions

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`
- nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438857
