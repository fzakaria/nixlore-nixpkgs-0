From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kanidmWithSecretProvisioning_1_9: Missing parameter '--from-environment'
Date: Sat, 02 May 2026 01:26:02 +0000
Message-ID: <515696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515696
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

If `services.kanidm.provision.adminPasswordFile` or `services.kanidm.provision.idmAdminPasswordFile` is configured, the following snippet(s) gets added to the `ExecStartPost` script of `services.kanidm`
```bash
KANIDM_IDM_ADMIN_PASSWORD=$(< /run/agenix/kanidm__login.conscious-tech.tools__idm-admin-password)
# We always reset the idm_admin account password if a desired password was specified.
if ! KANIDM_RECOVER_ACCOUNT_PASSWORD=$KANIDM_IDM_ADMIN_PASSWORD /nix/store/xbw9v43vj9mrfi0kyclybf8hj73py4vn-kanidm-with-secret-provisioning-1.9.3/bin/kanidmd recover-account -c /nix/store/188kn93w6aykb50n20y8lwnjrh7hh103-server.toml idm_admin --from-environment >/dev/null; then
  echo "Failed to recover idm_admin account" >&2
  exit 1
fi

KANIDM_ADMIN_PASSWORD=$(< /run/agenix/kanidm__login.conscious-tech.tools__admin-password)
# We always reset the admin account password if a desired password was specified.
if ! KANIDM_RECOVER_ACCOUNT_PASSWORD=$KANIDM_ADMIN_PASSWORD /nix/store/xbw9v43vj9mrfi0kyclybf8hj73py4vn-kanidm-with-secret-provisioning-1.9.3/bin/kanidmd recover-account -c /nix/store/188kn93w6aykb50n20y8lwnjrh7hh103-server.toml admin --from-environment >/dev/null; then
  echo "Failed to recover admin account" >&2
  exit 1
fi
```
However, as of version 1.9 the parameter `--from-environment` does not exist, hence kanidm fails to start with the following error:
```
923a5b67-5819-44e3-add8-0106bc83b5eb ERROR       ┕━ 🚨 [error]: Invalid identity: NotAuthenticated
error: unexpected argument '--from-environment' found
  tip: to pass '--from-environment' as a value, use '-- --from-environment'
Usage: kanidmd recover-account --config-path <CONFIG_PATH> <NAME> [LOG_LEVEL] [OTEL_GRPC_URL] [DOMAIN][ORIGIN] [ROLE] [DB_PATH] [DB_FS_TYPE] [DB_ARC_SIZE] [ADMIN_BIND_PATH] [TLS_CHAIN] [TLS_KEY] [TLS_CLIENT_CA] [BINDADDRESS] [LDAPBINDADDRESS] [REPLICATION_ORIGIN] [REPLICATION_BINDADDRESS] [REPLICATION_TASK_POLL_INTERVAL] [ONLINE_BACKUP_PATH] [ONLINE_BACKUP_VERSIONS] [-- <ONLINE_BACKUP_SCHEDULE>]
For more information, try '--help'.
Failed to recover idm_admin account
kanidm.service: Control process exited, code=exited, status=1/FAILURE
```
‼️ As of PR#514939 kanidm < 1.9.3 is marked as insecure & unsupported and this issue is blocking upgrades to non vulnerable versions.

### Steps to reproduce

Version `1.9.3` does not list the `--from-environment` parameter as a valid CLI option.
```
❯ /nix/store/xbw9v43vj9mrfi0kyclybf8hj73py4vn-kanidm-with-secret-provisioning-1.9.3/bin/kanidmd recover-account --help
Recover an account's password

Usage: kanidmd recover-account [OPTIONS] <NAME> [LOG_LEVEL] [OTEL_GRPC_URL] [DOMAIN] [ORIGIN] [ROLE] [DB_PATH] [DB_FS_TYPE] [DB_ARC_SIZE] [ADMIN_BIND_PATH] [TLS_CHAIN] [TLS_KEY] [TLS_CLIENT_CA] [BINDADDRESS] [LDAPBINDADDRESS] [REPLICATION_ORIGIN] [REPLICATION_BINDADDRESS] [REPLICATION_TASK_POLL_INTERVAL] [ONLINE_BACKUP_PATH] [ONLINE_BACKUP_VERSIONS] [-- <ONLINE_BACKUP_SCHEDULE>]

Arguments:
  <NAME>                            The account name to recover credentials for
  [LOG_LEVEL]                       Specify the log level (info, debug, trace) [env: KANIDM_LOG_LEVEL=]
  [OTEL_GRPC_URL]                   Specify the OpenTelemetry gRPC URL [env: KANIDM_OTEL_GRPC_URL=]
  [DOMAIN]                          Specify the domain [env: KANIDM_DOMAIN=]
  [ORIGIN]                          Specify the origin URL [env: KANIDM_ORIGIN=]
  [ROLE]                            Specify the server role [env: KANIDM_ROLE=]
  [DB_PATH]                         Specify the database path [env: KANIDM_DB_PATH=]
  [DB_FS_TYPE]                      Specify the database filesystem type, either zfs or generic [env: KANIDM_DB_FS_TYPE=]
  [DB_ARC_SIZE]                     Specify the database ARC size in bytes [env: KANIDM_DB_ARC_SIZE=]
  [ADMIN_BIND_PATH]                 Specify the admin bind path [env: KANIDM_SERVER_ADMIN_BIND_PATH=]
  [TLS_CHAIN]                       Specify the TLS chain file path [env: KANIDM_TLS_CHAIN=]
  [TLS_KEY]                         Specify the TLS key file path [env: KANIDM_TLS_KEY=]
  [TLS_CLIENT_CA]                   Specify the TLS client CA file path [env: KANIDM_TLS_CLIENT_CA=]
  [BINDADDRESS]                     Specify the HTTPS server bind address(es) [env: KANIDM_BINDADDRESS=]
  [LDAPBINDADDRESS]                 Specify the LDAP bind address(es) [env: KANIDM_LDAPBINDADDRESS=]
  [REPLICATION_ORIGIN]              Specify the replication origin URL [env: KANIDM_REPLICATION_ORIGIN=]
  [REPLICATION_BINDADDRESS]         Specify the replication bind address [env: KANIDM_REPLICATION_BINDADDRESS=]
  [REPLICATION_TASK_POLL_INTERVAL]  Specify the replication task poll interval in seconds [env: KANIDM_REPLICATION_TASK_POLL_INTERVAL=]
  [ONLINE_BACKUP_PATH]              Specify the online backup path [env: KANIDM_ONLINE_BACKUP_PATH=]
  [ONLINE_BACKUP_VERSIONS]          Number of online backup versions to keep [env: KANIDM_ONLINE_BACKUP_VERSIONS=]
  [ONLINE_BACKUP_SCHEDULE]          Cron schedule for online backups [env: KANIDM_ONLINE_BACKUP_SCHEDULE=]

Options:
  -c, --config-path <CONFIG_PATH>  [env: KANIDM_CONFIG=]
  -h, --help                       Print help
```
### Expected behaviour

The `--help` option to `kanidm recover-account` list the `--from-environment` as in version 1.8.6
```
❯ /nix/store/vcy60ahlifh69clx3wgsca73l85m7006-kanidm-with-secret-provisioning-1.8.6/bin/kanidmd recover-account --help
Recover an account's password

Usage: kanidmd recover-account [OPTIONS] <NAME>

Arguments:
  <NAME>  The account name to recover credentials for

Options:
      --from-environment           Use a password given via an environment variable. - `KANIDM_RECOVER_ACCOUNT_PASSWORD_FILE` takes precedence and reads the desired password from the given file - `KANIDM_RECOVER_ACCOUNT_PASSWORD` directly takes a password - beware that this will leave the password in the environment
  -c, --config-path <CONFIG_PATH>  [env: KANIDM_CONFIG=]
  -o, --output <OUTPUT_MODE>       Output formatting [env: KANIDM_OUTPUT=] [default: text]
  -h, --help                       Print help
```
### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05__20260426__git-e0fe126`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2sh4cpgxyrvxn7w9snqznhla0xmwsr7g-lix-2.95.1/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

      @adamcstephens
      @Flakebi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515696
