From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] samba: avoid shebang patching by using correct wrapPython
Date: Tue, 27 Jan 2026 23:10:52 +0000
Message-ID: <480390.c3808022217@nixpkgs.nixlore.dev>
In-Reply-To: <480390@nixpkgs.nixlore.dev>
References: <480390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480390#issuecomment-3808022217
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wow impressive you detected that

for strictDeps or cross-compilation PRs i just compare before and after (or native and cross) using `nix-tree`, `tree` + `diff`, `file` (over the bin/lib dir), or if it's a much smaller package sometimes just `diff -r`.

in this case `nix-tree` showed the dependency on tasn being lost, so i just checked `nix log` for tasn & found that.

i believe Artturin or jtojnar have some tooling to automate most of the above if you're doing these regularly though.
