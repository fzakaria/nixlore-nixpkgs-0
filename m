From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/selfoss: Port to RFC42-style settings
Date: Wed, 26 Aug 2026 09:27:47 +0000
Message-ID: <556683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Switch to RFC 42 and allow customizing pool user without `mkForce` (follow up to #510765 and https://github.com/fossar/selfoss/issues/1567).

cc https://github.com/NixOS/nixpkgs/issues/144575

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of selfoss using the config below
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

NixOS VM config used for testing
```nix
{
  config,
  pkgs,
  ...
}:

{
  imports = [
    <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>
  ];

  environment.systemPackages = [
    pkgs.php
  ];

  services.nginx = {
    enable = true;

    virtualHosts = {
      "localhost" = {
        root = "/var/lib/selfoss"; # hardcoded in the module
        extraConfig = ''
          include ${pkgs.selfoss}/.nginx.conf;
          location ~ \.php$ {
            fastcgi_pass unix:${config.services.phpfpm.pools.${config.services.selfoss.pool}.socket};
            include ${config.services.nginx.package}/conf/fastcgi.conf;
            fastcgi_param PATH_INFO $fastcgi_path_info;
            fastcgi_param PATH_TRANSLATED $document_root$fastcgi_path_info;
          }
        '';
      };
    };
  };

  services.selfoss = {
    enable = true;

    # legacy options
    database = {
      type = "sqlite";
    };

    # various option types
    settings = {
      public = false;
      debug = 1;
      items_lifetime = 99999;
      auto_stream_more = true;
      logger_level = "DEBUG";
    };
  };

  services.openssh = {
    enable = true;
    settings = {
      PermitEmptyPasswords = true;
    };
  };

  users = {
    mutableUsers = false;

    users = {
      root = {
        password = "";
        openssh.authorizedKeys.keys = [
        ];
      };
    };
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 80 ];
  };

  virtualisation = {
    forwardPorts = [
      {
        from = "host";
        host.port = 2222;
        guest.port = 22;
      }

      {
        from = "host";
        host.port = 8080;
        guest.port = 80;
      }
    ];
  };

  system.stateVersion = "26.05";
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556683
base-commit: 172bfd4d540eda0a65ec1e090e40295b960e15e5
