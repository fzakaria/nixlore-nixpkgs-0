From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Mon, 17 Aug 2026 20:52:06 +0000
Message-ID: <526161.c5320107396@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-5320107396
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AppImage not bundling fuse2 (instead expecting it is installed on the host) is an AppImage problem.

AppImage has bundled fuse3 since 2023; so its fixed there. The issue is older versions that link to fuse2, either statically or dynamically.
I think `fusermount3` supports the libfuse2 protocol, so symlinking `fusermount -> /run/wrappers/bin/fusermount3` could be a reasonable workaround for packages that statically link libfuse2.

> that isn't our problem on a distro level.

I guess not; maybe I'll try to write a libfuse2 -> libfuse3 library and see how far it gets.
