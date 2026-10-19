From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Mon, 19 Oct 2026 17:18:05 +0000
Message-ID: <576051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a module that can ergonomically put multiple separate clients behind separate [OAuth2 Proxy](https://github.com/oauth2-proxy/oauth2-proxy) instances, as compared to the existing module under `services.oauth2-proxy`, which only supports a single oauth2-client.

For every client in `services.oauth2-proxy-multi.clients`, it automatically configures standard host routes for the host `services.oauth2-proxy-multi.clients.<name>.domain` for caddy or nginx if either of them is enabled (depending on `config.services.caddy.enable` or `config.services.nginx.enable`). These can then again be disabled via `services.oauth2-proxy-multi.configureCaddy = false` or `services.oauth2-proxy-multi.configureNginx = false`.

Minimal working example below, where everything runs on the same host.
The clients myoauthclient1 and myoauthclient2 should both be configured for use with oauth2-proxy in the oauth2 provider.
This example uses kanidm, which the module takes care of (for every client) on oauth2-proxy's side if `services.oauth2-proxy-multi.kanidmDomain` is set.
For other oauth2 providers, the correct `oidc_issuer_url` needs to be set either globally under `services.oauth2-proxy-multi.common.settings.oidc_issuer_url`, or per client under `services.oauth2-proxy-multi.clients.<name>.settings.oidc_issuer_url`.
```
services.oauth2-proxy-multi = {
  enable = true;
  kanidmDomain = config.services.kanidm.server.settings.domain;
};

services.oauth2-proxy-multi.clients = {
  myoauthclient1 = {
    domain = "myAppDomain1";
    settings = {
      upstreams = "http://[::1]:12345";
      client_secret_file = "./myApp1ClientSecret.txt";
      cookie_secret_file = "./myApp1CookieSecret.txt";
    };
  };
  myoauthclient2 = {
    domain = "myAppDomain2";
    settings = {
      upstreams = "http://[::1]:23456";
      client_secret_file = "./myApp2ClientSecret.txt";
      cookie_secret_file = "./myApp2CookieSecret.txt";
    };
  };
};
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576051
base-commit: 1409493a17fceaeb9be93726365860ad08e8322f
