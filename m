From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use DT_RPATH for alsa-lib instead of LD_LIBRARY_PATH
Date: Tue, 06 Oct 2026 09:21:22 +0000
Message-ID: <569098.c6013251451@nixpkgs.nixlore.dev>
In-Reply-To: <569098@nixpkgs.nixlore.dev>
References: <569098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569098#issuecomment-6013251451
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested some variants of the derivation locally with the help of Claude and it seems that most of the things can be done through `runtimeDependencies` and `patchelfFlags` without disabling `autoPatchelf`: https://github.com/mirkolenz/infra/commit/7643e321d66d40d2fe59bd558415ce8af9162e02

I also unified `isElf` and `isLinux` in my derivation as it's basically the same for this binary package and leads to some simplification. Currently I don't have a linux machine that's capable of testing voice input inside Claude Code directly, but the install check seems to work as expected. Does it solve your issue? What do you think about this version?
