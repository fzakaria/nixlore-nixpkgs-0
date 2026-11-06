From: "MysaaJava" <MysaaJava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sm64ap: init at 0-unstable-2026-07-27
Date: Fri, 06 Nov 2026 13:19:17 +0000
Message-ID: <557853.c6685774372@nixpkgs.nixlore.dev>
In-Reply-To: <557853@nixpkgs.nixlore.dev>
References: <557853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557853#issuecomment-6685774372
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Differences between our PRs are:
- You fall back on bundled version of ixwebsocket when system version is not found. For our use case, it's useless because submodules are not fetched, and therefore the bundled version is never available
- You add help options to sm64ap. IMO this should be merged to sm64ap itself, as it is not related to building the package.
- `substituteInPlace src/pc/platform.c --replace-fail 'SDL_GetPrefPath("", "sm64ex")' 'SDL_GetPrefPath("", "sm64ap")'` Once again, this is sm64ap who decided to put this in the same directory as sm64ex, and therefore if you want this modified, i think you should modify it on sm64ap project itself. Also, i'm not sure we want this, as players might want their preferences to be the same regardless of activation of archipelago.
- `enableParallelBuilding = true;`
- For sm64ap makefile, you use `shell pkg-config --libs apcpp` which will never work, as no one ever pkg-configed
- More globally, you keep compatibility with the old submodules system, and i did not. I don't know if we should get annoyed with this old system as it is non-reproductible and does not match the dependencies as described in nixpkgs
- `substituteInPlace Makefile --replace-fail " cmake " " ${lib.getExe cmake} "`, same remark as above
- We are maintainers in our own PRs.

My PR has been merged, therefore i let you change your PR to incorporate your changes if you still feel like doing so.
