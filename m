From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: remove pkexec setuid wrapper
Date: Tue, 03 Feb 2026 23:07:34 +0000
Message-ID: <485657.c3844289919@nixpkgs.nixlore.dev>
In-Reply-To: <485657@nixpkgs.nixlore.dev>
References: <485657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485657#issuecomment-3844289919
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkexec is non-optional part of polkit. Since polkit is part of the de-facto standard freedesktop environment on most distros, pkexec is as well.

It is widely used in GNOME and adjacent desktops:

https://github.com/search?q=org%3AGNOME%20pkexec&type=code
https://github.com/search?q=org%3Aelementary+OR+org%3Axfce-mirror+OR+org%3Amate-desktop+OR+org%3ABuddiesOfBudgie+OR+org%3Alinuxmint+pkexec&type=code&p=1

And across Nixpkgs too:

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20pkexec&type=code

So while it would be nice to remove it and other setuid programs in favour of `run0`, I think it is too soon to drop it by default.

Doing so will probably require a cross-distro effort and porting programs upstream first.

https://discussion.fedoraproject.org/t/replacing-sudo-pkexec-with-run0-experiments-and-issues/137035
