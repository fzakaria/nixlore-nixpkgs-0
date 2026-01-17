From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keycloak.plugins.keycloak-discord: incompatible with keycloak 26.5.0
Date: Sat, 17 Jan 2026 20:10:10 +0000
Message-ID: <481137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481137
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)
- Unstable (26.05)

### Describe the bug

`keycloak-discord` 0.6.1 fails at runtime with Keycloak 26.5.0 due to a breaking change in the identity provider SPI. Keycloak throws `NoSuchMethodError` when processing the Discord callback.

The Keycloak 26.5.0 backport to `release-25.11` ([NixOS/nixpkgs#478087](https://github.com/NixOS/nixpkgs/pull/478087)) was merged recently, also breaking this plugin on 25.11.

### Steps to reproduce

Configure a NixOS system with Keycloak and the `keycloak-discord` plugin:
```nix
services.keycloak = {
  enable = true;
  plugins = with pkgs.keycloakPlugins; [
    keycloak-discord
  ];
  # ...
};
```
2. Start or restart the Keycloak service
3. Add a Discord identity provider in a realm
4. Attempt to authenticate via Discord

### Expected behaviour

The plugin provides a working Discord identity provider, i.e. going through that flow should redirect the user to Discord, allow them to authenticate, and then redirect them back.

### Screenshots

_No response_

### Relevant log output
```console
java.lang.NoSuchMethodError: 'void org.keycloak.broker.provider.BrokeredIdentityContext.setIdp(org.keycloak.broker.provider.IdentityProvider)'
```
### Additional context

Keycloak 26.5.0 refactored the private identity provider SPI. From the [upgrade guide](https://www.keycloak.org/docs/latest/upgrading/index.html#identity-provider-refactoring):

> The private SPI for identity providers has been refactored. This is to allow identity providers to support more use -cases than federated user authentication.
>
> For anyone implementing a custom federated user authentication identity provider and are not extending one provided by Keycloak or `AbstractIdentityProvider` you need to update your implementation to implement the new `UserAuthenticationIdentityProvider` interface (all methods remain the same, they have just been moved).

The current (and latest) version of `keycloak-discord` is 0.6.1, built for Keycloak 26.0.5. However, it's been working for me on Keycloak <= 26.4.7 and not on >= 26.5.0.

I assume [wadahiro/keycloak-discord](https://github.com/wadahiro/keycloak-discord) is unmaintained. The last release was November 2024 for Keycloak 26.0.5, and there are several serious issues that have gone unaddressed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source`

### Notify maintainers

@mkg20001 @ngerstle @talyz @NickCao @leona-ya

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481137
