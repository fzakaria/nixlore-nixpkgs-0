From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Tue, 13 Jan 2026 04:14:29 +0000
Message-ID: <431640.c3741837388@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3741837388
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this would essentially make success of activation / deployment depend on the availability of an external service

I agree that doing the check may be excessive for the remote repositories, but it should be okay for local repositories. How about an option to enable it, but default it to off?

---

I looked into the stanza initialization issue further and came across this [documentation](https://www.postgresql.org/docs/current/continuous-archiving.html#BACKUP-ARCHIVING-WAL), which suggests that letting the archival fail before the initial timer run can introduce a small denial-of-service risk:

> While designing your archiving setup, consider what will happen if the archive command or library fails repeatedly because some aspect requires operator intervention or the archive runs out of space. For example, this could occur if you write to tape without an autochanger; when the tape fills, nothing further can be archived until the tape is swapped. You should ensure that any error condition or request to a human operator is reported appropriately so that the situation can be resolved reasonably quickly. The pg_wal/ directory will continue to fill with WAL segment files until the situation is resolved. (If the file system containing pg_wal/ fills up, PostgreSQL will do a PANIC shutdown. No committed transactions will be lost, but the database will remain offline until you free some space.)
