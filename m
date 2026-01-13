From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbstluftwm: fix build with GCC 15
Date: Tue, 13 Jan 2026 15:51:03 +0000
Message-ID: <478026.c3745088939@nixpkgs.nixlore.dev>
In-Reply-To: <478026@nixpkgs.nixlore.dev>
References: <478026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478026#issuecomment-3745088939
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed the build failure. The problem was that I used `nix-prefetch-url + nix hash convert` to set the hash, but `fetchpatch` leads to different hashes due to some patch-specific processing. That didn't fail my local build as the patch was already in the store.
