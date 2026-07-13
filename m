From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.logrotate
Date: Mon, 13 Jul 2026 03:46:19 +0000
Message-ID: <540342.c4954239154@nixpkgs.nixlore.dev>
In-Reply-To: <540342@nixpkgs.nixlore.dev>
References: <540342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540342#issuecomment-4954239154
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this relevant? [systemd/systemd#17737](https://github.com/systemd/systemd/issues/17737)

Oh! Thank you, that issue is pretty old, but that is probably what happened:
```
defaultMachine # [   14.394170] rtc_cmos 00:05: setting system clock to 2026-07-09T08:01:59 UTC (1783584119)
defaultMachine # [   14.397762] systemd-journald[269]: Time jumped backwards, rotating.
```
e.g. clock went forward -> systemd triggered timer -> clock went back before logrotate actually processed files -> file was not rotated...


I guess the timing at which the rtc was processed changed with an unrelated change...

Now to decide how to deal with that... I'm not sure how to wait on that event, so checking timestamp on failure and retrying is the best I can come up with right now, but I'll think it over a bit more.
