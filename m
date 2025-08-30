From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lldap: User password check ignores environment variable
Date: Sat, 30 Aug 2025 14:26:33 +0000
Message-ID: <438631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438631
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The lldap module now forces you to set either `services.lldap.settings.ldap_user_pass` or `services.lldap.settings.ldap_user_pass_file`. However, I'm setting the file using the `LLDAP_LDAP_USER_PASS_FILE` environment variable, and the check function ignores this.

### Steps to reproduce

1. Unset the `services.lldap.settings.ldap_user_pass_file` and `services.lldap.settings.ldap_user_pass` options.
2. Add the path to the user password file using the relevant environment variable: `services.lldap.settings.environment.LLDAP_LDAP_USER_PASS_FILE`.
3. Try to build the system.

### Expected behaviour

The system should build without any complaints

### Screenshots

_No response_

### Relevant log output

```console
error:
       Failed assertions:
       - lldap: Default admin user password must be set. Please set the `ldap_user_pass` or better the `ldap_user_pass_file` setting.
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."raime".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

I'm loading the file containing the user password using systemd credentials (https://systemd.io/CREDENTIALS/), which does not place it in a well-known path. I have to specify the path using either the environment variable `$CREDENTIALS_DIRECTORY`, which is a directory containing all the credentials for this service, or use `%d` in systemd definitions to denote the same.

Therefore, I don't have an absolute path that I can specify for `services.lldap.settings.ldap_user_pass_file`. Further, I'm using NixOS containers, so systemd credentials is the only way for me to load SOPS secrets without manually handling permissions for those secrets.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250828.dfb2f12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source`

### Notify maintainers

@ibizaman @bendlas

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438631
