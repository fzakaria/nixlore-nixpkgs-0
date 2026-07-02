From: "jiannmeng" <jiannmeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: wrong timezone
Date: Thu, 02 Jul 2026 08:24:33 +0000
Message-ID: <505374.c4863705725@nixpkgs.nixlore.dev>
In-Reply-To: <505374@nixpkgs.nixlore.dev>
References: <505374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505374#issuecomment-4863705725
X-GitHub-Login: jiannmeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time with Google and some AI to try to understand this. I'm not well-versed in Linux stuff, but this is what worked for me so far:

`services.automatic-timezoned.enable = true;` updates `/etc/timezone` during runtime.

Chromium apps read the `TZ` environment variable for the timezone. They don't seem to check `/etc/timezone`.

Within nixos configuration, you can't declaratively set `TZ` since `automatic-timezoned` only works during runtime. So Chromium check `TZ` and just gets `UNDEFINED` which becomes UTC.

Solution is a script that runs after login (via systemd) that checks /etc/timezone and sets TZ. Then Chromium picks up the right timezone.
