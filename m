From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Mon, 27 Jul 2026 04:27:45 +0000
Message-ID: <545869.c5087266374@nixpkgs.nixlore.dev>
In-Reply-To: <545869@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#issuecomment-5087266374
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On current anki, that read-only `prefs21.db` works okay, with this patch, when I try to exit I get stuck in an error popup loop with:
> 
> ```
>   File "/nix/store/d00plmcplidag0nr9jz7i4hpdqsk403a-anki-26.05-lib/lib/python3.14/site-packages/anki/db.py", line 51, in execute
>     res = self._db.execute(sql, a)
> sqlite3.OperationalError: attempt to write a readonly database

Are you just running the package or did you set the Home Manager module to use this version of Anki? Errors like that are to be expected if you just ran the package as is, since the Home Manager module uses a  custom add-on to handle stuff like the read-only database. I tested this PR, and it worked fine with the HM module for me.
