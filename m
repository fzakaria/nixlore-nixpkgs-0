From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Fri, 11 Dec 2026 10:05:29 +0000
Message-ID: <600240.c7616893996@nixpkgs.nixlore.dev>
In-Reply-To: <600240@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#issuecomment-7616893996
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211100529.VVFi53Mly35xvpCgHjldKCVKkHEyoAg--mfio89qcj8@z>

> > > This package has a dependency on systemd. However, in its current form, it will build in a systemd-free environment—only to end up being non-functional. That is not acceptable.
> > 
> > 
> > you do realize that in the exact cases where it would not work (that is: systems with no systemd), adding systemd as a runtime dependency will not make it functional? and it's not anything the package can fix?
> 
> Honestly, I get the impression that you don’t want to understand. Here’s a suggestion: add a check to the `checkphase` to verify whether `systemd` is present in the environment. If this check fails, the build process should abort at that point. This solves the problem, and it also means you won’t need `systemd` as a runtime dependency. Incidentally, I’ve already made this suggestion to you before.

Nix builds are sandboxed thus checking for systemd in the sandbox does not tell you whether or not the system has systemd. Packages are often not even built on the system they will run on.
