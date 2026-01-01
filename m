From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: authelia
Date: Thu, 01 Jan 2026 17:12:59 +0000
Message-ID: <475965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475965
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I'm trying to setup authelia on my nixos server, but there seems to be no documentation for that service, besides the options <https://search.nixos.org/options?channel=25.11&query=services.authelia.instances.%3Cname%3E>.

using just those options listed I can't get the service to even start.
the systemctl logs tell me that quite a few options are missing, some of them seem even more important to know how to configure with nixos, like the storage.
I know, that `services.authelia.instances.<name>.settings` supports arbitrary keys, but I'm pretty sure that for most of those extra options, more needs to be done than just setting their value (I guess permissions and locations, if the file storage is used?)

service:
```nix
{self, pkgs, lib, ...}: {
  services.authelia.instances.main = {
    enable = true;
    settings = {
      theme = "dark";
      server.address = "tcp://127.0.0.1:2003/";
      default_2fa_method = "webauthn";
      log = {
        level = "debug";
        format = "text";
      };
    };
    secrets = {
      jwtSecretFile = config.sops.secrets."service/authelia/jwt_secret".path;
      storageEncryptionKeyFile = config.sops.secrets."service/authelia/encryption_key".path;
      oidcHmacSecretFile = config.sops.secrets."service/authelia/oidc/hmac_secret".path;
      oidcIssuerPrivateKeyFile = config.sops.secrets."service/authelia/oidc/jwks".path;
    };
  };
  sops.secrets = {
    "service/authelia/jwt_secret".owner = "authelia-main";
    "service/authelia/encryption_key".owner = "authelia-main";
    "service/authelia/oidc/hmac_secret".owner = "authelia-main";
    "service/authelia/oidc/jwks".owner = "authelia-main";
  };
}
```
logs:
```sh
Jan 01 18:00:17 1-hz systemd[1]: authelia-main.service: Control process exited, code=exited, status=1/FAILURE
Jan 01 18:00:17 1-hz systemd[1]: authelia-main.service: Failed with result 'exit-code'.
Jan 01 18:00:17 1-hz systemd[1]: Failed to start Authelia authentication and authorization server.
Jan 01 18:00:22 1-hz systemd[1]: authelia-main.service: Scheduled restart job, restart counter is at 35.
Jan 01 18:00:22 1-hz systemd[1]: Starting Authelia authentication and authorization server...
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]: Configuration parsed and loaded with errors:
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:          - authentication_backend: you must ensure either the 'file' or 'ldap' authentication backend is configured
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:          - access_control: 'default_policy' option 'deny' is invalid: when no rules are specified it must be 'two_factor' or 'one_factor'
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:          - session: option 'cookies' is required
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:          - storage: configuration for a 'local', 'mysql' or 'postgres' database must be provided
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:          - notifier: you must ensure either the 'smtp' or 'filesystem' notifier is configured
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:          - identity_providers: oidc: option 'clients' must have one or more clients configured
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]: Error: configuration validation failed
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]: Usage:
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:   authelia validate-config [flags]
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]: Examples:
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]: authelia validate-config
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]: authelia validate-config --config config.yml
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]: Flags:
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:   -h, --help   help for validate-config
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]: Global Flags:
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:   -c, --config strings                        configuration files or directories to load, for more information run 'authelia -h authelia config' (default [configuration.yml])
Jan 01 18:00:22 1-hz authelia-main-pre-start[246571]:       --config.experimental.filters strings   list of filters to apply to all configuration files, for more information run 'authelia -h authelia filters'
````

### Proposed solution
```markdown
Please add all options clearly to the module, that are required to get the service running (mvp), and validate that they are set during build.
```
### Notify maintainers

@dit7ya
@nicomem

`@jk` -> github says that handle has nothing to do with nixos, is it still accurate?? https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/security/authelia.nix#L481C5-L483C12

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475965
