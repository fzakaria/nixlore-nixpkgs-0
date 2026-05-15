From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Fri, 15 May 2026 13:46:25 +0000
Message-ID: <515997.c4460278469@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-4460278469
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is not finished yet (It's a big one but it seems to be going well so far), but I think I've got something smaller that we could use while the upstream is doing a full fix: https://github.com/NixOS/nixpkgs/pull/520445

Feel free to test it. This one is more direct and replaces the compiler lookup only without modifying what the build system itself does. I opened that one, because I read the patch a couple of times and I'm still not sure it does things the really right way. Instead, we can substitute the answer we know ahead of time. It should work with any wrapper overridden in stdenv too.

Also it doesn't cause linux rebuilds, just <100 darwin, so doesn't need staging.
