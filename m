From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Mon, 26 Jan 2026 20:45:38 +0000
Message-ID: <483150.c3801674801@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3801674801
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 >     * Disabling the tests is not a solution, and will prevent us from catching many kinds of legitimate problems in the future.

I fixed this.

>     * I don’t see any information about what the actual problem with Python 3.14 is at the provided link.

There are no Python 3.14 files for 9.14 (the version in Nix): https://pypi.org/project/ortools/9.14.6206/#files
As soon as you upgrade to 9.15 we can enable it.

>     * There’s a heavy volume of irrelevant changes mixed in with the alleged fixes.

I got to the core problem (pip install wants to connect to the internet) and fixed it.
