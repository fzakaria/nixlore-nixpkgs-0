From: "fred21O4" <fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wireguard: add endpointCommand option
Date: Thu, 03 Sep 2026 05:55:32 +0000
Message-ID: <559383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559383
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows using a custom command to determine the peers endpoint.
This can be used for more advanced setups such as the network namespace approach described here https://www.wireguard.com/netns/

The current approach is not available when using the namespace setup, as currently all peer endpoints are resolved using the system nameserver in the namespace that contains the wireguard interface.
If all traffic is routed over the same peer we are trying to resolve the endpoint for, or this peer is used as a nameserver, this will always fail.

To solve the above issue using this option you can set it as in the example below, where it runs dig in a different namespace that has network connectivity outside wireguard, you could also specify the nameserver to dig instead of using the one configured in the namespaces /etc/resolv.conf.

This approach is fully flexible, as all you need is a command that returns a domain:port for wireguard to use as the endpoint, how one obtains the endpoint doesn't need to be through dns, it could be through any other method as long as the command returns a domain:port.

Tested using namespace setup similar to the following config
```nix
networking.wireguard = {
  enable = true;
  interfaces."wg0" = {
    socketNamespace = "outside";
    interfaceNamespace = "init";
    privateKeyFile = "...";
    ips = ["..."];
    peers = [
      {
        publicKey = "...";
        endpointCommand = ''
          echo "$(ip netns exec outside ${pkgs.dig}/bin/dig +short example.com):51820"
        '';
        dynamicEndpointRefreshSeconds = 30;
        allowedIPs = [
          "0.0.0.0/0"
          "::/0"
        ];
      }
    ];
  };
};
```
When endpointCommand is not set, behaviour is identical as previous behaviour

Fixes #169128

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559383
base-commit: ee913135571704c7c808e628332bedda4e7f7cf0
