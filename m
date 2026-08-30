From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: lack of redis module in nextcloud-occ
Date: Sun, 30 Aug 2026 12:31:14 +0000
Message-ID: <558003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558003
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`services.nextcloud.caching.redis` aims to enable redis in nextcloud, but unfortunately it makes it working partially only. Redis extension is available in the server process indeed, but it's unavailable in `nextcloud-occ`. `nextcloud-occ`is an integral part of nextcloud an is being called by many services, including for example `ExApps/harp` which makes this apps not working.

### Steps to reproduce

nextcloud-occ uses different php binary than nextcloud-fpm, thus activating redis extension must also cover php cli.  At the moment we can see in the nextcloud error log this instead of:

```Error executing occ command. Return code: 1, stdout: An unhandled exception has been thrown:\nOCP\\HintException: [0]: Memcache OC\\Memcache\\Redis not available for distributed cache (Is the matching PHP module installed and enabled?)\n```

### Expected behaviour

I have solved this with:

```
environment.systemPackages = with pkgs; [
        (php.buildEnv {
          extensions =
            { enabled, all }:
            enabled
            ++ (with all; [
              redis
            ]);
        })
 ];
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

current nixos unstable

### Notify maintainers

@bachp
@britter
@dotlambda
@Ma27
@provokateurin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/558003
