From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: drop dev output from mpv-unwrapped
Date: Sun, 24 May 2026 19:57:46 +0000
Message-ID: <523500.c4529806146@nixpkgs.nixlore.dev>
In-Reply-To: <523500@nixpkgs.nixlore.dev>
References: <523500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523500#issuecomment-4529806146
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

delfin at least builds fine if i change it to use `mpv-unwrapped` instead of `mpv`. figure if we ported the failures over to `mpv-unwrapped` before merging this, it's probably fine.

or an `outputs`-aware `symlinkJoin` might achieve the same thing you're aiming for here with less churn, where derivations using `mpv` can still make use of the .dev contents during the build, but we keep it out of the runtime closure.

happy to sign off on either solution, or some 3rd way, if you're interested in tackling it.
