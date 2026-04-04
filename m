From: "jiannmeng" <jiannmeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: wrong timezone
Date: Sat, 04 Apr 2026 07:53:20 +0000
Message-ID: <505374.c4186709679@nixpkgs.nixlore.dev>
In-Reply-To: <505374@nixpkgs.nixlore.dev>
References: <505374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505374#issuecomment-4186709679
X-GitHub-Login: jiannmeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zh4ngx I retried below on both nixpkgs Beeper as well as the AppImage (via appimage-run), deleting the `~/.config/BeeperTexts` folder each time:

- `time.timeZone = "Asia/Kuala_Lumpur"`
- `services.automatic-timezoned.enable = true;`

Always had the same timezone issue.

However I found something odd, and it might not be an electron issue after all.

If i switch `time.timeZone` to "Europe/Zurich", Beeper suddenly follows my system time. I tried a few more: "Europe/Paris", "America/New_York", and always Beeper followed the system timezone.

However every time I used anything from "Asia/*", Beeper would reset back to UTC and not follow system time. I tried "Asia/Kuala_Lumpur", "Asia/Bangkok", "Asia/Macau", "Etc/GMT-8" (which would be my timezone)
