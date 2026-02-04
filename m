From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextflow: 24.08.0-edge -> 25.10.2
Date: Wed, 04 Feb 2026 08:27:08 +0000
Message-ID: <479574.c3846044441@nixpkgs.nixlore.dev>
In-Reply-To: <479574@nixpkgs.nixlore.dev>
References: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574#issuecomment-3846044441
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for troubleshooting this. The initial issue is there https://github.com/NixOS/nixpkgs/issues/192396 and was actually on SGE, not slurm (my bad !) . In practice, any job longer than 10 min was killed due to the missing `user.name`.
I tried to fix this in Nix directly but had to resort to `export NXF_OPTS=-D"user.name=apraga"` in my shell.
Unfortunately, I no longer have access to slurm to test it...

Your fix seems to work, would you mind 1) merging the update 2) open a PR for your fix ?

Thanks
