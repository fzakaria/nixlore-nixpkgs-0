From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Tue, 10 Mar 2026 18:17:31 +0000
Message-ID: <497817.c4033488375@nixpkgs.nixlore.dev>
In-Reply-To: <497817@nixpkgs.nixlore.dev>
References: <497817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817#issuecomment-4033488375
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Q: how do I debug what references are in the fixed output derivations ? I am currently trying to see what happens if I update perf_data_converter to latest head (locally patching this PR first), and apparently something is picked up, but the error message by nix-build is

Something along the lines of 
```
nix-build -A perf_data_converter.deps && strings result | grep -oE '/nix/store/[a-z0-9]{32}-[a-zA-Z0-9_.-]+' | sort -u
```
ought to do the trick
