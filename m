From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Tue, 03 Nov 2026 02:08:25 +0000
Message-ID: <578540.c6593586095@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6593586095
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue goes like this:

- our `wait_for_x()` spins and calls `xwininfo`
- X server starts
- the next `xwininfo` connects to the server - but it's not authenticated yet (no Xauthority)
- because of a Xorg bug, on `xwininfo` disconnect, X server resets itself because it conflates a case of the last _legit_ client disconected (which justifies a reset) from an unauthorized one disconnecting (which doesn't)
- LigthDM detects X server restart and starts a new session
- this new session is not auto-login (!) because of [lightdm bug](https://bugs.debian.org/949830)

LightDM now waits for user to login; `wait_for_x()` waits for Xauthority created. None of these happen. Eventually the test case times out.

This is the theory. I was able to reproduce the failure scenario locally, as well as to validate that a fix resolves the problem on my side. That said, I was not able to reproduce it _without additional waits strategically sprinkled in code_. So...

@Ma27 if I may ask you to try running the test case with https://github.com/NixOS/nixpkgs/pull/582513 and see if it makes it stable. If you confirm, I will send the patch to Xorg.

---

I think one workaround that we could also try is ([from manpage](https://xorg.freedesktop.org/archive/X11R6.8.0/doc/Xserver.1.html)):

```
-noreset
    prevents a server reset when the last client connection is closed. This overrides a previous -terminate command line option. 
```

But of course I prefer actually fixing Xorg.
