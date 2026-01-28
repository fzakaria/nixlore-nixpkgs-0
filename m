From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luafilesystem: 1.8.0 -> 1.9.0
Date: Wed, 28 Jan 2026 18:22:28 +0000
Message-ID: <484662.c3813040477@nixpkgs.nixlore.dev>
In-Reply-To: <484662@nixpkgs.nixlore.dev>
References: <484662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484662#issuecomment-3813040477
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > pl.path requires LuaFileSystem
> 
> I've seen that before in other context. Not sure why. Maybe some transitive deps not propagated or hidden. Or maybe the CPATH is different for 5.5 and it can't find it (I dont believe it but there are some changes in LUA_(C)PATH defaults between the interpreters)

It means something went wrong loading luafilesystem.
The penlight package wraps the `require` in a `pcall` and hides the real error message: 
- https://github.com/lunarmodules/Penlight/issues/515
