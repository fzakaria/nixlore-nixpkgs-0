From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/stalwart: secret doesn't work with agenix
Date: Fri, 23 Jan 2026 06:21:57 +0000
Message-ID: <482937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482937
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

If I try to use [agenix] to provide the password to the fallback admin, then I'm not able to login.

[agenix]: https://github.com/ryantm/agenix

### Steps to reproduce

1. Install [agenix](https://github.com/ryantm/agenix) and create a secret in `secrets/stalwart/fallback-admin.age`. Password should be `admin`. Ping me if you need a more detailed example.
2. Use the following config:
```nix
{ config, ... }:
{
  age.secrets = {
    fallback-admin = {
      # password: `admin`
      file = ../../secrets/stalwart/fallback-admin.age;
    };
  };

  services = {
    stalwart-mail = {
      enable = true;
      openFirewall = true;
      credentials = {
        fallback-admin = config.age.secrets.fallback-admin.path;
      };
      settings = {
        server = {
          listener = {
            management = {
              bind = [ "[::]:50000" ];
              protocol = "http";
            };
          };
        };

        authentication.fallback-admin = {
          user = "admin";
          secret = "%{file:/run/credentials/stalwart-mail.service/fallback-admin}%";
        };
      };
    };
  };
}
```
3. Open up the management page (here: `localhost:50000`).
4. Enter user `admin` and password `admin`.

### Expected behaviour

I'm able to login.

### Screenshots

https://github.com/user-attachments/assets/df3af871-2303-484e-9344-c0077a3172c4

### Relevant log output
```console
stalwart[234045]: 2026-01-23T05:56:56Z INFO Starting Stalwart Server v0.14.1 (server.startup) version = "0.14.1"
stalwart[234045]: 2026-01-23T05:56:56Z INFO Webadmin resource unpacked (resource.webadmin-unpacked) path = "/var/cache/stalwart-mail/STALWART_WEBADMIN"
stalwart[234045]: 2026-01-23T05:56:56Z ERROR Configuration macro error (config.macro-error) details = "Macro expansion error for setting "authentication.fallback-admin.secret": Failed to >
stalwart[234045]: 2026-01-23T05:56:56Z WARN Configuration build warning (config.build-warning) details = "WARNING for "webadmin.resource": Database key defined in local configuration, thi>
stalwart[234045]: 2026-01-23T05:56:56Z WARN Configuration build warning (config.build-warning) details = "WARNING for "resolver.public-suffix.0000": Database key defined in local configur>
stalwart[234045]: 2026-01-23T05:56:56Z WARN Configuration build warning (config.build-warning) details = "WARNING for "resolver.type": Database key defined in local configuration, this mi>
stalwart[234045]: 2026-01-23T05:56:56Z WARN Configuration build warning (config.build-warning) details = "WARNING for "spam-filter.resource": Database key defined in local configuration, >
stalwart[234045]: 2026-01-23T05:56:56Z WARN Configuration build warning (config.build-warning) details = "WARNING for "webadmin.path": Database key defined in local configuration, this mi>
stalwart[234045]: 2026-01-23T05:56:56Z INFO Network listener started (network.listen-start) listenerId = "management", localIp = 127.0.0.1, localPort = 49192, tls = false
stalwart[234045]: 2026-01-23T05:56:56Z INFO Housekeeper process started (housekeeper.start)
stalwart[234045]: 2026-01-23T05:56:57Z INFO Downloading external resource (resource.download-external) details = "Downloaded ASN/Geo data", url = "https://cdn.jsdelivr.net/npm/@ip-locatio>
stalwart[234045]: 2026-01-23T05:56:57Z INFO Downloading external resource (resource.download-external) details = "Downloaded ASN/Geo data", url = "https://cdn.jsdelivr.net/npm/@ip-locatio>
stalwart[234045]: 2026-01-23T05:56:57Z INFO Downloading external resource (resource.download-external) details = "Downloaded ASN/Geo data", url = "https://cdn.jsdelivr.net/npm/@ip-locatio>
stalwart[234045]: 2026-01-23T05:56:58Z INFO Downloading external resource (resource.download-external) details = "Downloaded ASN/Geo data", url = "https://cdn.jsdelivr.net/npm/@ip-locatio>
```
### Additional context

I've tried other things:

1. Plain secret in config file:
```nix
{ config, ... }:
{
  services = {
    stalwart-mail = {
      enable = true;
      openFirewall = true;
      settings = {
        server = {
          listener = {
            management = {
              bind = [ "[::]:50000" ];
              protocol = "http";
            };
          };
        };

        authentication.fallback-admin = {
          user = "admin";
          secret = "admin";
        };
      };
    };
  };
}
```
Works

2. Using a path as described in the [wiki page](https://wiki.nixos.org/wiki/Stalwart#Setup):
```nix
{ config, ... }:
{
  environment.etc = {
    "stalwart/admin".text = "admin";
  };

  services = {
    stalwart-mail = {
      enable = true;
      openFirewall = true;
      settings = {
        server = {
          listener = {
            management = {
              bind = [ "[::]:50000" ];
              protocol = "http";
            };
          };
        };

        authentication.fallback-admin = {
          user = "admin";
          secret = "%{file:/etc/stalwart/admin}";
        };
      };
    };
  };
}
```
Works

3. Using `services.stalwart.credentials`:
```nix
{ config, ... }:
{
  environment.etc = {
    "stalwart/admin".text = "admin";
  };

  services = {
    stalwart-mail = {
      enable = true;
      openFirewall = true;
      credentials = {
        fallback-admin = "/etc/stalwart/admin";
      };
      settings = {
        server = {
          listener = {
            management = {
              bind = [ "[::]:50000" ];
              protocol = "http";
            };
          };
        };

        authentication.fallback-admin = {
          user = "admin";
          secret = "%{file:/run/credentials/stalwart-mail.service/fallback-admin}%";
        };
      };
    };
  };
}
```
Works

Nevertheless if I just replace the `fallback-admin = ` entry in `credentials` with `config.age.secrets.fallback-admin.age` I'm not able to login anymore and I couldn't see relevant in the logs while I tried to login.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260118.77ef7a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hz1f5nibclwljprc90zjb8rk42hjmh2z-lix-2.93.3/share`
 - nixpkgs: `/nix/store/k2qc4rkw61g6927q0wf040vssy7z51a1-source`

### Notify maintainers

@happysalada @onny @norpol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482937
