From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] which: fix musl build
Date: Mon, 19 Jan 2026 19:00:04 +0000
Message-ID: <481556.c3769728509@nixpkgs.nixlore.dev>
In-Reply-To: <481556@nixpkgs.nixlore.dev>
References: <481556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481556#issuecomment-3769728509
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of staging is to batch rebuilds more than it is to do them outside of master.  If we have a coreutils change and a glibc change and a util-linux change, we don't want to do separate full rebuilds for each of those, given that each one takes most of our Hydra resources for a week or more.  Populating the cache from each PR prior to doing that would mean we could only afford to merge about one such PR a week, so it's not practical.
