From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Wed, 14 Jan 2026 17:24:07 +0000
Message-ID: <431640.c3750685348@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3750685348
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running the pgBackRest program on the same device doesn’t have any affect on the security or integrity of the backups of the target is append-only, for example S3 with file retention policies.

In the case of S3 the repo is not a local repo. The repo is on S3. Where you run pgBackRest doesn't define whether the repo is local - the question is whether the data is on the same machine where PostgreSQL runs.

Even if you meant a locally hosted S3-alternative like minio or such, it would still, for most configuration things, be similar to a remote repo - you wouldn't run into the problems mentioned in this ticket.

---

Thanks for all the other examples, though. NFS, external disk, local PITR are valid use-cases, I guess.
