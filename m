From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Sun, 08 Nov 2026 06:16:16 +0000
Message-ID: <565635.c6718130487@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6718130487
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am somewhat confused. Theoretically I see how this could have caused breakage: `pkgsStatic` is cross-compiling (as I keep forgetting), and therefore compiler paths are no longer embedded with this PR, as they should have been before. Except.. that's not actually true? Before this PR, just the executable name, not the full path, gets embedded. Which doesn't match at all with what whispers showed up here, in a cross-arch test: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4117349567. After this PR, it's just the regular default `gcc` and `g++`. In the end they're the same error, just trying to call a different binary in each case.

Anyway! `GO_EXTLINK_ENABLED` is the reason that you saw it working fine when you first tested with this PR (because it wasn't being equivalently applied), and the fact that it now is applied in the same way is why it doesn't work anymore. Go is being told by default to pick external linking, which wasn't the case when you first tested. To fix that you can either provide a compiler, like you did (no environment variable required though), or override it to use internal linking via `linkmode=internal`. I think my follow-up PR cleaning up that variable might improve the situation here for usecases like that, but it's not a regression from before this PR.

In any case, I don't think this PR makes the situation worse in regards to this specific example. I'm pretty sure the friction here just came from this getting ironed out.

I think that the fact that the toolchain was looking for the C compiler on PATH, both before and after these changes, is a good sign that other usecases won't see a breaking change? (Or at least reduces the scope of any.)
