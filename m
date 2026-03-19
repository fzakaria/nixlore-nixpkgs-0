From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: 1.0.4 update broke the app entirely
Date: Thu, 19 Mar 2026 00:53:08 +0000
Message-ID: <500198.c4086717638@nixpkgs.nixlore.dev>
In-Reply-To: <500198@nixpkgs.nixlore.dev>
References: <500198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500198#issuecomment-4086717638
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the solution @x10an14 - opened https://github.com/NixOS/nixpkgs/pull/501183. It appears that the Copilot CLI now explicitly requires the filename to be `copilot` for its own internal self-referencing. When `wrapProgram` renames the target executable from `copilot` to `.copilot-wrapped`, the internal routing logic breaks, it probably thinks it is being invoked as a sub-command, and delegates the execution to `git` (which is where `error: unknown option '--no-warnings'` comes from).

The [nixpkgs manual recommendation](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper) is to use `makeBinaryWrapper` over `makeWrapper` so I think it's best to keep that since the main issue here are the filenames which can still be handled using `makeBinaryWrapper`.
