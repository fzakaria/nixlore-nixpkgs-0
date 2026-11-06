From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix build number and commit
Date: Fri, 06 Nov 2026 00:56:28 +0000
Message-ID: <583790.c6673693474@nixpkgs.nixlore.dev>
In-Reply-To: <583790@nixpkgs.nixlore.dev>
References: <583790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583790#issuecomment-6673693474
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter I reproduced it locally. Starting from 0.8.0, `nix-update llama-cpp --version 0.9.0` gave exactly the `package.nix` from #583290, with stale `buildNumber` and `buildCommit`. Without `--version` it picked the nightly tag b12140 and failed to fetch `vb12140`. `nix-update -u llama-cpp` gave exactly the `package.nix` from this PR. So update.sh itself works, and using it as you suggested is the way to go.
