From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud32: notify_push broken with sqlite
Date: Fri, 02 Jan 2026 15:47:08 +0000
Message-ID: <476262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476262
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Using sqlite on nextcloud, the string DB url is created in a wrong way:

```
export DATABASE_URL="sqlite://nextcloud@localhost/nextcloud"
```

Instead of
```
export DATABASE_URL=sqlite:///var/lib/nextcloud/data/nextcloud.db
```

For now i patched the service:

```
  serviceConfig = {
    # Replace the script-based ExecStart with a direct command
    ExecStart = lib.mkForce [
      ""
      "${pkgs.nextcloud-notify_push}/bin/notify_push /var/lib/nextcloud/config/config.php"
    ];

    # Set the environment variable BEFORE exec
    Environment = [
      "DATABASE_URL=sqlite:///var/lib/nextcloud/data/nextcloud.db"
    ];
    };
  };
```

I think that setting the DATABASE_URL via environment of the systemd service is also probably the better way.

### Steps to reproduce

- Configure nextcloud with sqlite
- Enable notify_push
- Read the errors in the log, that the file cannot be found.

### Expected behaviour

The URL is correctly created for sqlite

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11-4-pve, NixOS, 26.05 (Yarara), 26.05pre919991.cad22e7d996a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ricxl8ir2gagb2ys4lhzgqrkcanvzsj7-nixos/nixos`

As container on proxmox

### Notify maintainers

@bachp @britter @dotlambda @Ma27 @provokateurin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476262
