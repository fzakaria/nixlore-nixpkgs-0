From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud: fails to start on NixOS 26.05 with missing EGL libraries
Date: Sat, 06 Jun 2026 18:51:18 +0000
Message-ID: <528746.c4640020593@nixpkgs.nixlore.dev>
In-Reply-To: <528746@nixpkgs.nixlore.dev>
References: <528746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528746#issuecomment-4640020593
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes appears to work now both from terminal and just launched via GNOME after I removed the systemd service.

Interesting! It's possible that using a systemd service causes pCloud to start too soon, before some another crucial service is loaded (no idea what that other service could be, just guessing).

Can you test with a delay, something like this?

```
ExecStartPre = "/run/current-system/sw/bin/sleep 10";
```

(ofc. this wouldn't be the solution, but if adding sleep works, then it narrows down the possible causes)
