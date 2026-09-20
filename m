From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark as broken on aarch64-linux (last successful Hydra build 2024)
Date: Sun, 20 Sep 2026 19:16:04 +0000
Message-ID: <565239.c5752024188@nixpkgs.nixlore.dev>
In-Reply-To: <565239@nixpkgs.nixlore.dev>
References: <565239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565239#issuecomment-5752024188
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> honestly, there is no need to do (linux aarch64) + (darwin) when isAarch64 covers both cases. You can change this for all 3 packages. just test for stdenv.hostPlatform.isAarch64

Thanks for the review! I originally split them because the packages are actually failing for completely different reasons on aarch64-linux versus aarch64-darwin.

My main concern with consolidating them into a single isAarch64 check is maintainability: if someone later fixes the build for just one platform (e.g., they fix Darwin and don't have a Linux machine to test) and they remove the isAarch64 flag, it will immediately re-break aarch64-linux on Hydra.

Splitting them allows future maintainers to easily fix and remove the flags independently. It is also a more historically common pattern in Nixpkgs and makes the specific failure conditions much easier to grep/search for.

Does that reasoning make sense to keep them separated? If you strongly prefer the single check for brevity, I can change it, but I'd want to add a descriptive comment clearly warning about both platforms.

Edit: I'm also not 100% sure if this would inadvertently mark aarch64-{freebsd, netbsd, openbsd} as broken, just in case the Unix package actually works on any of those.
