From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Mon, 26 Oct 2026 13:16:26 +0000
Message-ID: <578908.c6416939996@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#issuecomment-6416939996
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up making a similar fix when getting intel-llvm working (#578539), but another required fix ended up being this: https://github.com/Skyb0rg007/nixpkgs/commit/ab8f1077efcf2bf5a2cf003707dc450bbb13274b

Turns out the tests all write to the same file, so running them in parallel is a race condition. Probably should be fixed upstream but my linked commit is at least a workaround for now.
