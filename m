From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Fri, 12 Dec 2025 13:06:38 +0000
Message-ID: <469950.rc2614152941@nixpkgs.nixlore.dev>
In-Reply-To: <469950.rc2613522485@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.rc2613522485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2614152941
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix

>  I don't completely understand why, because I saw other file deletions from $out previously.

Right above creating the tarball, we make the permissions consistent that doesn't include write.

We could add the write bit and move the files around to fix it, but the current approach is better for performance.
I added a comment to why we need to set the store path and why is it different between versions, as it's far from obvious when the tarball creation code is not next to it, thanks!
