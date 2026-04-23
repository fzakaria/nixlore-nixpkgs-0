From: "nicolas-guichard" <nicolas-guichard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: support __structuredAttrs = true
Date: Thu, 23 Apr 2026 09:54:24 +0000
Message-ID: <512134.c4303432542@nixpkgs.nixlore.dev>
In-Reply-To: <512134@nixpkgs.nixlore.dev>
References: <512134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512134#issuecomment-4303432542
X-GitHub-Login: nicolas-guichard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I wonder how that worked before ?

It worked because `__structuredAttrs` was unset, so even though `bazelFlags` was an array in Nix, `bazelFlags` was a plain string in Bash. But when `__structuredAttrs` is set `bazelFlags` is an array in Bash and that case was broken.

> ... or am I misunderstanding what the goal is here ?

The goal of this PR is to fix the `__structuredAttrs = true` use-case. And the point of the change to bant is just to prove it works indeed. This is not really fixing anything on the bant side.
