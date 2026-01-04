From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Sun, 04 Jan 2026 07:04:36 +0000
Message-ID: <473282.c3707805340@nixpkgs.nixlore.dev>
In-Reply-To: <473282@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#issuecomment-3707805340
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This first commit introduces "switch inhibitors" which are derivations that prevent a switch of a system to a new configuration if those derivations don't have the same hash in both configurations.
> 
> What am I missing in this thought:
> 
> When any dependency of systemd/dbus/dbus-broker is changed in any way, then I need to set that new env to be able to switch.
> 
> For my system I customize systemd.package to change the help output of systemctl which then would also require the env, right?
> 
> This sounds really radical to me to introduce this quickly with such little feedback especially since it could affect a lot more than initially thought.

Only when the derivation changes compared to the previous generation, not every time of course.
