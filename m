From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: unable to log in
Date: Tue, 17 Mar 2026 04:51:50 +0000
Message-ID: <490431.c4072324751@nixpkgs.nixlore.dev>
In-Reply-To: <490431@nixpkgs.nixlore.dev>
References: <490431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490431#issuecomment-4072324751
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating on my laptop, I'm now also facing the same issue. Completely different hardware but the same issue, the issues is still present on latest nixos-unstable.
Other distros apparently also had similar issues, see:
- https://bbs.archlinux.org/viewtopic.php?id=308372
- https://bbs.archlinux.org/viewtopic.php?id=308483
- https://forums.opensuse.org/t/no-graphical-login-after-gnome-49-update/188389
- https://forum.manjaro.org/t/gdm-fails-after-update-black-screen-blinking-cursor/181816
- https://forum.manjaro.org/t/unable-to-get-gdm-to-work-following-stable-update-2025-12-15/183932

Any of the fixes listed in those pages do not work under NixOS.

As this issue kind of went under I think it's fair to ping the maintainers of the nixos gnome team.

@bobby285271 
@dasj19 
@hedning 
@jtojnar 

To describe the issue in my case again:
GDM starts correctly, but I'm unable to login. Logging in with the correct password does not put me into Gnome Shell and simply boots me back to the default GDM screen. Clicking on my user then again shows "Authentication Error" and I'm unable to interact with GDM anymore. This is under a full Wayland and AMD setup.
The output of the display-manager unit shows the following:
```
Mär 17 05:47:05 framework gdm-password][5171]: gkr-pam: unable to locate daemon control file
Mär 17 05:47:05 framework gdm-password][5171]: gkr-pam: stashed password to try later in open session
Mär 17 05:47:05 framework gdm-password][5171]: pam_unix(gdm-password:session): session opened for user thestachelfisch(uid=1000) by (uid=0)
Mär 17 05:47:05 framework gdm-password][5171]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Mär 17 05:47:05 framework gdm-password][5171]: pam_unix(gdm-password:session): session closed for user thestachelfisch
Mär 17 05:47:05 framework gdm[4676]: Gdm: GdmDisplay: Session never registered, failing
```
