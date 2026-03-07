From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.92.0 -> 0.111.0
Date: Sat, 07 Mar 2026 15:10:35 +0000
Message-ID: <486323.c4016674697@nixpkgs.nixlore.dev>
In-Reply-To: <486323@nixpkgs.nixlore.dev>
References: <486323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486323#issuecomment-4016674697
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the file system ordering on different systems/disks is still an issue.  
> Maybe the patch could be extended to remove every problematic Cargo.toml file.

@TomaSajt based on your comment, I pushed a follow-up change that scans git dependencies and prunes nested `Cargo.toml` files that are not backed by the root `Cargo.lock`. This avoids unrelated embedded manifests being picked up during vendoring.

> fails for me on x86-linux

@kirillrdy could you please try building it again and see whether this resolves the x86_64-linux failure?
