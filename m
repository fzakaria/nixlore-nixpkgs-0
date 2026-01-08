From: "dolphinau" <dolphinau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zammad: Missing gpg binary for gpg integration
Date: Thu, 08 Jan 2026 10:42:50 +0000
Message-ID: <478032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478032
X-GitHub-Login: dolphinau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using the nixos/zammad module, it is not possible to use the gpg integration.
The gpg command is missing.

### Steps to reproduce

Setup the zammad service with basic configuration:
```nix
{
  networking.firewall = {
    enable          = true;
    allowedTCPPorts = [ 3000 ];
  };

  services.zammad = {
    enable    = true;
    host      = "0.0.0.0";
    port      = 3000;
  };
}
```
Then, setup a new zammad account in the web service and go to Settings -> Integration GPG
The web app will complain that `gpg 2.2.0 or newer is required`
Click on *Add Key*, upload a random file and click *Add*.
The web app will fail with the error `gpg command not found`

### Expected behaviour

Zammad should have access to the gpg binary to use the GPG integration correctly

### Screenshots

On the GPG integration setting page:
https://github.com/user-attachments/assets/160dc90a-16f6-41f2-b897-d0bb32999df0

When trying to add a GPG key from the same setting page:
https://github.com/user-attachments/assets/e0cd218e-29e1-4abb-9d24-39783816362d

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 26.05 (Yarara), 26.05pre921317.16c7794d0a28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gs7d6p7y354qsw2hqa8v9qn817b945y8-nixos/nixos`

### Notify maintainers

@Radvendii @NetaliDev

---

**Note for maintainers:** I proposed PR [#478033](https://github.com/NixOS/nixpkgs/pull/478033) to fix the issue by adding a option in the zammad config to use gpg.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478032
