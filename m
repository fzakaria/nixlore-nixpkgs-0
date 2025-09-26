From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitea: After=mysql.service but mysql isn't installed and used locally
Date: Fri, 26 Sep 2025 17:29:36 +0000
Message-ID: <446408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446408
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When Gitea is enabled and used with an external mysql server, the gitea.service will have `After=network.target mysql.service` but mysql isn't installed locally.

### Steps to reproduce

Create a Gite service with at least his options:
```nix
services.gitea = {
        enable = true;
        database = {
          createDatabase = false;
          type = "mysql";
          host = "<yourHostHereButNoLocalhost>";
          port = 3306;
          passwordFile = "/run/secrets/db";
          name = "gitea";
          user = "gitea";
        };
};
```
Then you will get something like this:
```shell
root@host:~]# systemctl cat gitea
# /etc/systemd/system/gitea.service
[Unit]
After=network.target mysql.service
Description=gitea

[Service]
...
```
and
```shell
[root@host:~]# systemctl status mysql
Unit mysql.service could not be found.
```
### Expected behaviour

`After` doesn't contains mysql, since this is used on another host (host != localhost/127.0.0.1)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I would say this comes from [line 790](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/gitea.nix#L790)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8-2-pve, NixOS, 25.11 (Xantusia), 25.11.20250921.554be64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source`

### Notify maintainers

@techknowlogick
@SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446408
