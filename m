From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp: cpu controller for cgroup2 missing, cpu controller not available from start
Date: Sat, 05 Sep 2026 02:45:06 +0000
Message-ID: <548648.c5548828359@nixpkgs.nixlore.dev>
In-Reply-To: <548648@nixpkgs.nixlore.dev>
References: <548648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548648#issuecomment-5548828359
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks the patch looks okay.
> 
> You can proceed with a PR if you want.
> 
> > # Clean up the cgroup dirs ananicy-cpp creates so the next start is silent
> >       # (otherwise it warns "cgroup cpu80 already exists, ignoring" on every
> >       # restart). rmdir --ignore-fail-on-non-empty is a no-op if a process is
> >       # still in the cgroup.
> >       ananicy-cpp.serviceConfig.ExecStopPost =
> >         let
> >           cleanup = pkgs.writeShellScript "ananicy-cpp-cgroup-cleanup" ''
> >             for d in /sys/fs/cgroup/cpu80 /sys/fs/cgroup/cpu85 /sys/fs/cgroup/cpu90; do
> >               [ -e "$d" ] && rmdir --ignore-fail-on-non-empty "$d" 2>/dev/null
> >             done
> >           '';
> >         in
> >         [ "${cleanup}" ];
> 
> I am not sure about this though. why are we hardcoding specific cgroups? Are these created by default behaviour of ananicy-cpp? or influenced by a ruleset like the one cachyos has?

Yes, created by ananicy-cpp, so we have to clean it up.
