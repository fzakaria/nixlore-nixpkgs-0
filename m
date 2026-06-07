From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bitmagnet: failed with result 'dependency'
Date: Sun, 07 Jun 2026 16:02:23 +0000
Message-ID: <529178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529178
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I enabled bitmagnet, no other changes. All info the service gives me is

```
Jun 07 15:47:12 PC postgres[1919]: [1919] STATEMENT:  CREATE DATABASE "bitmagnet"
Jun 07 15:47:12 PC systemd[1]: Dependency failed for bitmagnet.service.
Jun 07 15:47:12 PC systemd[1]: bitmagnet.service: Job bitmagnet.service/start failed with result 'dependency'.
```

running the program directly likely uses different parameters, but it always tried to use TCP with TLS, rather than a unix socket

### Steps to reproduce

First I just enabled it, didnt configure PostgreSQL at all and it failed with that obscure error.

Then I tried a more complex config

```nix
services.postgresql = {
    enable = true;
    ensureDatabases = [ "bitmagnet" ];
    ensureUsers = [{ # list of submodules
        name = "bitmagnet";
        ensureDBOwnership = true;
        ensureClauses = {
            superuser = true;
            createrole = true;
            createdb = true;
            password = "";
        };
    }];
    settings = {
        "ssl" = "off";
    };
    authentication = ''
        # unix socket
        local all all trust
    '';
};
services.bitmagnet = {
    enable = true;
    settings.postgres = {
        user = "bitmagnet";
        host = "/run/postgresql"; # local unix socket, "localhost" for TCP
        password = "";             # Empty for trust auth
    };
};
```

### Expected behaviour

it should work by default, connect to PostgreSQL over the unix socket, create a DB and have access to that. It should not use TCP or TLS by default but assume the database is local.

### Screenshots

_No response_

### Relevant log output

```console
DATE HOSTNAME systemd[1]: Dependency failed for bitmagnet.service.
░░ Subject: A start job for unit bitmagnet.service has failed
░░ Defined-By: systemd
```

the default username might be "postgres" so I tried that and nixos-rebuild switch gave more issues

```console
$ systemctl start bitmagnet.service
A dependency job for bitmagnet.service failed. See 'journalctl -xe' for details.
$ journalctl -xe
░░ The unit postgresql-setup.service has entered the 'failed' state with result 'exit-code'.
Jun 07 18:07:59 PC systemd[1]: Failed to start PostgreSQL Setup Scripts.
░░ Subject: A start job for unit postgresql-setup.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit postgresql-setup.service has finished with a failure.
░░ 
░░ The job identifier is 21773 and the job result is failed.
Jun 07 18:07:59 PC systemd[1]: Dependency failed for PostgreSQL.
░░ Subject: A start job for unit postgresql.target has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit postgresql.target has finished with a failure.
░░ 
░░ The job identifier is 21772 and the job result is dependency.
Jun 07 18:07:59 PC systemd[1]: Dependency failed for bitmagnet.service.
░░ Subject: A start job for unit bitmagnet.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit bitmagnet.service has finished with a failure.
░░ 
░░ The job identifier is 21689 and the job result is dependency.
Jun 07 18:07:59 PC systemd[1]: bitmagnet.service: Job bitmagnet.service/start failed with result 'dependency'.
Jun 07 18:07:59 PC systemd[1]: postgresql.target: Job postgresql.target/start failed with result 'dependency'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@viraptor 

other contributors: @MarcelCoding @K900 @gileri 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529178
