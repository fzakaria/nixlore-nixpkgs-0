From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security/acme: forcibly renewing a certificate does not work as documented
Date: Thu, 12 Nov 2026 16:51:27 +0000
Message-ID: <587270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587270
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The NixOS manual [says](https://nixos.org/manual/nixos/stable/#module-security-acme-regenerate) that

```sh
systemctl clean --what=state acme-example.com.servce
systemctl start acme-example.com.service
```

will cause certificates to be renewed even if they are not due for renewal. I just discovered that this is not the case. There are two problems with these instructions:

1. `systemctl clean` will fail while the service is running, so `systemctl stop acme-example.com.service` is required first.
2. The certificate information in `/var/lib/acme/.lego/example.com` is not removed, so lego just says "certificate is not yet due for renewal".

### Steps to reproduce

Follow the[ instructions for renewing a certificate](https://nixos.org/manual/nixos/stable/#module-security-acme-regenerate) from the NixOS manual.

### Expected behaviour

The certificate should be re-issued.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I started to open a PR updating the documentation, but while doing so found this comment in the module on the orderRenewService config:
https://github.com/NixOS/nixpkgs/blob/a592e7a6ee5906707f757c3adced0709ea6629c5/nixos/modules/security/acme/default.nix#L485-L487

Should that instead be on the baseService? (Secondary question, would it be more precise *not* to list `acme/.lego/${cert}` on its own and only `acme/.lego/${cert}/${certDir}`?)

Once I get this question answered, I'll be happy to update the docs for the first part and either update docs or fix the implementation on the second part and open a PR for it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/2xl4y8v0mpkqbvxdra2c0ci02w8mczyy-source`

### Notify maintainers

@NixOS/acme 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587270
