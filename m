From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Tue, 27 Oct 2026 21:45:01 +0000
Message-ID: <553221.c6454375112@nixpkgs.nixlore.dev>
In-Reply-To: <553221@nixpkgs.nixlore.dev>
References: <553221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221#issuecomment-6454375112
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened

- #579802,

which takes a different approach to the canonicalization: it resolves each `-L` path one component at a time in bash. That leaves no `realpath` to batch, so there's no E2BIG concern, and it also fixes the remaining correctness bugs in that code (ancestor symlinks, `..` after a symlink, relative symlink targets). Its second commit adopts your idea of skipping directories that were already processed, while keeping the directory glob as @RaitoBezarius asked. I think it covers what this PR set out to do. Let me know if your ROS setup hits a case it misses.
