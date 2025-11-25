From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/anubis: default values for BIND and METRICS_BIND fail the module's own assertions
Date: Tue, 25 Nov 2025 02:48:53 +0000
Message-ID: <464783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464783
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

I have a server using anubis like this:
```nix
anubis.instances."${anubisName}".settings = {
  TARGET = "http://127.0.0.1:${toString targetPort}";
  BIND = "127.0.0.1:${toString anubisPort}";
  BIND_NETWORK = "tcp";
  OG_PASSTHROUGH = false;
};
```
After updating to 25.11, the anubis module's runtime directory prefix assertion fails on METRICS_BIND, for which I'm using the default value because I super don't care about metrics:
```console
error:
Failed assertions:
- use the prefix "/run/anubis/anubis-<name>/" in services.anubis.instances.<name>.BIND and services.anubis.instances.<name>.METRICS_BIND
```
This is the module's default value:
```nix
METRICS_BIND = lib.mkOption {
  default = "/run/anubis/${instanceName name}-metrics.sock";
```
And this is the assertion screaming about it, obviously not looking for the same thing as the default:
```nix
    runtimeDirectoryPrefix = name: "/run/anubis/${instanceName name}/";
    # ...
    assertions =
      let
        validInstanceUnixSocketAddrs =
          { name, value }:
          lib.all (lib.hasPrefix (runtimeDirectoryPrefix name)) (unixSocketAddrs value.settings);
      in
      [
        {
          assertion =
            useLegacyRuntimeDirectory
            || lib.all validInstanceUnixSocketAddrs (lib.attrsToList enabledInstances);
          message = ''use the prefix "${runtimeDirectoryPrefix "<name>"}" in services.anubis.instances.<name>.BIND and services.anubis.instances.<name>.METRICS_BIND'';
        }
      ];
```
I fixed the problem by manually specifying a METRICS_BIND value to satisfy the assertion, which seems dumb but works:
```nix
anubis.instances."${anubisName}".settings = {
  TARGET = "http://127.0.0.1:${toString targetPort}";
  BIND = "127.0.0.1:${toString anubisPort}";
  BIND_NETWORK = "tcp";
  METRICS_BIND = "/run/anubis/anubis-${anubisName}/anubis-${anubisName}-metrics.sock";
  OG_PASSTHROUGH = false;
};
```
Is there a reason the default doesn't do the same already?

### Steps to reproduce

Use defaults for METRICS_BIND

### Expected behaviour

Default values shouldn't trip on their own assertions

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.05 (Warbler), 25.05.20251124.1c8ba8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/79nihxkkd2gix5y4ijf0zmyznx04lghn-source`

Builder system is still on 25.05 testing system outputs for 25.11. Flake input for ref:
```nix
nixpkgs = { url = "github:NixOS/nixpkgs/release-25.11"; };
```
### Notify maintainers

@soopyc @nullcubee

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464783
