From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.4.0-devel3 -> 0.4.0-devel3-unstable-2026-03-10
Date: Sun, 07 Jun 2026 03:33:48 +0000
Message-ID: <521218.c4641313131@nixpkgs.nixlore.dev>
In-Reply-To: <521218@nixpkgs.nixlore.dev>
References: <521218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4641313131
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the workaround, @Aleksanaa. I investigated this issue. The cause, the cache key is only MAJOR.MINOR, and no version-string change that would separate the cache key has been made since 0.4.0-devel3; meanwhile cache invalidation is done by mtime comparison, and Nix normalizes mtimes to 1970. In the follow-up PR that switches to building from GitHub, I'm planning to apply a source patch that changes the cache key from the current MAJOR.MINOR to the full version string.
