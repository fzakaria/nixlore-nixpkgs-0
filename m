From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lldap: password set in environmentFile is ignored
Date: Sat, 17 Jan 2026 14:56:31 +0000
Message-ID: <481049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481049
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The module checks if an admin password is set by any of

- ldap_user_pass_file
- ldap_user_pass
- as a variable defined in environment option

However it can also be in the file defined with the option environmentFile, but this is not checked.
I couldn't figure out where or with what permissions ldap_user_pass_file needed to have, and didn't want the password to be in the nix store. So environmentFile seemed like a good option for it.
An assertion failure is triggered by the module.

### Steps to reproduce

Do not set any of the ldap_user_pass_file , ldap_user_pass or environment options, and instead define the admin password as LLDAP_LDAP_USER_PASS=password in a file pointed to by the environmentFile option.

### Expected behaviour

If the LLDAP_LDAP_USER_PASS variable is defined in the environmentFile file, then the assertion should not trigger

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is related to #438631 and #438857

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20260103.30a3c51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/65lvd2sgh752p580mk6016wdkk3w828j-source`

### Notify maintainers

Not sure who exactly, if anyone, maintains this. But last people to have touch it seem to be
@ibizaman , @rharish101 , @hesiod 
Sorry for the ping, but maybe someone can help here? 
Perhaps the assertion just needs to become a warning?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481049
