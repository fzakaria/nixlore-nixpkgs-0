From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba: nmbd crashes on startup
Date: Sat, 28 Mar 2026 15:52:57 +0000
Message-ID: <502964.c4148321041@nixpkgs.nixlore.dev>
In-Reply-To: <502964@nixpkgs.nixlore.dev>
References: <502964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502964#issuecomment-4148321041
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No clue whether it's related in any way, but named (from BIND9) also crashed for me besides nmbd. There might be a common cause between those two. It might also be completely unrelated. I'm not directly seeing much overlap in dependencies between them. Possibly something in the kernel or something low-level?

It worked for me with nixpkgs commit b40629e.

On hydra with nixpkgs 6c9a78c09ff4d6c21d0319114873508a6ec01655 it also aborted, but the test succeeded: https://hydra.nixos.org/build/324726496/log

With f59e980846fe86cd831899cd032fdbd1d6054086 it didn't abort yet: https://hydra.nixos.org/build/324080839/log

This seems the first commit: 490a861fd99d76cfb6f86076c40a04bd07783628 I can find where it crashed in hydra: https://hydra.nixos.org/build/324203213/log

Hope this helps finding the bad commit
