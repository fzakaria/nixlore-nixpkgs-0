From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] R updates
Date: Mon, 20 Jul 2026 20:11:36 +0000
Message-ID: <539315.c5026821327@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315#issuecomment-5026821327
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-next was merged (it was a very short cycle due to the new infra), so things will need to be rebuilt.
There's also a small revert change to the R package, which is why there's a conflict currently.
Running `git fetch upstream && git merge upstream/master` seems to fix the merge conflict by itself, the by-name migration doesn't get messed up.

If we want to rebuild everything after the staging-next merge, we should probably merge the patchShebangs change to the builder that would also cause everything to be rebuilt:
https://github.com/NixOS/nixpkgs/pull/543153
