From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Sun, 27 Sep 2026 09:44:40 +0000
Message-ID: <522054.c5854761181@nixpkgs.nixlore.dev>
In-Reply-To: <522054@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#issuecomment-5854761181
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking more about this and I think what's missing here is a full backup and recovery story. It's close, but not there yet. This realization comes from me wanting to create a test where I backup and restore Immich in my project. Immich is composed of a database + files on the filesystem so for a holistic backup, we need to backup both atomically and consistently.

At first, I thought I'd need to somehow coordinate the backup of the database and of the files in the filesystem, but Immich does provide an admin api to create its own database backup file and put it in the same location as the files to be backed up. I find this a good pattern since Immich knows exactly what it must save from the database and can do this correctly for its data model. Taking a random dump of the database is good but would not yield the same consistency guarantees.

So the contract here could work for Immich if we added the following hooks in the request part of the contract. The names should be enough to indicate clearly when they would be run.

- `beforeBackup`: Make an admin curl call to Immich to take a backup of the database and store it in a file.
- `afterBackup`: Remove the database backup file.
- `beforeRestore`: Nothing needed for Immich.
- `afterRestore`: Make an admin curl call to Immich to restore from the database backup file and remove the file on success.

The admin curl call all suppose they have access to an admin token with `backup.*` permission in Immich permission lingo. This creates a chicken and egg problem where we can't fully enable the backups on first deployment of Immich since we need Immich up and running first to get the admin token.

Of course, things could go wrong and I'm of the opinion the backup or restore should abort on first issue, print a clear error message and provide low-level commands to be able to run each phase manually.

Anyway, I'm experimenting with this in my project SelfHostBlocks and will report when I think I'm done.
