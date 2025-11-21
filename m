From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nautilus: artifacts and crash after update to mesa 25.3.0, also affects other GTK4 applications
Date: Fri, 21 Nov 2025 09:18:57 +0000
Message-ID: <463220.c3562117033@nixpkgs.nixlore.dev>
In-Reply-To: <463220@nixpkgs.nixlore.dev>
References: <463220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463220#issuecomment-3562117033
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this too, on an intel laptop.  A system closure from ~a week ago from nixpkgs c5ae371 is fine, ones since are broken.

mesa 25.2.6 -> 25.3.0 is one of the few graphics-stack related differences across that gap.  I was trying to track down the cause of corruption problems in fractal, but it turns out that gnome-system-monitor, which draws constantly-updating graphs, is a really good demonstration of the issue.

What's odd though, is that I don't see the same issues on identical binaries, running on my amd desktop.

And it matters where the binary runs: using waypipe to draw from one to the other, things running on the intel laptop still show problems when displayed remotely, and things running on the amd desktop are fine even on the laptop.  I have some other machines with different generations of intel chips that I can try later, but anyway, I have an easy reproducer test case.
