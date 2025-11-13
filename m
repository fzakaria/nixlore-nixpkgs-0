From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm
Date: Thu, 13 Nov 2025 09:51:05 +0000
Message-ID: <460725.c3526849857@nixpkgs.nixlore.dev>
In-Reply-To: <460725@nixpkgs.nixlore.dev>
References: <460725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460725#issuecomment-3526849857
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was correctly closed as it has nothing to do with nixpkgs. The issue stems from this part of your system config:

https://github.com/worldofgeese/fleek-nix-darwin/blob/9cccaa6f0726b0f388ec5604e118b9a938846f56/M-02877/darwin.nix#L3-L6

`aarch64-apple-darwin` is the incorrect host triple, the correct one is `arm64-apple-darwin`. But the even more correct solution is to remove these lines from your config entirely, there is no reason to set them.
