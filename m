From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todoist-electron: incorrectly reports current time throughout app
Date: Sat, 05 Dec 2026 17:44:15 +0000
Message-ID: <597729.c7442451269@nixpkgs.nixlore.dev>
In-Reply-To: <597729@nixpkgs.nixlore.dev>
References: <597729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597729#issuecomment-7442451269
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dastarruer, I’m doing some testing — since you are on NixOS - do you have `time.timeZone` set?

Could you also run these and paste the output?

    timedatectl
    ls -l /etc/localtime
    echo "TZ=$TZ"
    systemctl is-active automatic-timezoned tzupdate

And:

- Do you have any automatic timezone change tool configured? (`services.automatic-timezoned`, `services.tzupdate`)?
- In Todoist, open devtools (Ctrl+Shift+I) and run `Intl.DateTimeFormat().resolvedOptions().timeZone` in the console. What does it print?
