From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Thu, 07 Aug 2025 17:24:19 +0000
Message-ID: <431640.c3165113903@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3165113903
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But S3 is precisely not a local repo.

The issue is not with local repositories. The issue is with the archive directory, which will most likely be on the same machine as the postgres instance, and if the backup command is run on the same machine as the postgres instance. There is no issue with file permissions of backups as far as I can tell. While S3 is not supported by the NixOS module, SMTP is fully supported and would have the same problem I listed in the original post even though the backup contents would live on a different machine.

I'll try to create a failing NixOS test to better demonstrate the problem and make a PR with my proposed fix. That will have to wait until the weekend though.
