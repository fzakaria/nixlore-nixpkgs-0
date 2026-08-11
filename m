From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ioquake3: fix riscv cross-compiation
Date: Tue, 11 Aug 2026 18:34:29 +0000
Message-ID: <550737.c5257286514@nixpkgs.nixlore.dev>
In-Reply-To: <550737@nixpkgs.nixlore.dev>
References: <550737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550737#issuecomment-5257286514
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting find. I always assumed mumble was used for in game voice chat via the libraries, and hosted directly on the dedicated server. Do you have any details how the integration is supposed to happen? Just looking at https://github.com/ioquake/ioq3/blob/main/docs/voip-readme.txt suggested to me that there is a builtin voip chat that doesn't require starting a background program.
> 
> Worst case risc5 builds just remove that dependency.

if you can see, there is no reference to any mumble library in Cmake https://raw.githubusercontent.com/ioquake/ioq3/588393618dbc82e7207c21c6ddecca229944a03a/CMakeLists.txt

For me it reads like Mumble is completely outside of ioquake3, like server and client communication etc. All what ioquake3 can do is to use a Mumble hook to supply "positioning data" to Mumble https://raw.githubusercontent.com/HumbleNet/quake3/refs/heads/master/voip-readme.txt

So no need for build dependency :)
