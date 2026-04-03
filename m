From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fmd-server
Date: Fri, 03 Apr 2026 07:51:55 +0000
Message-ID: <505992.c4182387394@nixpkgs.nixlore.dev>
In-Reply-To: <505992@nixpkgs.nixlore.dev>
References: <505992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505992#issuecomment-4182387394
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly, switching to commit https://github.com/NixOS/nixpkgs/commit/1a5741a079d9214ded7e3b4cac5ecc9a13edf4a4 after building successfully once like you did and building it worked initially, but after performing a system garbage collection it failed again. Not sure what causes this.

Ah, I should have thought of that, it's a common pitfall: if you change the build recipe of something, but without changing its declared hash, it won't be built again if it's been built successfully once, because a derivation with the same hash is already in the store.
