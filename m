From: "timoschwarzer" <timoschwarzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moodle: versions >=5.1 are broken because of new /public directory
Date: Tue, 02 Jun 2026 19:25:22 +0000
Message-ID: <527266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527266
X-GitHub-Login: timoschwarzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Moodle 5.1 [introduced a new `public`](https://moodledev.io/general/releases/5.1) directory which must be used as the document root. Plugins and other extensions also live in that new directory since then.

- The `moodle` module still [has the old document root](https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/nixos/modules/services/web-apps/moodle.nix#L329)
- The `moodle` package [puts the `config.php` file](https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/pkgs/servers/web-apps/moodle/default.nix#L112) and [plugins](https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/pkgs/servers/web-apps/moodle/default.nix#L127) into the wrong directory. These should go into the `public` directory now.

### Steps to reproduce

Enable the `moodle` service:

```nix
services.moodle =
  let
    hostName = "moodle.local";
  in
  {
    enable = true;
    initialPassword = "changeme";

    extraConfig = ''
      $CFG->wwwroot = 'http://${hostName}';
    '';

    database.type = "pgsql";

    virtualHost = {
      hostName = "${hostName}";
      adminAddr = "email@example.com";

      listen = [
        {
          ip = "*";
          port = 8080;
        }
      ];
    };
  };
```

Upon visiting the site, Moodle will complain about the wrong document root ("The Moodle root directory must not be publicly accessible. Please reconfigure your web server to use the `/public` directory instead.")

### Expected behaviour

The moodle package >=5.1 should use the `public` directory introduced in 5.1.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527266
