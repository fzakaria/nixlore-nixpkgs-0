From: "Dev380" <Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.50 -> 8.0
Date: Wed, 04 Nov 2026 14:51:49 +0000
Message-ID: <581481.c6633779723@nixpkgs.nixlore.dev>
In-Reply-To: <581481@nixpkgs.nixlore.dev>
References: <581481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581481#issuecomment-6633779723
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! My PR to update to 0.7.4 just got merged so there's a conflict now. By the way, here's some stuff my agent told me to tell you about your PR, I hope this will help:

 - psd-suspend-sync isn't substituted. Installed copy still calls /usr/bin/profile-sync-daemon, and gdbus/systemd-inhibit are unpatched → suspend-sync silently fails.
 - 8.0's dep_check hard-fails without flock and findmnt (util-linux). Code also needs pgrep/pkill (procps), awk (gawk). None are in the package PATH or the module's path.
 - --replace-fail "sudo " matches nothing but a usage string; the util-linux.bin/coreutils args are unused.
 - --replace-fail "/usr/" sends the systemd hint path to $out/lib/systemd/user/psd.service, but fixup moves units to share/systemd/user → the check is always false.
 - nixos/modules/services/desktops/profile-sync-daemon.nix still uses sync/unsync; upstream 8.0 unit is startup + ExecStartPost=resync + ExecStopPost=recover, so recovery only happens on next
   start instead of on stop.
