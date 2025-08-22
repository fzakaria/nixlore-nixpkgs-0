From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Fri, 22 Aug 2025 17:49:21 +0000
Message-ID: <432251.c3215151055@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3215151055
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how this happened, but /var/run should be a symlink pointing to /run, not its own directory:
```
$ file /var/run
/var/run: symbolic link to ../run
```
I run an impermanent system which also does not persist most of var, so it *might* be possible to fix this issue by moving the imposter `/var/run` to something like `/var/run-old` and then reboot? If this is because of a race condition in some service (read on), then that may not help, but it is my best idea to "un-stuck" your machine at this point in time.

The relevant code in systemd is here: https://github.com/systemd/systemd/blob/88fb7776198eeacacb699a301155d3f557aba443/tmpfiles.d/var.conf.in#L12
Crucially, it is `L` (not `L+`), which means it won't ever try to override an existing `/var/run`, even if it is wrong. That would explain why its not going away by switching the nixpkgs version. The curious thing is why it is even there in the first place.

The thing i would *guess* (this is pure speculation at this point!!!): Some service did not have a requires/after to wait for the tmpfiles setup service. It ran in a race condition, noticed `/var/run` did not exist, and created it. Judging by the contents of your `/var/run`, if this hypothesis is correct, it'd likely have to be one of `gdm` or `NetworkManager`. Neither of them explicitly waits for tmpfiles service, so the digging would be quite painful i imagine.
