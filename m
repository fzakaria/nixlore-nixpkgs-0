From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB: RC Version 1.0rc2 fails to build due to new Systemd file installation
Date: Fri, 26 Sep 2025 20:33:06 +0000
Message-ID: <446002.c3340443792@nixpkgs.nixlore.dev>
In-Reply-To: <446002@nixpkgs.nixlore.dev>
References: <446002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446002#issuecomment-3340443792
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also just for notice @JohnRTitor, it seems that the upstream service will need to be overriden to configure a `WorkingDirectory=`, as by default the daemon will [start polluting `/` with logs](https://gitlab.archlinux.org/archlinux/packaging/packages/openrgb/-/commit/6973f8788a8ae40c3cb505207621d2929652c05f). Not sure if you want to handle this in the package, since the NixOS module already has its own service that bypasses the problem.
