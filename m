From: "joeriexelmans" <joeriexelmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.mosquitto: always inserts acl_file and password_file in generated config
Date: Wed, 11 Mar 2026 17:19:36 +0000
Message-ID: <498959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498959
X-GitHub-Login: joeriexelmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The current recipe for the mosquitto service will always insert the options `acl_file` and `password_file` into every listener. These options make it impossible for mosquitto to allow any user to publish under any topic, even with `allow_anonymous = true`.
It would be useful 

### Steps to reproduce

My current config is
```
  services.mosquitto = {
    enable = true;
    persistence = false;
    listeners = [
      {
        port = 9001;
        settings = {
          protocol = "websockets";
          allow_anonymous = true;
        };
      }
    ];
  };
```
resulting in the config file
```
per_listener_settings true
persistence false
log_dest stderr
listener 9001 
acl_file /etc/mosquitto/acl-0.conf
password_file /var/lib/mosquitto/passwd-0
allow_anonymous true
protocol websockets
```

### Expected behaviour

I want to disable the options `acl_file` and `password_file`. I would generally want more control over the generated config file. If there was an option to just pass the entire config file as a string, that would be nice.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 25.11 (Xantusia), 25.11.20260110.d030887`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6jpqizx7l0z36vsz4zvmqyafbd77w0g8-source`


### Notify maintainers

@peterhoeg @sikmir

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498959
