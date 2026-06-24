From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Wed, 24 Jun 2026 02:26:39 +0000
Message-ID: <528074.c4785350729@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4785350729
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out, the slow compile times of the compiler 3-4h is due the optimization flags causing 1 thread compilation time. The bootstrap llvm and compiler chain are absolute stable, nothing changes there. If you don't bootstrap again, no recompilation. Currently, all versions work with llvm20 and 21 and are locked to one. It builds one specialized llvm version that does not need any support whatsoever.
