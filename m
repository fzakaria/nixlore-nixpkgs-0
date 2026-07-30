From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: wrap in an FHS environment to fix the embedded bun
Date: Thu, 30 Jul 2026 02:50:31 +0000
Message-ID: <545426.c5125806721@nixpkgs.nixlore.dev>
In-Reply-To: <545426@nixpkgs.nixlore.dev>
References: <545426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545426#issuecomment-5125806721
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for doing this! Instead of making the `kiro-cli` package FHS, I think generally there is another `-fhs` package. Maybe this is just a refactor so that unwrapped is `kiro-cli` and the FHS one is `kiro-cli-fhs` ?

I researched this (with AI assistance) and see that there is plenty of precedent in Nixpkgs in both directions, and the choice is primarily based on whether what's broken is core or the ecosystem. If the package is fundamentally broken without FHS, then FHS is the main package. Else if the package works but something optional is broken like plugins (as in the case of vscode), then the main package is pure and there's a `-fhs` alternative.

In this case, Kiro CLI is almost entirely broken without FHS. Both the default TUI and the `--v3` UI are broken, and only the `--legacy-ui` works. So, IMO there is a strong case to leave FHS as the default.
