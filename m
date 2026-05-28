From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dovecot: warning asking to move global settings before `local_name` settings
Date: Thu, 28 May 2026 21:50:43 +0000
Message-ID: <525365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525365
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Describe the bug

Apparently the order of some settings (like `local_name`) matters in `dovecot.conf`,
but they're generated in lexicographic order.

### Steps to reproduce

When using a config like:
```nix
{
  services.dovecot2.settings =
    {
      ssl_server_cert_file = "/var/lib/acme/example.org/fullchain.pem";
      ssl_server_key_file = "/var/lib/acme/example.org/key.pem";
      "local_name mail.example.edu" = {
        ssl_server_cert_file = "/var/lib/acme/example.edu/fullchain.pem";
        ssl_server_key_file = "/var/lib/acme/example.edu/key.pem";
      };
    };
}
```
generating a `dovecot.conf` like:
```
[…]
local_name mail.example.edu {
  ssl_server_cert_file = /var/lib/acme/example.edu/fullchain.pem
  ssl_server_key_file = /var/lib/acme/example.edu/key.pem
}
[…]
ssl_server_cert_file = /var/lib/acme/example.org/fullchain.pem
ssl_server_key_file = /var/lib/acme/example.org/key.pem
[…]
```


### Expected behaviour

No warnings. Eg. by having `local_name` treated differently to be generated at the end of `dovecot.conf`.

### Screenshots

_No response_

### Relevant log output

```console
Which will cause warnings like those:

> dovecot[42944]: doveconf: Warning: /etc/dovecot/dovecot.conf line 363: Global setting ssl_server_cert_file won't change the setting inside an earlier filter at /etc/dovecot/dovecot.conf line 27 (if this is intentional, avoid this warning by moving the global setting before /etc/dovecot/dovecot.conf line 27)
> dovecot[42944]: doveconf: Warning: /etc/dovecot/dovecot.conf line 365: Global setting ssl_server_key_file won't change the setting inside an earlier filter at /etc/dovecot/dovecot.conf line 28 (if this is intentional, avoid this warning by moving the global setting before /etc/dovecot/dovecot.conf line 28)
```

### Additional context

_No response_

### System metadata

# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05-patch-36db233`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `not found`

### Notify maintainers
- @dblsaiko 
- @Jappie3 
- @prince213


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
GitHub: https://github.com/NixOS/nixpkgs/issues/525365
