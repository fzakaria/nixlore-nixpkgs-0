From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Mon, 27 Jul 2026 03:55:33 +0000
Message-ID: <545869.r4783469493@nixpkgs.nixlore.dev>
In-Reply-To: <545869@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#pullrequestreview-4783469493
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, thank you!

For briefcase, I do have a PR to add that, so eventually we can use it: https://github.com/NixOS/nixpkgs/pull/534663

Anyway, I'm running into one issue with this that I didn't run into with the previous anki version.
Overall, everything works, but I use `home-manager` to manage my `prefs21.db`, i.e. this: https://github.com/nix-community/home-manager/blob/e83dffa86cccb6237fe194d4eeb47f41557749d1/modules/programs/anki/default.nix#L415

On current anki, that read-only `prefs21.db` works okay, with this patch, when I try to exit I get stuck in an error popup loop with:

```
  File "/nix/store/d00plmcplidag0nr9jz7i4hpdqsk403a-anki-26.05-lib/lib/python3.14/site-packages/anki/db.py", line 51, in execute
    res = self._db.execute(sql, a)
sqlite3.OperationalError: attempt to write a readonly database

...
  File "/nix/store/d00plmcplidag0nr9jz7i4hpdqsk403a-anki-26.05-lib/lib/python3.14/site-packages/aqt/sync.py", line 108, in on_future_done
    mw.col._load_scheduler()
    ^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute '_load_scheduler'

Traceback (most recent call last):
  File "/nix/store/d00plmcplidag0nr9jz7i4hpdqsk403a-anki-26.05-lib/lib/python3.14/site-packages/aqt/sync.py", line 100, in on_timer
    on_normal_sync_timer(mw)
    ~~~~~~~~~~~~~~~~~~~~^^^^
  File "/nix/store/d00plmcplidag0nr9jz7i4hpdqsk403a-anki-26.05-lib/lib/python3.14/site-packages/aqt/sync.py", line 79, in on_normal_sync_timer
    progress = mw.col.latest_progress()
               ^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'latest_progress'

# ^ above repeated forever until I force-kill it somehow
```

I don't actually think this bug is reallllly related to this change, it's much more likely that an upstream change results in a read-only database hitting this now (or some other more complicated interaction), but since the home-manager module exists on nixpkgs anki, I think it's worth calling out.

I'm kinda on the fence, I feel like maybe we should just merge this anyway, and deal with that separately?
