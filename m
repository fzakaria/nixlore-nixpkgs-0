From: "firecat53" <firecat53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.postgresqlBackup: pg_dumpall: invalid option -- 'C'
Date: Fri, 29 Aug 2025 14:10:18 +0000
Message-ID: <438277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438277
X-GitHub-Login: firecat53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After a recent update, running the postgresqlBackup service results in this error:

```
Job for postgresqlBackup.service failed because the control process exited with error code.
See "systemctl status postgresqlBackup.service" and "journalctl -xeu postgresqlBackup.service" for details.
```



### Steps to reproduce

`sudo systemctl start postgresqlBackup.service`

### Expected behaviour

Backup completes successfully to /var/backups/

### Screenshots

_No response_

### Relevant log output

```console
Aug 29 06:59:07 homeserver systemd[1]: Starting Backup of all database(s)...
Aug 29 06:59:07 homeserver postgresqlBackup-start[478697]: pg_dumpall: invalid option -- 'C'
Aug 29 06:59:07 homeserver postgresqlBackup-start[478697]: pg_dumpall: hint: Try "pg_dumpall --help" for more information.
Aug 29 06:59:07 homeserver systemd[1]: postgresqlBackup.service: Main process exited, code=exited, status=1/FAILURE
Aug 29 06:59:07 homeserver systemd[1]: postgresqlBackup.service: Failed with result 'exit-code'.
Aug 29 06:59:07 homeserver systemd[1]: Failed to start Backup of all database(s).
```

### Additional context

I suspect this started following [this PR](https://github.com/NixOS/nixpkgs/pull/436410)

My configuration:

```
services.postgresqlBackup = {                                                                                                       
   enable = true;                                                                                                                    
   location = "/var/backups";                                                                                                        
   backupAll = true;                                                                                                                 
};
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.05 (Warbler), 25.05.20250826.4e7667a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/7swmjsxz9m2gamk8q5m0m2byb2gq35v5-source`

### Notify maintainers

@Scrumplex 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438277
