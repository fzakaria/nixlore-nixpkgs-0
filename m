From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Sun, 31 May 2026 08:11:08 +0000
Message-ID: <526161.c4586139264@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-4586139264
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gocryptfs` seems to has fuse3 logic, but tries to invoke `fusermount` from `$PATH`, and to get this to work in fstab entries, 88cddfbfb5accf02f357a42835f5e7d26ca6db82 added `fuse2` to its binary, it doesn't use the library parts.

Asking here as someone might know: Do we have the suid wrappers (`/run/wrappers/bin`) in `$PATH` when mounting from fstab at bootup?
