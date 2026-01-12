From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Mon, 12 Jan 2026 05:01:15 +0000
Message-ID: <431640.c3736889952@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3736889952
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying the workaround in the first post, I found that another issue is that the first time you add a new stanza, the `pgbackrest stanza-create` command is not run for it. This leads to the following postgres errors:

```
Jan 11 20:45:39 hostname postgres[67204]: 2026-01-11 20:45:39.890 P00   INFO: archive-push command begin 2.57.0: [pg_wal/000000010000000000000001] --cmd=/nix/store/7r9cifciv77anvhkhgnsawpn5kyv9kp5-pgbackrest-2.57.0/bin/pgbackrest --cmd-ssh=/nix/store/xl51g703s45npf1w4lsql5c78hilcbb7-openssh-10.2p1/bin/ssh --exec-id=67204-c3c751c2 --log-level-console=info --log-level-file=off --pg1-path=/data/postgresql/18 --repo1-path=/data/db-backup --stanza=default
Jan 11 20:45:39 hostname postgres[67204]: 2026-01-11 20:45:39.907 P00  ERROR: [103]: unable to find a valid repository:
Jan 11 20:45:39 hostname postgres[67204]:                                     repo1: [FileMissingError] unable to load info file '/data/db-backup/archive/default/archive.info' or '/data/db-backup/archive/default/archive.info.copy':
Jan 11 20:45:39 hostname postgres[67204]:                                     FileMissingError: unable to open missing file '/data/db-backup/archive/default/archive.info' for read
Jan 11 20:45:39 hostname postgres[67204]:                                     FileMissingError: unable to open missing file '/data/db-backup/archive/default/archive.info.copy' for read
Jan 11 20:45:39 hostname postgres[67204]:                                     HINT: archive.info cannot be opened but is required to push/get WAL segments.
Jan 11 20:45:39 hostname postgres[67204]:                                     HINT: is archive_command configured correctly in postgresql.conf?
Jan 11 20:45:39 hostname postgres[67204]:                                     HINT: has a stanza-create been performed?
Jan 11 20:45:39 hostname postgres[67204]:                                     HINT: use --no-archive-check to disable archive checks during backup if you have an alternate archiving scheme.
Jan 11 20:45:39 hostname postgres[67204]: 2026-01-11 20:45:39.907 P00   INFO: archive-push command end: aborted with exception [103]

```

I manually ran the following command:
```sh
sudo -u pgbackrest pgbackrest --stanza=default stanza-create
```

After which postgres successfully pushes the WAL files:
```sh
Jan 11 20:50:54 hostname postgres[67313]: 2026-01-11 20:50:54.759 P00   INFO: archive-push command begin 2.57.0: [pg_wal/00000001000000000000001D] --cmd=/nix/store/7r9cifciv77anvhkhgnsawpn5kyv9kp5-pgbackrest-2.57.0/bin/pgbackrest --cmd-ssh=/nix/store/xl51g703s45npf1w4lsql5c78hilcbb7-openssh-10.2p1/bin/ssh --exec-id=67313-5f75ff5b --log-level-console=info --log-level-file=off --pg1-path=/data/postgresql/18 --repo1-path=/data/db-backup --stanza=default
Jan 11 20:50:54 hostname postgres[67313]: 2026-01-11 20:50:54.830 P00   INFO: pushed WAL file '00000001000000000000001D' to the archive
Jan 11 20:50:54 hostname postgres[67313]: 2026-01-11 20:50:54.830 P00   INFO: archive-push command end: completed successfully (73ms)
```

I noticed that `pgbackrest stanza-create` is run in the timer, which means that the errors will occur until the first time the timer is run. The command probably needs to be moved to a one-shot service that is run after the postgres setup.
