From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Dbus connection error
Date: Sun, 27 Sep 2026 14:14:44 +0000
Message-ID: <567313.c5856619643@nixpkgs.nixlore.dev>
In-Reply-To: <567313@nixpkgs.nixlore.dev>
References: <567313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567313#issuecomment-5856619643
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed report! I'm the author of 5c636d9 and took a close look — as far as I can tell, the regression came from #553446 rather than this commit:

- Your nixpkgs update fixed it by pulling in the revert of #553446 (#563795), while 5c636d9 is still in effect in master — so if this commit were the cause, the issue would have stayed.
- In this scenario old and new code behave identically: both list users via logind `ListUsers` (root only shows up once run0 creates a session). With that session alive, the old D-Bus lookups succeed too, so the old code forked the same root child and failed the same way at `new_session()` (`/run/user/0/bus` not up yet). The "/run/user/0 wouldn't exist → skip" behavior mentioned in the other thread is just the new skip branch; the old code had no skip at all.

One real gap this does highlight, though: stc treats "user manager up but session bus not ready" as a hard failure (exit 4). If run0 sessions come back someday, a short wait/retry on the user bus would make that window safe.
