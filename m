From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Sat, 26 Sep 2026 16:37:18 +0000
Message-ID: <494870.c5847961080@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#issuecomment-5847961080
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I finally had some time to go through the module and tried to hunt for bugs. I also had AI help look for silly ones, but reviewed and tested every change myself.

There are four small fixes on a branch against your fork: https://github.com/efficacy38/nixpkgs/pull/4

1. `RequiresMountsFor` was set in `serviceConfig`, so systemd received it under `[Service]` and ignored it (the VM test logs `Unknown key 'RequiresMountsFor' in section [Service]`). Filesystem repository units therefore never waited for their mount. Moved to `unitConfig`.

2. SFTP: `knownHostsFile` defaulted to `null`, but Kopia refuses to connect without `--known-hosts`/`--known-hosts-data`, so that configuration could never work. The option is now required.

3. The repository arguments were assembled as a single shell string and then expanded unquoted, so a path or URL containing a space was split into multiple arguments. They are now a Bash array.

4. Policies: with `policies.declarative = true` and no declared entries, no policy unit was created, so existing policies were never deleted; and snapshots only `wanted` the policy unit, so a failed policy import did not block them. The unit is now created whenever declarative mode is on, and snapshots `require` it.

The one thing I'm genuinely unsure about is the user model. I find the per-snapshot `snapshots.<name>.user` very useful, and it's currently missing in the comparable modules, e.g. restic and borgbackup only expose a single `user` per job, but while verifying it I hit a bug: every service shares the same `KOPIA_CONFIG_PATH` and the same systemd state/cache/log directories, all owned by `backups.<name>.user`. So you can't run the repository service as a privileged user and the snapshots as a user that can read the sources (e.g. `postgres`). It feels like either:

- the per-snapshot user override should go, i.e. one user per backup, using `source.user` for the logical Kopia identity, or
- each distinct user needs its own Kopia connection and private directories.

I left that out of the branch because I couldn't decide which way is intended; would be glad to hear your thoughts.
