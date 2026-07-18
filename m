From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix rpath handling with symlinks in the store
Date: Sat, 18 Jul 2026 18:37:29 +0000
Message-ID: <472652.c5012452482@nixpkgs.nixlore.dev>
In-Reply-To: <472652@nixpkgs.nixlore.dev>
References: <472652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472652#issuecomment-5012452482
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has produced an ***incredible*** slowdown to lix's configure phase in the devshell, taking over 80 seconds when it used to take less than 10. most realpath calls are not necessary and could probably be optimized out by splitting the path and using `test -L` or something to figure out whether something contains links or relative segments before calling an incredibly expensive coreutils binary for no reason. or provide a static `realpath` binary that has trivial overhead maybe?
