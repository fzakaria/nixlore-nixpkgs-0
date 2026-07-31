From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: Missing `ps` in nextcloud-cron
Date: Fri, 31 Jul 2026 03:02:23 +0000
Message-ID: <547618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547618
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The `nextcloud-cron` service errors with:

```
php[744181]: sh: line 1: ps: command not found
```

I had to add `path = [ pkgs.procps ];` for it to not error anymore. 

### Steps to reproduce

Run NC 34.

### Expected behaviour

No errors.

### Screenshots

N/A.

### Relevant log output

```console
Jul 30 19:38:01 server systemd[1]: Started nextcloud-cron.service.
Jul 30 19:38:48 server php[744181]: sh: line 1: ps: command not found
Jul 30 19:38:48 server php[744187]: sh: line 1: ps: command not found
Jul 30 19:38:48 server php[744188]: sh: line 1: ps: command not found
Jul 30 19:38:49 server systemd[1]: nextcloud-cron.service: Deactivated successfully.
```

### Additional context

It seems to be something new in NC34.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.05 (Yarara), 26.05.20260726.8623c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/l2gisvk6pd5i2zn3a5cmdh8dmaghxf4s-source`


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
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547618
