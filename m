From: "cashmeredev" <cashmeredev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshpiper: init at 1.5.3
Date: Tue, 17 Mar 2026 21:07:57 +0000
Message-ID: <497076.c4078016805@nixpkgs.nixlore.dev>
In-Reply-To: <497076@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076#issuecomment-4078016805
X-GitHub-Login: cashmeredev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! Addressed all points:
 - Replaced `runCommand` key generation with snakeoil certs from `ssh-keys.nix`
 - Switched `handleTest` to `runTest` in `all-tests.nix`
 - `authorizedKeys` now deployed via `systemd.tmpfiles.rules` with `L+` instead of `cp` in preStart
 - Upstream key generation uses `umask 077` subshell instead of `chmod`
