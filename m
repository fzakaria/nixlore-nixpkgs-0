From: "sur4y" <sur4y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickup: 3.5.185 -> 3.5.230
Date: Mon, 27 Jul 2026 12:22:40 +0000
Message-ID: <542323.c5091232091@nixpkgs.nixlore.dev>
In-Reply-To: <542323@nixpkgs.nixlore.dev>
References: <542323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542323#issuecomment-5091232091
X-GitHub-Login: sur4y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I independently came across this PR while updating ClickUp myself, and ended up with a patch that addresses the updater failure discussed here.

My patch fixes the update script by having it pass `--source-key=src.src`, since `clickup.src` is the AppImage wrapper while the fixed-output source is nested at `clickup.src.src`. I also updated the package to the latest version, 3.5.262, and updated the desktop entry handling to use `desktop-file-edit`.

I verified that the updater completes successfully and that the package builds and launches on x86_64-linux.

My commit is available here: https://github.com/sur4y/nixpkgs/commit/86ddb6e2f2ef

Happy for this to be cherry-picked, or I can open a new PR. Lmk!

cc @booxter
