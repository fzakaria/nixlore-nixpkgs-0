From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: disable maintenance mode via environment variables
Date: Fri, 29 May 2026 17:21:56 +0000
Message-ID: <525255.c4577926012@nixpkgs.nixlore.dev>
In-Reply-To: <525255@nixpkgs.nixlore.dev>
References: <525255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525255#issuecomment-4577926012
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to review before the end of the weekend.  I'm slightly surprised I didn't hit this problem when I made this fix, as the test repo I was using absolutely had submodules!

Without yet having looked at the code, a possible alternative to `GIT_CONFIG_*` environment variables -- not that I don't love some good Bash insanity -- is to use a global Git config file created in a temporary directory, and if there's a config file provided (which is the reason I didn't go with this option originally), reference that file by calling `git config --global include.path <file>`.
