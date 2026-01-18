From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Sun, 18 Jan 2026 23:40:28 +0000
Message-ID: <481464.rc2702868697@nixpkgs.nixlore.dev>
In-Reply-To: <481464.rc2702852996@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev> <481464.rc2702852996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#discussion_r2702868697
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix

Tried `  propagatedNativeBuildInputs = [ makeWrapper ];` and that fails with `wrapProgram: command not found` so something weird is going on

I have to sleep so I'll dig tomorrow

`propagatedBuildInputs = [ pkgsBuildTarget.makeWrapper ];` gets us what we want, cross shebangs.
