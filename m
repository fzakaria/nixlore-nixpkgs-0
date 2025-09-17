From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgbackrest: 2.55.1 -> 2.56.0
Date: Wed, 17 Sep 2025 13:29:53 +0000
Message-ID: <443717.c3303025877@nixpkgs.nixlore.dev>
In-Reply-To: <443717@nixpkgs.nixlore.dev>
References: <443717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443717#issuecomment-3303025877
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This commit seems to have added a requirement for a lock to `restore`: [pgbackrest/pgbackrest@8cdd9ce#diff-fca94c6118f5942f673a94140c6f9134db3413250a31308848c578ca7f12eb1c](https://github.com/pgbackrest/pgbackrest/commit/8cdd9ce1c4ab6cca508932a41a3013374d7547ef#diff-fca94c6118f5942f673a94140c6f9134db3413250a31308848c578ca7f12eb1c)
> 
> The docs tell me that there is a `--lock-path` option that could potentially be helpful: https://pgbackrest.org/command.html
> 
> It's interesting that only the `sftp` test fails, but not the `posix` test. The commit mentioned above also mentions something like:
> 
> > Therefore, no lock is needed for restores with a remote role [...]
> 
> (continuing my investigation)

That definitely explains why this a problem now and only with that test situation, but I'm not sure what would be the best approach without using a directory both users can write to during use, with --lock-path or by making sure the tmp folder is created and permissioned on boot.
