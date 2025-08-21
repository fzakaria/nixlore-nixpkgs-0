From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/borgmatic: Automatic use of `sudo` when Postgres `username` is set is overbearing
Date: Thu, 21 Aug 2025 11:29:31 +0000
Message-ID: <435548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435548
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Since the new NixOS module in 25.05 hard-codes that setting a Postgres username but no password for the backup implies using `sudo` to run `pg_dump` backups will fail if there is no matching system user for the Postgres user specified.

This behaviour was probably added on the assumption that passwordless login is only possible with a matching system user, but this is not the case:
By adding `system root all` to `services.postgresql.identMap`, the system root user is allowed to connect as any Postgres user without needing to specify a password.

### Steps to reproduce
```nix
{
	services.postgresql = {
		# … other things …
		
		identMap = ''
			system	root	all
		'';
	};
	
	services.borgmatic = {
		# … other things …
		
		databases = {
			# … other things …
			
			postgresql_databases = {
				name = "all";
				
				# Database user that does not exist as system user and has
				# minimal permissions for performing backups
				# (the `pg_read_all_data` role)
				username = "backup";
			};
		};
	};
}
```
### Expected behaviour

Add a new option `sudo` inside `services.borgmatic.<name>.postgresql_databases` that defaults to `true` iff `username` but not `password` is set. If the `sudo` option ends up being true, do the current sudo-command wrapper thing, otherwise don’t do anything.
(Also make sure *not* to pass this option to `borgmatic`.)

### Screenshots

_No response_

### Relevant log output
```console
Aug 21 00:29:42 triglav borgmatic[2559174]: INFO borgbase: Dumping PostgreSQL databases
Aug 21 00:29:42 triglav sudo[2559178]:     root : unknown user backup ; PWD=/ ; USER=backup ;
Aug 21 00:29:42 triglav systemd-inhibit[2559178]: sudo: Unbekannter Benutzer backup
Aug 21 00:29:42 triglav systemd-inhibit[2559178]: sudo: Audit-Plugin sudoers_audit konnte nicht initialisiert werden
Aug 21 00:29:42 triglav borgmatic[2559174]: CRITICAL borgbase: Error running actions for repository
Aug 21 00:29:42 triglav borgmatic[2559174]: CRITICAL borgbase: Command '('/nix/store/nr232a5ja9m0pdc4fpdw0wxcgjlyy3lk-sudo-1.9.17p2/bin/sudo', '-u', 'backup', '/nix/store/26g3r6sq0dmp1nssl682p2649caikj98-postgresql-16.10/bin/psql', '--list', '--no-password', '--no-psqlrc', '--csv', '--tuples-only', '--username', 'backup')' returned non-zero exit status 1.
Aug 21 00:29:42 triglav borgmatic[2559174]: CRITICAL /etc/borgmatic.d/databases.yaml: Error running configuration
Aug 21 00:29:42 triglav borgmatic[2559174]: CRITICAL /etc/borgmatic.d/databases.yaml: An error occurred
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.82, NixOS, 25.05 (Warbler), 25.05.808472.a58390ab6f1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/y8hid32xvbl38d5yaw57wl0q0y88v43d-nixos-25.05/nixos`

### Notify maintainers

@Ekleog @imlonghao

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
GitHub: https://github.com/NixOS/nixpkgs/issues/435548
