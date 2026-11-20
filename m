From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasmtime: checks fail with `error: linker lld not found` (on `x86-64-v2` or higher)
Date: Fri, 20 Nov 2026 15:35:32 +0000
Message-ID: <575846.c7043586812@nixpkgs.nixlore.dev>
In-Reply-To: <575846@nixpkgs.nixlore.dev>
References: <575846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575846#issuecomment-7043586812
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anyone else confused: Checks are broken but they only execute on ≥x86-64-v2, which is not the default buildPlatform. (I adjusted the issue title to make this clearer.)

The fix should be adding lld to where cargo expects it. It might be picky about where it expects to find it. In another context with similar issues, I needed to do this:

https://codeberg.org/Atemu/rmk-config/src/commit/0b0343fc3dbc24b970ecda46220f195239f643d7/package.nix#L29-L53
