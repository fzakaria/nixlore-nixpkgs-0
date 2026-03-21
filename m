From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama-cuda
Date: Sat, 21 Mar 2026 20:44:28 +0000
Message-ID: <458056.c4104357336@nixpkgs.nixlore.dev>
In-Reply-To: <458056@nixpkgs.nixlore.dev>
References: <458056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458056#issuecomment-4104357336
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #457424. The regression was from collapsing cuda_cudart to a single output, which tripped some assertions in `buildRedist`. On current master it evaluates fine:

```sh
$ nix eval --json nixpkgs#cudaPackages.cuda_cudart.meta.broken
false
```

Update your nixpkgs input if you're still seeing this.
