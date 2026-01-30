From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/opencloud: config error prevents start on new install
Date: Fri, 30 Jan 2026 10:02:53 +0000
Message-ID: <485275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485275
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Installing opencloud on a new server, it does not generate a working config. According to the logs at least the `jwt_secret` is missing. This might be related to upstream assuming a writable config dir, as a [comment](https://github.com/opencloud-eu/opencloud-compose/issues/13#issuecomment-2897830196) suggests

### Steps to reproduce

enabling opencloud as recommended in the wiki does not work:

```nix
  services.opencloud.enable = true;
  services.opencloud.stateDir = "/data/opencloud";
  services.opencloud.url = "https://opencloud.${hostname}";
  services.opencloud.environment = {
    PROXY_TLS = "false"; # disable https when behind reverse-proxy
    INITIAL_ADMIN_PASSWORD = "foobar";
  };
```
it fails with this recommendation:
```
Jän 30 09:35:38 click1 opencloud[45649]: The jwt_secret has not been set properly in your config for opencloud. Make sure your /etc/opencloud config contains the proper values (e.g. by using 'opencloud init --diff' and applying the patch or setting a value manually in the config/corresponding environment variable).
```
But that command does not produce a diff (it's the same output as `opencloud-init.service` produces, which is reasonable)

### Expected behaviour

opencloud starts without manual intervention according to nixos wiki instructions

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- [this upstream issue](https://github.com/opencloud-eu/opencloud/issues/2034) might be related.
 - upstream are [reconsidering config handling](https://github.com/opencloud-eu/opencloud/issues/18). It might make sense to ask for allowing immutable configs there

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1+1`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`

### Notify maintainers

@christoph-heiss 
@K900 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485275
