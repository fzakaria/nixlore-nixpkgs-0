From: "selectL-L" <selectL-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages: Plasma 6.7.5 -> 6.8
Date: Fri, 11 Sep 2026 15:04:48 +0000
Message-ID: <561955.c5636457439@nixpkgs.nixlore.dev>
In-Reply-To: <561955@nixpkgs.nixlore.dev>
References: <561955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561955#issuecomment-5636457439
X-GitHub-Login: selectL-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be able to share some experience here but I could also be VERY wrong so please discount me if it doesn't show up in your testing. 

On my NixOS setup I'm running the plasma 6.7.4 base with 6 packages on 6.7.80 instead (kwin, krdp, xdg-desktop-portal-kde, kdecoration, kpipewire and kglobalacceld) and the latest copy of the protocol definitions for kwin. I didn't get the slow login or audio, my server is headless, but I did get a black screen over krdp even when the connection was fine, it's not the same but I think it's the same root cause.

I found that xwayland was up but not accepting anything, `timeout 5 xset q` exits 124 inside the session but wayland stuff answers fine, and the journal had `plasma-kcminit.service` and `plasma-ksmserver.service` timing out at login, which I think are both X11 clients.

My specific problem was Pipewire was also stuck on it, `pw-dump` printed nothing, and it cares about X because the nixpkgs pipewire.conf loads `libpipewire-module-x11-bell` (line 218) which opens the display at startup, with DISPLAY=:1 imported into the user manager, so I ran `systemctl --user unset-environment DISPLAY` and restarted pipewire, it started working and krdp got a picture I put DISPLAY back and it hung again, so I don't think kwin is blocking pipewire's loop, pipewire is stuck connecting to X like everything else.

I don't actually know why xwayland waits but I did find that kwin looks for the helper at LIBEXEC_DIR + "/plasma-setup-xwayland", its own libexec. plasma-workspace installs that helper into its own libexec, which on a normal distro is the same directory, but on nix they're two different store paths, and plasma-workspace 6.7.4 doesn't ship it at all anyway, so the file kwin looks for never exists here.

I got around it by having kwin skip a startup script that isn't there, and with that everything starts normally and krdp streams. I'm still figuring my way around this so I'm not claiming it's the right fix, but I can share the patch if you'd like.

I'm also very sorry for the waffle, I didn't know how to cut it down because I'm not very well versed in what I'm doing here.
