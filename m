From: "MatteoJoliveau" <MatteoJoliveau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/anubis: UNIX sockets disappear with multiple Anubis instances
Date: Sun, 21 Sep 2025 14:40:39 +0000
Message-ID: <444985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444985
X-GitHub-Login: MatteoJoliveau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I have two instances of Anubis configured through `services.anubis` on a NixOS 25.05 machine.
The default config looks like this:
```nix
# anubis.nix
{
  services.anubis = {
    defaultOptions.settings = {
      OG_PASSTHROUGH = true;
      OG_EXPIRY_TIME = "1h";
      COOKIE_DOMAIN = "<redacted>";
      WEBMASTER_EMAIL = "<redacted>";
    };
  };
}
```
The first instance protects gotosocial:
```nix
# gotosocial.nix

# [...] rest of gotosocial config omitted

  services.anubis.instances.gotosocial = {
    enable = true;
    settings = {
      TARGET = "http://127.0.0.1:${toString cfg.settings.port}";
      ED25519_PRIVATE_KEY_HEX_FILE = config.age.secrets.gotosocial-anubis-key.path;
    };
  };
```
The second one protects a Forgejo instance:
```nix
# forgejo.nix

# [...] rest of forgejo config omitted

  services.anubis.instances.forgejo = {
    enable = true;
    settings = {
      TARGET = "unix://${cfg.settings.server.HTTP_ADDR}";
      ED25519_PRIVATE_KEY_HEX_FILE = config.age.secrets.forgejo-anubis-key.path;
    };
  };
```
Listing the Anubis UNIX sockets shows that both are correctly created:
```
[user@server:~]$ ls -l /run/anubis
total 0
srwxrwx--- 1 anubis anubis 0 Sep 21 16:30 anubis-forgejo-metrics.sock
srwxrwx--- 1 anubis anubis 0 Sep 21 16:30 anubis-forgejo.sock
srwxrwx--- 1 anubis anubis 0 Sep 21 16:30 anubis-ghost-metrics.sock
srwxrwx--- 1 anubis anubis 0 Sep 21 16:30 anubis-ghost.sock
srwxrwx--- 1 anubis anubis 0 Sep 21 16:30 anubis-gotosocial-metrics.sock
srwxrwx--- 1 anubis anubis 0 Sep 21 16:30 anubis-gotosocial.sock
```
However, restarting one instance (for example the gotosocial one) completely clears the `/run/anubis` directory and only the restared instance's sockets remain:
```
[user@server:~]$ sudo systemctl restart anubis-gotosocial.service

[user@server:~]$ ls -l /run/anubis
total 0
srwxrwx--- 1 anubis anubis 0 Sep 21 16:35 anubis-gotosocial-metrics.sock
srwxrwx--- 1 anubis anubis 0 Sep 21 16:35 anubis-gotosocial.sock
```
This leaves the other software completely unreachable since the reverse proxy has no socket on which to contact Anubis.

### Steps to reproduce

- Configure two or more instances of Anubis with the default BIND parameter
- Restart one of the SystemD units
- Check the content of `/run/anubis`

### Expected behaviour

Restarting one instance should leave the other instances' sockets untouched

### Screenshots

_No response_

### Relevant log output
```console
Sep 21 16:35:44 conductor systemd[1]: Started Anubis (gotosocial instance).
Sep 21 16:35:44 conductor anubis[2343746]: {"time":"2025-09-21T16:35:44.414565889+02:00","level":"WARN","source":{"function":"github.com/TecharoHQ/anubis/lib/policy.ParseConfig","file":"github.com/TecharoHQ/anubis/lib/policy/policy.go","line":134},"msg":"You have specified a Thoth specific check but you have no Thoth client configured. Please read https://anubis.techaro.lol/docs/admin/thoth for more information","check":"geoip","settings":{"countries":["BR","CN"]}}
Sep 21 16:35:44 conductor anubis[2343746]: {"time":"2025-09-21T16:35:44.414625494+02:00","level":"WARN","source":{"function":"github.com/TecharoHQ/anubis/lib/policy.ParseConfig","file":"github.com/TecharoHQ/anubis/lib/policy/policy.go","line":125},"msg":"You have specified a Thoth specific check but you have no Thoth client configured. Please read https://anubis.techaro.lol/docs/admin/thoth for more information","check":"asn","settings":{"match":[13335,136907,45102]}}
Sep 21 16:35:44 conductor anubis[2343746]: {"time":"2025-09-21T16:35:44.41574989+02:00","level":"WARN","source":{"function":"main.main","file":"github.com/TecharoHQ/anubis/cmd/anubis/main.go","line":382},"msg":"REDIRECT_DOMAINS is not set, Anubis will only redirect to the same domain a request is coming from, see https://anubis.techaro.lol/docs/admin/configuration/redirect-domains"}
Sep 21 16:35:44 conductor anubis[2343746]: {"time":"2025-09-21T16:35:44.415819411+02:00","level":"INFO","source":{"function":"main.main","file":"github.com/TecharoHQ/anubis/cmd/anubis/main.go","line":429},"msg":"listening","url":"unix:/run/anubis/anubis-gotosocial.sock","difficulty":4,"serveRobotsTXT":false,"target":"<REDACTED>","version":"v1.21.3","use-remote-address":false,"debug-benchmark-js":false,"og-passthrough":true,"og-expiry-time":3600000000000,"base-prefix":"","cookie-expiration-time":604800000000000,"rule-error-ids":{"ai-catchall":"8d404b6f750adefd","ai-clients":"b3728715388cb593","ai-crawlers-search":"b0faade6eb1303e1","ai-crawlers-training":"26301432c34cf028","headless-chrome":"4d1dbaddfcc0f385","headless-chromium":"290aba64f1527af9","lightpanda":"44d2de56a972dc6d","us-artificial-intelligence-scraper":"f9d6578d179b858b"}}
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250910.8cd5ce8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/mg5riyrz6hva7njw82gr5ghvajklkccq-source`

### Notify maintainers

@soopyc
@nullcubee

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
GitHub: https://github.com/NixOS/nixpkgs/issues/444985
