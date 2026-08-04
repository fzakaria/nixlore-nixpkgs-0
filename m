From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: allow building without systemd
Date: Tue, 04 Aug 2026 17:05:31 +0000
Message-ID: <549158.c5182226672@nixpkgs.nixlore.dev>
In-Reply-To: <549158@nixpkgs.nixlore.dev>
References: <549158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549158#issuecomment-5182226672
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > so this wouldn't actually work on a system where systemd is unavailable
> 
> I mean, it does...

No, I mean "unavailable" in the sense of `meta.availableOn`.  Where there is no systemd package available.  What you've done is build for a system that does have a systemd package available, with that systemd package as an input, but told the build system to ignore it.

> I also checked that it successfully evaluates with `systemd`, `systemdLibs` and `systemdMinimal` marked as broken (if you remove `libinput` and `libdisplay-info_0_2` from `buildInputs`, which depend on systemd themselves).

Yes, this is my point.  This change is not helpful as it stands, because it hasn't been tested to actually remove any systemd requirement (and has now been confirmed not to).

(FWIW I don't think that fixing other platforms should necessarily be a _requirement_, so I'd merge this change if it correctly removed the systemd requirement, but I get the impression you're going to be doing more of these, and the fact that this one is wrong suggests you're going to need better some way of assuring yourself that these changes are correct before submitting them, because based on my own experience doing what you're trying to do, I don't expect reviewers to want to put too much work into supporting non-systemd configurations, especially that are not based on fundamental platform constraints.)
 
> Though your second point still stands. I'll try to make it work on `pkgsStatic` or `pkgsMusl`

It won't work on pkgsStatic because GPU stuff is incompatible with pkgsStatic.  pkgsMusl has systemd, so is not interesting for this purpose.
