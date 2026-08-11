From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Tue, 11 Aug 2026 20:48:48 +0000
Message-ID: <533880.c5258686112@nixpkgs.nixlore.dev>
In-Reply-To: <533880@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#issuecomment-5258686112
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I again bumped the version, now to [1.10.0](https://github.com/jorio/gitfourchette/releases/tag/v1.10.0).

A new test case tries to start `ssh-agent` which fails in a sandboxed build even if I add `openssh` as a `nativeCheckInputs`. `ssh-agent` tries to access `$HOME/.ssh` which is an invalid, non-existent path in a sandboxed build. I decided to just skip this single test case for now.

Everything else works as before. Pygments is now a hard requirement in the upstream project, so I changed it here as well.
