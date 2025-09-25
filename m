From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 21:38:47 +0000
Message-ID: <446056.c3336028540@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3336028540
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well RIP that idea I suppose. Then we essentially have three options:

- Refactor Ghostty to not use `embedFile` too extensively (very hard and would require major surgery)

- Somehow fix the root issue (doesn't seem likely either since the bug lies in the core of Zig's intern pool)

- Somehow forcibly patch the compiler to not fragment the build into so many pieces so that we get the same effect as compiling in a machine with fewer physical cores

I have to be honest, all three options suck. I'll have to ask around in both the Ghostty team and potentially upstream Zig maintainers, and see if we can get a solution that actually works. Part of what makes this really annoying is that I don't have access to any build machines that have more than 16 cores, so it would be nearly impossible for me to debug this and make sure it would still work.
