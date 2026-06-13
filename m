From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: Rebuild fails if using postgresql
Date: Sat, 13 Jun 2026 09:53:22 +0000
Message-ID: <531313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531313
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

If I try to run `sudo nixos-rebuild switch --flake .` the systemd units are crashing, because the postgres-setup.service and postgresql.service are not done with starting and configuring the database.

### Steps to reproduce

1. Write a config like this:
  ```nix
  # Postgres Configuration
    services.postgresql = {
      enable = true;
  
      ensureUsers = [{ name = "nextcloud"; ensureDBOwnership = true; }];
      ensureDatabases = [ "nextcloud" ];
    };
  services.nextcloud = {
    # Configuration
      config = {
        # Database
        dbtype = "pgsql";
        dbhost = "/var/run/postgresql";
        dbname = "nextcloud";
  
        # User
        adminuser = "admin";
        adminpassFile = config.sops.secrets."nextcloud/adminpass".path;
      };
  
  [...]
  ```
2. Run `sudo nixos-rebuild switch --flake .`
3. See the failing units

### Expected behaviour

The NixOS rebuild should be done successfully and all services should start in the correct order.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have wrote the following config to fix this issue. Can this be implemented in the nextcloud module only if the dbtype is pgsql and the dbhost is localhost or /var/run/postgresql?
```nix
# Ensure that everything is prepared before installing nextcloud
systemd.services =  {
  nextcloud-setup = {
    after = [
      "postgresql.service"
      "postgresql-setup.service"
    ];
    requires = [ "postgresql.service" ];
    serviceConfig.ExecStartPre = [
        "${pkgs.bash}/bin/bash -c 'until ${pkgs.postgresql}/bin/pg_isready -h /var/run/postgresql; do sleep 1; done'"
    ];
  };
  nextcloud-cron = {
    after = [ "nextcloud-setup.service" ];
    requires = [ "nextcloud-setup.service" ];
  };
};
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`

### Notify maintainers

@bachp @britter @dotlambda @ma27 @provokateurin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531313
