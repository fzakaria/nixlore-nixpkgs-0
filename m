From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get julia working on aarch64-darwin (redux)
Date: Tue, 19 Aug 2025 15:29:46 +0000
Message-ID: <434986.r3132854281@nixpkgs.nixlore.dev>
In-Reply-To: <434986@nixpkgs.nixlore.dev>
References: <434986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434986#pullrequestreview-3132854281
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm great to see someone picking this up!

I ran `nix-build -A julia` on my `aarch64-darwin` machine and it did succeed, but at the end of the build it printed over a hundred messages like this; any idea why?

```
codesign_allocate: fatal error: string table not at the end of the file (can't be processed) in file: /nix/store/lyqz9wv77gw7nrdlx7fg40wqc3hifdcv-julia-1.11.6/share/julia/compiled/v1.11/Pkg/tUTdb_JkRIM.dylib.dSYM/Contents/Resources/DWARF/tUTdb_JkRIM.dylib
libc++abi: terminating due to uncaught exception of type std::runtime_error: codesign_failed: 1
find: 'codesign' terminated by signal 6
```

Also, it looks like a couple CI jobs are failing, you might want to take a look at those.
