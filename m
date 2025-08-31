From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: fix patch hash instability by using fetchpatch
Date: Sun, 31 Aug 2025 18:00:51 +0000
Message-ID: <438974.c3240308603@nixpkgs.nixlore.dev>
In-Reply-To: <438974@nixpkgs.nixlore.dev>
References: <438974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438974#issuecomment-3240308603
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch2` doesn’t filter out the `index …` lines, and those grow as the repository does, which I guess happened at the worst possible time here. So you should use `fetchpatch` (if you don’t need renames) or append `?full_index=1` to the URL. Known, tragic bug. We have no good patch fetcher.
