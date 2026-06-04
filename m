From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bind: false positive with checkConfig
Date: Thu, 04 Jun 2026 11:14:20 +0000
Message-ID: <527921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527921
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

My bind configuration fails to build because of `services.bind.checkConfig = true;` (the default) and outputs: 

```log
Checking named configuration file...
building '/nix/store/jmyl21cw4pjdadwvq4v3l1dg21q7k7hf-X-Reload-Triggers-systemd-networkd.drv'...
/nix/store/g9v1mr73lirqzya05v8bqsgfrxczxzi4-named.conf:21: parsing failed: file not found
```

This is line 21 within `/nix/store/g9v1mr73lirqzya05v8bqsgfrxczxzi4-named.conf`

```log
include "/etc/credstore/bind/tsig-mydomain1.key";
```

```shell
# cat /nix/store/g9v1mr73lirqzya05v8bqsgfrxczxzi4-named.conf
include "/nix/store/zfv6k4ibjzi95p7s6sm7dhw7qa75mh2x-testrndc.key";
controls {
  inet 127.0.0.1 allow {localhost;} keys {"rndc-key";};
};

acl cachenetworks {  127.0.0.0/24;  ::1/128;  };
acl badnetworks {  };

options {
  listen-on port 53 {  any;  };
  listen-on-v6 port 53 {  any;  };
  allow-query-cache { cachenetworks; };
  blackhole { badnetworks; };
  forward first;
  forwarders {  };
  directory "/tmp/test-fake-directory-for-named-checkconf";
  pid-file "/run/named/named.pid";
  
};

include "/etc/credstore/bind/tsig-mydomain1.key";
include "/etc/credstore/bind/tsig-mydomain2.key";
…

```

The `/etc/credstore/bind/tsig-mydomainXXX.key` are not present on the building machine because they are secrets generated and deployed on the target machine outside the Nix store (using [NixOps](https://nixops.readthedocs.io/en/latest/overview.html#managing-keys) `deployment.keys.my-secret.keyCommand`). That explains the `file not found` error.


### Steps to reproduce

Use `services.bind.extraConfig` to include a file that does not exist in the building machine (e.g. a secret deployed later outside the Nix store).

### Expected behaviour

The configuration should just build.

It does if I disable the check (i.e. `services.bind.checkConfig = false;`).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I do not know much about named-checkconf but I believe my usage of bind is perfectly ok. Maybe they are valuable feedback that I would miss out be setting `services.bind.checkConfig = false`. Maybe named-checkconf should run as a service on the target machine before bind starts. 

### System metadata

```log
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.889.b51242d7d436`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(me): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/6p1fv0wbwxyc0zhikcim3p7yybf356cz-nixos-26.05/nixos`
```

### Notify maintainers

@jlamur, @spacekitteh, @h7x4: this probably appeared following #501959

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527921
