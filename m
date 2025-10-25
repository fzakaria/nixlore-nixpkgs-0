From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: 3.2.4 -> 3.6.1
Date: Sat, 25 Oct 2025 01:23:22 +0000
Message-ID: <439262.r3379324336@nixpkgs.nixlore.dev>
In-Reply-To: <439262@nixpkgs.nixlore.dev>
References: <439262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439262#pullrequestreview-3379324336
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some digging to try and get the node_modules hashes for you on Darwin.

Turns out that even if you change `platforms` to `platforms.unix`, surrealist requires webkitgtk, which is both broken on Darwin and requires libgbm, which propagates libdrm, which explicitly doesn't support Darwin. If you _would_ like to get this working on Darwin, that appears to be what you'd need to deal with.

(In general, though, if you need Darwin help for something simple like getting a FOD hash, you can ping the darwin-maintainers team here on GitHub)
