From: "siliconmeadow" <siliconmeadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.144.0 -> 1.146
Date: Fri, 13 Nov 2026 17:28:22 +0000
Message-ID: <586673.r5895366488@nixpkgs.nixlore.dev>
In-Reply-To: <586673@nixpkgs.nixlore.dev>
References: <586673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586673#pullrequestreview-5895366488
X-GitHub-Login: siliconmeadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux by building vscode from this PR’s head (`nix-build .../archive/pull/586673/head.tar.gz -A vscode`). It builds and launches as 1.146.0.

This also fixes 
#584492, where 1.144.0 fails to build on the ripgrep rm. In the built output:

- resources/app/node_modules/@vscode/ripgrep-universal/bin/linux-x64/rg is a symlink to nixpkgs’ ripgrep-15.2.0.
- Ctrl+Shift+F file search works.

~~On NixOS 26.05 (stable), vscode currently fails to build because of this, so a backport to release-26.05 would be appreciated once this merges.~~

**Edit:** 26.05(stable) is fine as the commit that introduced the problem has been reverted.

Reviewed-by: siliconmeadow <siliconmeadow@users.noreply.github.com>
