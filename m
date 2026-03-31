From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome,electron: Gets stuck on `Etc/Unknown` (UTC) if `systemd-timedated` sets `/etc/localtime`
Date: Tue, 31 Mar 2026 17:49:11 +0000
Message-ID: <499098.c4164360317@nixpkgs.nixlore.dev>
In-Reply-To: <499098@nixpkgs.nixlore.dev>
References: <499098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499098#issuecomment-4164360317
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`chromium`, `google-chrome` and `electron` all share the same logic implemented in <https://github.com/chromium/chromium/blob/146.0.7680.164/services/device/time_zone_monitor/time_zone_monitor_linux.cc>.

https://github.com/chromium/chromium/blob/146.0.7680.164/services/device/time_zone_monitor/time_zone_monitor_linux.cc#L179-L194

https://github.com/chromium/chromium/blob/146.0.7680.164/services/device/time_zone_monitor/time_zone_monitor_linux.cc#L126-L137

Meaning if `TZ` is unset, it will read and watch `/etc/localtime`, `/etc/timezone` and `/etc/TZ`.

If you enable debug logging, you can even see this in action.
```shellSession
$ google-chrome --enable-logging=stderr --v=1 |& grep time_zone_monitor
[327624:327624:0331/173719.259562:VERBOSE1:services/device/time_zone_monitor/time_zone_monitor.cc:31] timezone reset to UTC
[327624:327624:0331/193720.517027:VERBOSE1:services/device/time_zone_monitor/time_zone_monitor.cc:31] timezone reset to Europe/Berlin
```
while running in another terminal:
```shellSession
$ sudo rm /etc/localtime
$ sudo ln -s /etc/zoneinfo/Europe/Berlin /etc/localtime
```
```js
// before `rm`
Intl.DateTimeFormat().resolvedOptions().timeZone
'Europe/Berlin'

// after `rm`
Intl.DateTimeFormat().resolvedOptions().timeZone 
'UTC'

// after `ln`
Intl.DateTimeFormat().resolvedOptions().timeZone
'Europe/Berlin'
```
