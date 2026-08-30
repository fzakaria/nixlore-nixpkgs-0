From: "gabbieblue" <gabbieblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/headscale: Config file is not generated based on settings option
Date: Sun, 30 Aug 2026 12:48:32 +0000
Message-ID: <558017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558017
X-GitHub-Login: gabbieblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Headscale module does not generate a config file at `/etc/headscale/config.yaml`, even when `services.headscale.settings` options are set

### Steps to reproduce

1. Set configuration such as:
```nix
services.headscale = {
  enable = true;
  settings = {
    server_url = "https://headscale.example.com";
  };
};
```
2. Rebuild system
3. Run `sudo cat /etc/headscale/config.yaml` and see that the set server_url option is not present

### Expected behaviour

The module generates the config file based on the settings option

### Screenshots

_No response_

### Relevant log output

```console
Output of `headscale configtest`:

Error: configuration error: loading configuration: Fatal config error: headscale now requires a new `noise.private_key_path` field in the config file for the Tailscale v2 protocol
Fatal config error: server_url must start with https:// or http://
Fatal config error: dns.nameservers.global must be set when dns.override_local_dns is true
```

### Additional context

Relevant module configuration:
```nix
{
  services.headscale = {
    enable = true;
    settings = {
      server_url = "https://headscale.redacted.com:443";
      listen_addr = "127.0.0.1:8080";
      grpc_allow_insecure = false;
      noise.private_key_path = "/var/lib/headscale/noise_private.key";
      prefixes = {
        v4 = "100.64.0.0/10";
        v6 = "fd7a:115c:a1e0::/48";
        allocation = "sequential";
      };
      derp = {
        server = {
         enabled = true;
         region_code = "headscale";
         region_name = "Headscale Embedded DERP";
         stun_listen_addr = "0.0.0.0:3478";
         private_key_path = "/var/lib/headscale/derp_server_private.key";
         automatically_add_emebdded_derp_region = true;
        };
        urls = [
         https://controlplane.tailscale.com/derpmap/default
        ];
      };
      dns = {
        magic_dns = true;
        base_domain = "home.arpa";
        nameservers.global = [
         "1.1.1.1"
         "1.0.0.1"
        ];
      };
      randomizeClientPort = false;
    };
  };
  networking.firewall = {
    allowedUDPPorts = [
      3478 # DERP server
    ];
  };
}
```

### System metadata

```  
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.46, NixOS, 26.11 (Zokor), 26.11.20260826.9fbb54b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ww3132d3ajq53n9xx2s8mic73jk91j4r-source`
 ```

### Notify maintainers

@kradalby 
@Misterio77 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/558017
