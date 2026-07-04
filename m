From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calendar-cli: fix build on darwin
Date: Sat, 04 Jul 2026 18:45:03 +0000
Message-ID: <497560.c4883445366@nixpkgs.nixlore.dev>
In-Reply-To: <497560@nixpkgs.nixlore.dev>
References: <497560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497560#issuecomment-4883445366
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The builder afaik cannot create files/dirs in / during build?
> It shouldn't try to because `writableTmpDirAsHomeHook` sets `$HOME`.

unfortunately, the test cleans the os.environ (including the $HOME)

```
        with patch.dict(os.environ, {}, clear=True):
             result = get_davclient()
```

but IDK why the `//.config/caldav/calendar.conf ` is a directory (Errno 21) not a file...
