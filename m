From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 403 -> 404
Date: Sun, 14 Dec 2025 06:39:40 +0000
Message-ID: <466746.c3650332544@nixpkgs.nixlore.dev>
In-Reply-To: <466746@nixpkgs.nixlore.dev>
References: <466746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466746#issuecomment-3650332544
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect structuredAttrs has something to do with it as `urls` is now an array  `urls=([0]="ftp://ftp.invisible-island.net/xterm/xterm-403.tgz" [1]="https://invisible-mirror.net/archives/xterm/xterm-403.tgz")` and fetcher uses it as `for url in $urls; do` (not `${URLs[@]}` or similar).
