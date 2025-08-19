From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-console: crash when exiting kgx application + other gtk apps
Date: Tue, 19 Aug 2025 12:40:30 +0000
Message-ID: <434889.c3200598027@nixpkgs.nixlore.dev>
In-Reply-To: <434889@nixpkgs.nixlore.dev>
References: <434889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434889#issuecomment-3200598027
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it happens since my last flake update I suppose it's triggered by the bump of `gnome-shell` (`48.3` -> `48.4`) (https://github.com/NixOS/nixpkgs/pull/432208).

Therefore tagging @NixOS/gnome 

After checking issues in upstream for a few minutes I found these things:

- ["Force Quit" is SIGKILLing the gnome-shell process instead of the app](https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/8604) (actually a duplicate of the below)
  - [MetaWindow.get_pid() returns PID of Gnome Shell for Nautilus windows](https://gitlab.gnome.org/GNOME/mutter/-/issues/4038)
- [GTK4 apps crash upon closing with nvidia-driver-580, sometimmes taking down the session](https://bugs.launchpad.net/ubuntu/+source/nvidia-graphics-drivers-580/+bug/2120628) (my flake update also bumped the `nvidia-x11` package to `580.76.05`)
  - https://forums.developer.nvidia.com/t/580-65-06-gtk-4-apps-hang-when-attempting-to-exit-close/341308
  - https://forums.developer.nvidia.com/t/580-release-feedback-discussion/341205/14
  - https://forums.developer.nvidia.com/t/580-release-feedback-discussion/341205/111 ("The fix will be in the next 580 release, it just missed the cutoff for 580.76.05.")

@jcstryker do you also have a Nvidia GPU? If so there is our root cause 😆

A workaround seems to be available, although I did not try it: https://forums.developer.nvidia.com/t/580-release-feedback-discussion/341205/20 (setting `GSK_RENDERER=ngl` in `/etc/environment`
