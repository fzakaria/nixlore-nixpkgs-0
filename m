From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/transmission: doesn't listen for local peer discovery on IPv4
Date: Wed, 05 Aug 2026 11:29:53 +0000
Message-ID: <549497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549497
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Whenever the transmission service starts, it logs the following lines to the journal:
```
Jul 23 18:07:03 soon systemd[1]: Starting Transmission BitTorrent Service...
Jul 23 18:07:03 soon transmission-daemon[965]: sendto: Network is unreachable
Jul 23 18:07:03 soon transmission-daemon[965]: sendto: Network is unreachable
Jul 23 18:07:03 soon transmission-daemon[965]: sendto: Network is unreachable
Jul 23 18:07:03 soon transmission-daemon[965]: sendto: Network is unreachable
Jul 23 18:07:08 soon systemd[1]: Started Transmission BitTorrent Service.
Jul 23 18:07:09 soon transmission-daemon[965]: [2026-07-23T18:07:03.809+0000] ERR ip-cache.cc:306 Couldn't obtain source address in any IP protocol, no network connections possible (ip-cache.cc:306)
```

When I inspect open sockets with `sudo ss -Qlnpu | rg transmission` I see that it's listening for local peer discovery (port 6771) only on IPv6. This seems to happen on every boot. When i subsequently restart transmission while the system is running, it doesn't log any errors and it listens for local peer discovery on both IPv4 and IPv6.

I inspected the service file and found that it lacks a dependency and order against `network-online.target`, which I suspect may be part of the problem. I added the following lines to my system configuration:
```
      systemd.services.transmission.wants = [ "network-online.target" ];
      systemd.services.transmission.after = [ "network-online.target" ];
```

After rebooting with this configuration active, transmission seems to work correctly.

### Steps to reproduce

1. Add the following lines to the system configuration (most probably don't matter, just throwing them all in):
```
      services.transmission.enable = true;
      services.transmission.package = pkgs.transmission_4;
      services.transmission.settings.download-dir = "/srv/transmission/Downloads";
      services.transmission.settings.incomplete-dir = "/srv/transmission/.incomplete";
      services.transmission.settings.incomplete-dir-enabled = false;
      services.transmission.settings.rpc-bind-address = "::1";
```
2. Build this configuration for the next boot.
3. Reboot.
4. Check `journalctl -eu transmission` and `sudo ss -Qlnpu` as described above.

### Expected behaviour

Transmission shouldn't log errors, and should listen for LPD on both IPv4 and IPv6 with no user intervention.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.42, NixOS, 26.11 (Zokor), 26.11pre1047536.e72e4f299401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/qmq67jncd3pm4aqrsb7jhsnahzinxrn2-nixos/nixos`

### Notify maintainers

@ju1m 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549497
