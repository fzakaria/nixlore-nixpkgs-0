From: "SeerLite" <SeerLite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/atd: doesn't use system timezone
Date: Wed, 24 Sep 2025 20:11:13 +0000
Message-ID: <445872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445872
X-GitHub-Login: SeerLite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Enabling atd via `services.atd.enable = 1`, atd doesn't seem to use the system timezone (configured in `time.timeZone`) and always uses UTC.

This doesn't affect usage when using a `at now + <offset>` expression, but does affect when using an absolute time like `at 20:00`. The worst about this is that there is no warning, it correctly says that the job is scheduled for 20:00 (despite it being another timezone!)

### Steps to reproduce

NixOS configuration:
```nix
{
    ...
    services.atd.enable = 1
    time.timeZone = "America/New_York"
    ...
}
```
Then as a user run:
```sh
echo | at now
```
### Expected behaviour

The output should contain the time of the defined timezone instead of UTC

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.05 (Warbler), 25.05.20250914.9a09444`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/805qxiz47zwd8hm35hbpk3ifr8slpj2r-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445872
