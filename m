From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vikunja-frontend (on aarch64-linux)
Date: Wed, 07 Oct 2026 18:39:02 +0000
Message-ID: <571208.c6044415852@nixpkgs.nixlore.dev>
In-Reply-To: <571208@nixpkgs.nixlore.dev>
References: <571208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571208#issuecomment-6044415852
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just updated to 2.7.0, so I suspect upstream is the likely culprit here. They probably added new tests that are timing sensitive. Looking at one of your timeouts, https://github.com/go-vikunja/vikunja/blob/e7d7f173e40627eb35c913752507ba61c2b895d8/frontend/src/views/user/settings/Mcp.test.ts#L69 , I don't see an obvious timeout control here.

Hydra had also timed out on some tests, so I re-ran them and they passed this time. This should mean they're cached now. If you're not deliberately attempting to build these, then you should be able to use cache.nixos.org now.
