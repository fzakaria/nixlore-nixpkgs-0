From: "jiannmeng" <jiannmeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: wrong timezone
Date: Fri, 03 Apr 2026 07:39:54 +0000
Message-ID: <505374.c4182348779@nixpkgs.nixlore.dev>
In-Reply-To: <505374@nixpkgs.nixlore.dev>
References: <505374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505374#issuecomment-4182348779
X-GitHub-Login: jiannmeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this workaround: 

```
{
  systemd.services."systemd-timedated".environment.SYSTEMD_ETC_LOCALTIME = "/etc/localtime";
}
```

as per https://github.com/NixOS/nixpkgs/issues/499098#issuecomment-4173715348

It didn't fix the timezone issue in Beeper.

I installed Google Chrome, and checking the timezone via `Intl.DateTimeFormat().resolvedOptions().timeZone` in Dev console, it showed `Asia/Kuala Lumpur` which is correct.

It seems the workaround works for Chrome, and presumable the other chromium apps in the issue, but had no effect on Beeper :(
