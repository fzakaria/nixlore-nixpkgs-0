From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.125.0 -> 0.128.0
Date: Fri, 01 May 2026 07:29:54 +0000
Message-ID: <515153.rc3172470602@nixpkgs.nixlore.dev>
In-Reply-To: <515153.rc3172382536@nixpkgs.nixlore.dev>
References: <515153@nixpkgs.nixlore.dev> <515153.rc3172382536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515153#discussion_r3172470602
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix

Thanks for the suggestion!

I addressed this by making the release profile tweaks conditional: we keep the upstream settings on Darwin, since stripping them was causing the binary to grow too large on aarch64-darwin and hit the ld64 "ARM64 branch out of range" issue.

This seems to fix the problem locally, but I’m wondering—would you consider using `-ld_classic` a more robust approach here?
