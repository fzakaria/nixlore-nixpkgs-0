From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: music-assistant: generated systemd unit leads to seccomp violation coredump
Date: Fri, 10 Apr 2026 21:13:14 +0000
Message-ID: <506696.c4226758231@nixpkgs.nixlore.dev>
In-Reply-To: <506696@nixpkgs.nixlore.dev>
References: <506696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506696#issuecomment-4226758231
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @mweinelt .

So, as half-expected, downgrading from v2.7.8 to v2.6.3 makes MA grumpy:
```
Apr 10 11:02:37 rpi4 mass[5280]: 2026-04-10 11:02:37.339 WARNING (MainThread) [music_assistant.cache] Performing database migration from 7 to 5
Apr 10 11:02:37 rpi4 mass[5280]: 2026-04-10 11:02:37.342 ERROR (MainThread) [music_assistant] Error doing task: Task exception was never retrieved
Apr 10 11:02:37 rpi4 mass[5280]: Traceback (most recent call last):
(snip)
Apr 10 11:02:37 rpi4 mass[5280]: sqlite3.OperationalError: no such column: base_key
Apr 10 11:02:37 rpi4 mass[5280]: 2026-04-10 11:02:37.357 INFO (MainThread) [aiorun] Entering shutdown phase.
```

I'll give `disabledModules` a shot, but as i have no experience with it i might end up having to stick to my shoddy set up for the moment. I appreciate the help, in any case!
