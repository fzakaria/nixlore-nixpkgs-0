From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cloudflared: add `proxy-dns` options
Date: Thu, 18 Sep 2025 00:19:46 +0000
Message-ID: <443911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443911
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official docs for Tor and Cloudflare seem to now be outdated but defaults, for non-Onion routed DNS proxy requests, do work fine.

Minimal configuration snippet to test new features;
```nix
services.cloudflared = {
  enable = true;
  proxy-dns.doh = { };
};
```
Example test command;
```bash
nix-shell -p dig --command 'dig @127.0.0.1 google.com'
```
... expected output;
```
; <<>> DiG 9.20.13 <<>> @127.0.0.1 google.com
; (1 server found)
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 7108
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 1232
; COOKIE: 0a9ad21a94361028 (echoed)
;; QUESTION SECTION:
;google.com.                    IN      A

;; ANSWER SECTION:
google.com.             256     IN      A       142.250.73.142

;; Query time: 17 msec
;; SERVER: 127.0.0.1#53(127.0.0.1) (UDP)
;; WHEN: Wed Sep 17 17:11:17 PDT 2025
;; MSG SIZE  rcvd: 77
```
Attributions and additional documentation;

- https://blog.cloudflare.com/welcome-hidden-resolver/
- https://developers.cloudflare.com/1.1.1.1/additional-options/dns-over-tor/
- https://developers.cloudflare.com/1.1.1.1/encryption/dns-over-https/dns-over-https-client/
- https://developers.cloudflare.com/1.1.1.1/infrastructure/network-operators/#available-endpoints
- https://docs.pi-hole.net/guides/dns/cloudflared/

> Note; due to `nix fmt` there was much diff churn, so using `--ignore-space-change` with `git log` might make review easier.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [¿?] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---

## Update 2025-09-18 02:30 UTC

:tada: it also with Tor too :tada:

... Just gotta give the circuits a couple of minutes to _warm-up_ x-)
Here be the configs, messy as they are, that did the trick for DNS over Tor with Cloudflare's Onion domain

**`/etc/nixox/services/tor.nix`**
```nix
{
  config,
  pkgs,
  lib,
  ...
}:
let
  ## https://developers.cloudflare.com/1.1.1.1/additional-options/dns-over-tor/
  cloudflareOnionDns = "dns4torpnlfs2ifuz2s2yf3fc7rdmsbhm6rw75euj35pac6ap25zgqad.onion";
in
{
  networking.extraHosts = ''
    127.0.0.1 ${cloudflareOnionDns}
  '';

  ## Find the channel via `echo $NIX_PATH`
  disabledModules = [
    <nixpkgs/nixos/modules/services/networking/cloudflared.nix>
  ];
  imports = [
    /home/s0ands0/git/hub/NixOS/nixpkgs/wt/cloudflared-proxy-dns/nixos/modules/services/networking/cloudflared.nix
  ];
  services.cloudflared = {
    enable = true;
    proxy-dns.doh = { };
    proxy-dns.tor = {
      port = 5053;
      upstream = [
        "https://${cloudflareOnionDns}/dns-query"
      ];
    };
  };

  systemd.targets.socat-cloudflared-proxy-dns-to-tor = rec {
    description = "";
    requires = [ "cloudflared-proxy-dns-tor.service" ];
    after = requires;
    unitConfig.StopWhenUnneeded = true;
  };
  systemd.services.socat-cloudflared-proxy-dns-to-tor =
    let
      cfgTor = config.services.tor;
      portSocat = 443;
      portTor = cfgTor.client.socksListenAddress.port;
    in
    rec {
      after = [
        "network.target"
        "network-online.target"
      ];
      wants = after;
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        RuntimeDirectory = "socat-cloudflared-proxy-dns-to-tor";
        RuntimeDirectoryMode = "0400";
        ExecStart = "${lib.getExe pkgs.socat} TCP4-LISTEN:${toString portSocat},reuseaddr,fork SOCKS4A:127.0.0.1:${cloudflareOnionDns}:443,socksport=${toString portTor}";
        Restart = "on-failure";
        DynamicUser = true;
        AmbientCapabilities = lib.optionals (portSocat == null || portSocat < 1025) [
          "CAP_NET_BIND_SERVICE"
        ];
      };
    };

  services.tor = {
    enable = true;

    client = {
      enable = true;

      socksListenAddress = {
        addr = "127.0.0.1";
        port = 9050;
        IsolateDestAddr = true;
      };
    };
  };
}
```
...  Doing a, `nix-shell -p dig --command 'dig @127.0.0.1 -p 5053 google.com'` results in something like;
```bindzone
; <<>> DiG 9.20.13 <<>> @127.0.0.1 -p 5053 google.com
; (1 server found)
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 63485
;; flags: qr rd ra; QUERY: 1, ANSWER: 6, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 1232
; COOKIE: <redacted> (echoed)
;; QUESTION SECTION:
;google.com.			IN	A

;; ANSWER SECTION:
google.com.		264	IN	A	142.250.107.102
google.com.		264	IN	A	142.250.107.100
google.com.		264	IN	A	142.250.107.113
google.com.		264	IN	A	142.250.107.101
google.com.		264	IN	A	142.250.107.139
google.com.		264	IN	A	142.250.107.138

;; Query time: 3721 msec
;; SERVER: 127.0.0.1#5053(127.0.0.1) (UDP)
;; WHEN: Wed Sep 18 02:26:50 UTC 2025
;; MSG SIZE  rcvd: 207
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/443911
base-commit: 6104254f48be30b9dce26297942d617d0cdbff13
