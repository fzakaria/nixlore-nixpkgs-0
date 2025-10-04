From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/invidious: config isn't parsed correctly after most recent update
Date: Sat, 04 Oct 2025 08:48:53 +0000
Message-ID: <448476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448476
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating to most recent Invidious version (v2.20250913.0), the systemd service is always crashing:
```
Oct 04 10:27:20 thor invidious-start[796522]: Unhandled exception: Expected sequence, not mapping at line 18, column 26 (YAML::ParseException)
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in '??'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in '??'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in '??'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in '??'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in '??'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in '??'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in '??'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in '??'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in 'main'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6 in '??'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6 in '__libc_start_main'
Oct 04 10:27:20 thor invidious-start[796522]:   from /nix/store/hrnx1kc7s8sylzvikx8dl1x4nq5aixay-invidious-2.20250913.0/bin/invidious in '_start'
Oct 04 10:27:20 thor invidious-start[796522]:   from ???
```
I have tried to debug my configuration for potential issues but I think that there's nothing wrong with it.

My NixOS declarative configuration:
```nix
services.invidious = {
  inherit domain;

  enable = true;
  port = 4567;
  nginx.enable = true;
  http3-ytproxy.enable = true;

  database.createLocally = true;
  extraSettingsFile = config.age.secrets.invidious.path;

  settings = {
    use_pubsub_feeds = true;
    registration_enabled = false;
    use_innertube_for_captions = true;

    default_user_preferences.autoplay = false;
    invidious_companion.private_url = "http://127.0.0.1:8282";
  };
};
```
Final config, after being merged with agenix secrets (fields redacted with \*\*\*):
```json
{
  "hmac_key":"***",
  "check_tables":true,
  "db":{
    "dbname":"invidious",
    "host":"***",
    "password":"***",
    "port":5432,
    "user":"invidious"
  },
  "default_user_preferences":{
    "autoplay":false
  },
  "domain":"yt.***",
  "external_port":80,
  "host_binding":"127.0.0.1",
  "https_only":false,
  "invidious_companion":{
    "private_url":"http://127.0.0.1:8282"
  },
  "registration_enabled":false,
  "use_innertube_for_captions":true,
  "use_pubsub_feeds":true,
  "invidious_companion_key":"***",
  "po_token":"***",
  "visitor_data":"***",
  "port":4567
}
```
(Don't rely on the JSON, I have formatted it. Line 18 isn't the same as in the Invidious script)

I think that something has changed on Invidious end, especially that there's this fragment of code:
https://github.com/iv-org/invidious/blob/710b3f250baffb6b92b3190fb2b0c9c21c6d2c8b/src/invidious/config.cr#L206-L214

You can clearly see that config from the environment variable `INVIDIOUS_CONFIG` is parsed as YAML, not JSON.
If that's the cause of this issue, I'm willing to provide a PR that will change the way of parsing settings file from JSON to YAML.

### Steps to reproduce

1. Set up a system with NixOS 25.11 (unstable)
2. Write this in your `configuration.nix` or `flake.nix`:
```nix
services.invidious = {
  enable = true;
  port = 4567;
  nginx.enable = true;
  http3-ytproxy.enable = true;
  domain = "your.domain.tld";

  database.createLocally = true;
  extraSettingsFile = config.age.secrets.invidious.path;

  settings = {
    use_pubsub_feeds = true;
    registration_enabled = false;
    use_innertube_for_captions = true;

    default_user_preferences.autoplay = false;
    invidious_companion.private_url = "http://127.0.0.1:8282";
  };
};
```
3. Rebuild your configuration (`nixos-rebuild switch --flake /etc/nixos`)

### Expected behaviour

The Invidious service should just start

### Screenshots

https://github.com/user-attachments/assets/13b699bd-54d0-4017-b6e5-21d316ddc855

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@999eagle @GaetanLepage @sbruder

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
GitHub: https://github.com/NixOS/nixpkgs/issues/448476
