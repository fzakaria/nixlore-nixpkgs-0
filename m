From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/homepage-dashboard: `ping` service property is broken
Date: Sat, 13 Sep 2025 08:12:52 +0000
Message-ID: <442569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442569
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Homepage supports an [optional `ping` property for services](https://gethomepage.dev/configs/services/#ping) to check the availability of an external host. Currently, this is broken when using `services.homepage-dashboard`, and always shows the service as down.

The issue is that `ping` is not available in the `homepage-dashboard` systemd service's path.

### Steps to reproduce

Here is a configuration snippet that replicates the issue:
```nix
{
  services.homepage-dashboard = {
    enable = true;
    services = [
      {
        "Google" = [
          {
            "Google" = {
              description = "Google";
              href = "https://google.com/";
              ping = "https://google.com/";
            };
          }
        ];
      }
    ];
  };
}
```
Google will show as down even though it's online (see screenshot below).

### Expected behaviour

The `ping` element should show the external host as available (assuming it's available).

### Screenshots

https://github.com/user-attachments/assets/13e4bac0-e276-479e-8375-272684ee0719

### Relevant log output
```console
Sep 13 07:51:41 nixos homepage[13256]: [2025-09-13T07:51:41.637Z] debug: <ping> Error attempting ping: [Error: ping.probe: there was an error while executing the ping program. . Check the path or permissions...]
```
### Additional context

To get the log above, you have to set the `LOG_LEVEL` environment variable to `debug`, for example:
```nix
{
  systemd.services.homepage-dashboard.serviceConfig.Environment = [
    "LOG_LEVEL=debug"
  ];
}
```
I observed this behavior on a NixOS-based server as well as on NixOS on Windows Subsystem for Linux.

### System metadata

(NixOS server)
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250905.8eb28ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0d4yli91f3ccz1jarw47dvd7nqnj0dj1-nixos/nixos`

(Windows Subsystem for Linux)
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20250910.ab0f360`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lpqpninahhpd5rxy4whbd8w92ibdda5f-hxbzqr7lw1wfjj9havkpjp65031iq10p-source`

### Notify maintainers

@jnsgruk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442569
