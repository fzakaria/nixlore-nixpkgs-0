From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] stdenv: Add CPE fields to meta
Date: Sat, 30 Aug 2025 04:14:56 +0000
Message-ID: <438385.c3238928206@nixpkgs.nixlore.dev>
In-Reply-To: <438385@nixpkgs.nixlore.dev>
References: <438385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438385#issuecomment-3238928206
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil diff between patches shows two places where conflicts happened: two in GCC package and one in meta itself. Conflicts in GCC boil down to the addition of `mainProgram`, and in meta - to lack of optimisation that landed separately in master and was not backported (I’ve replaced `//` with the new code here). If you inspect the new patch visually, it doesn’t have any additional pieces.
