From: "kevinholtkamp" <kevinholtkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/authelia: All secrets are globally readable in nix store
Date: Sat, 04 Jul 2026 11:58:05 +0000
Message-ID: <538350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538350
X-GitHub-Login: kevinholtkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

All authelia settings, including secrets, will be copied to the nix store and will be globally readable


### Steps to reproduce

The following authelia configuration:
```nix
services.authelia.instances."".secrets = {
  jwtSecretFile = /path/to/AUTHELIA_IDENTITY_VALIDATION_RESET_PASSWORD_JWT_SECRET_FILE
  storageEncryptionKeyFile = /path/to/AUTHELIA_SESSION_SECRET_FILE
  sessionSecretFile = /path/to/AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE
};
```

Will create a systemd-service with the following config:
```
[Service]
Environment="AUTHELIA_IDENTITY_VALIDATION_RESET_PASSWORD_JWT_SECRET_FILE=/nix/store/...-AUTHELIA_IDENTITY_VALIDATION_RESET_PASSWORD_JWT_SECRET_FILE"
Environment="AUTHELIA_SESSION_SECRET_FILE=/nix/store/...-AUTHELIA_SESSION_SECRET_FILE"
Environment="AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE=/nix/store/...-AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE"
```

And the respective files in the nix store will be globally readable

### Expected behaviour

Instead of copying the files to the nix store and settings the environment variables to the store paths, the environment variables should be set to the original path directly so that authelia reads the dynamically instead of at build time

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.13, NixOS, 26.05 (Yarara), 26.05.20260623.667d5cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/7isc1kmi35qlsqxb201hagr4zy9mkifw-source`

### Notify maintainers

@06kellyjac 
@nicomem 
@connor-grady 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538350
