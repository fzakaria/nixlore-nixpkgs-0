From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: journalctl spam
Date: Wed, 18 Feb 2026 23:35:14 +0000
Message-ID: <486164.c3923786624@nixpkgs.nixlore.dev>
In-Reply-To: <486164@nixpkgs.nixlore.dev>
References: <486164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486164#issuecomment-3923786624
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No response so far. Did a quick search and found logs here:
> 
> ```fish
> du -h .config/BeeperTexts/logs/
> 4.9M	.config/BeeperTexts/logs/renderer
> 36K	.config/BeeperTexts/logs/sqlite_worker-4
> 4.4M	.config/BeeperTexts/logs/sqlite_worker-3
> 140K	.config/BeeperTexts/logs/browser
> 18M	.config/BeeperTexts/logs/sdk
> 484K	.config/BeeperTexts/logs/platform_worker-1
> 8.0K	.config/BeeperTexts/logs/sqlite_worker-5
> 28M	.config/BeeperTexts/logs/
> 
> ll .config/BeeperTexts/logs/sdk/
> .rw-r--r-- 4.2M andy 11 Feb 14:16  sdk-5.log
> .rw-r--r-- 4.2M andy 11 Feb 16:03  sdk-6.log
> .rw-r--r-- 4.2M andy 18 Feb 13:57  sdk-7.log
> .rw-r--r-- 4.2M andy 18 Feb 13:57  sdk-8.log
> .rw-r--r-- 1.8M andy 18 Feb 14:09  sdk-9.log
> 
> head -1 .config/BeeperTexts/logs/sdk/sdk-5.log
> [log] [2026-02-09T23:42:54.458Z] [SDK] {"level":"debug","component":"matrix","component":"client_loop","subcomponent":"decryption_loop","time":"2026-02-09T15:42:54.458160876-08:00","message":"Timeout elapsed, running loop"}
> ```
> 
> so it seems like stdout / journal is redundant. thoughts on redirecting to null? that's what gemini suggested 😆 

I'm very much in favor of redirecting to /dev/null (or, even better, to something like beeperdir/logs/latest.log) until we have a better solution from the beeper folks :)
