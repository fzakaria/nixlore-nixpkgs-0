From: "Kodalem" <Kodalem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Forgejo: Declaring host does not supercede "database.createDatabase"
Date: Mon, 09 Feb 2026 18:02:39 +0000
Message-ID: <488814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488814
X-GitHub-Login: Kodalem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When testing dedicated backups and backup restoring in-vitro, I noticed that Forgejo service database was completely empty, upon further investigation, I found that Forgejo didn't send any packets to the dedicated database machine.  

```nix
    services.forgejo = {
      enable = true;
      database = {
        type = "postgres";
        host = "10.1.1.250"; 
        name = "forgejo";
        user = "forgejo";
        passwordFile = "/path/to/password.txt"; 
      };
      lfs.enable = true;
```

After looking at https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/forgejo.nix I found that 

Now if had put `createDatabase = false` it works fine.

---

I suspect that when createDatabase = true (default), then the `socket` variable declared here... 
```nix
        socket = mkOption {
          type = types.nullOr types.path;
          default =
            if (cfg.database.createDatabase && usePostgresql) then
              "/run/postgresql"
            else if (cfg.database.createDatabase && useMysql) then
              "/run/mysqld/mysqld.sock"
            else
              null;
          defaultText = literalExpression "null";
          example = "/run/mysqld/mysqld.sock";
          description = "Path to the unix socket file to use for authentication.";
        };
```

... just overrides the host option due to socket being created, because the later loop sees that it's not null and then just does the local database as usual rather than whatever option has been fed before.

```nix
      database = mkMerge [
        {
          DB_TYPE = cfg.database.type;
        }
        (mkIf (useMysql || usePostgresql) {
          HOST =
            if cfg.database.socket != null then
              cfg.database.socket
            else
              cfg.database.host + ":" + toString cfg.database.port;
          NAME = cfg.database.name;
          USER = cfg.database.user;
        })
        (mkIf useSqlite {
          PATH = cfg.database.path;
        })
        (mkIf usePostgresql {
          SSL_MODE = "disable";
        })
      ];
```


### Steps to reproduce

Declare the `type`, `host`, `name`, `user` and `passwordFile` options as usual, but leave createDatabase as default. Run the forgejo service, check the admin tools of summary of the settings, and you will see that it uses `/var/postgres/run` as host instead of whatever external host you declared in the settings.

### Expected behaviour

If you declare the type, host, name, user and passwordFile, then it should supercede the internally created database, no matter if made or not.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```bash
[forgejoprg@forgejoprg:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 25.11 (Xantusia), 25.11.5581.23d72dabcb3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/forgejoprg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/forgejoprg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/forgejoprg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/forgejoprg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/02h40bs0qvrc86mbjnflc9jh9dsica8s-lix-2.93.3/share`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488814
