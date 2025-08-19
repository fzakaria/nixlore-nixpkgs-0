From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: doesn't replace the docker socket with a symlink to its own
Date: Tue, 19 Aug 2025 21:02:00 +0000
Message-ID: <433630.c3202212352@nixpkgs.nixlore.dev>
In-Reply-To: <433630@nixpkgs.nixlore.dev>
References: <433630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433630#issuecomment-3202212352
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue might be that the existing socket could be used by some process, e.g. a docker daemon that's not managed by nix and/or systemd, in which case overwriting the file might not be desirable.
