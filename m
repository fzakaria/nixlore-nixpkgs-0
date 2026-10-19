From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/vouch-proxy: init
Date: Mon, 19 Oct 2026 15:36:12 +0000
Message-ID: <576030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576030
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another attempt at a module for https://github.com/vouch/vouch-proxy. Should address https://github.com/NixOS/nixpkgs/pull/299381#issuecomment-2030991986.

The module is intended to run one instance of vouch-proxy per domain/app to be protected (that is, per entry in `services.vouch-proxy.clients`), as oauth2 clients should not be shared between applications. By default, it configures every nginx virtualHost matched by a `services.vouch-proxy.clients.<name>.domain` to use vouch-proxy.

Minimal working example below, where everything runs on the same host.
`services.nginx.virtualHosts.myAppDomain1` and `services.nginx.virtualHosts.myAppDomain2` are assumed to be already defined (as they would be without vouch-proxy), and the clients `myoauthclient1` and `myoauthclient2` should be configured for vouch-proxy in the oauth2 provider.
This example uses kanidm, which the module takes care of (for every client) on vouch-proxy's side if `kanidmUrl` is set.
For other oauth2 providers, the correct `auth_url`, `token_url` and `user_info_url` need to be set either globally, under `services.vouch-proxy.settings.oauth`,  or, if required (as it is with kanidm for `user_info_url`), per client under `services.vouch-proxy.clients.<name>.settings.oauth`.
```
  services.vouch-proxy = {
    enable = true;
    kanidmUrl = config.services.kanidm.server.settings.domain;
  };

  services.vouch-proxy.clients = {
    myoauthclient1 = {
      port = 12345;
      domain = "myAppDomain1";
      environmentFile = "./myApp1.env"; # this file should contain `VOUCH_JWT_SECRET` and `OAUTH_CLIENT_SECRET`
    };
    myoauthclient2 = {
      port = 23456;
      domain = "myAppDomain2";
      environmentFile = "./myApp2.env";
    };
  };
```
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
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576030
base-commit: c4f353ac4a4179840c3f196a33b02053958a3f1d
