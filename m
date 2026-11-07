From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs-cli: 0.1.36 -> 0.1.37, use system aws-lc
Date: Sat, 07 Nov 2026 20:20:57 +0000
Message-ID: <584611.c6712540259@nixpkgs.nixlore.dev>
In-Reply-To: <584611@nixpkgs.nixlore.dev>
References: <584611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584611#issuecomment-6712540259
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can fix the darwin tests with

`__darwinAllowLocalNetworking = true;`

I'd also not mark a package as broken on darwin just because it fails in the sandbox. Hydra does not use a sandbox when building darwin packages, so most users can still use it even if the sandbox build is failing.
