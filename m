From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yafc-ce: fails to launch on aarch64-darwin
Date: Thu, 09 Jul 2026 20:57:26 +0000
Message-ID: <530072.c4929467982@nixpkgs.nixlore.dev>
In-Reply-To: <530072@nixpkgs.nixlore.dev>
References: <530072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530072#issuecomment-4929467982
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has fixed the issues by building and bundling the SDL libraries without relying on Homebrew. See https://github.com/Yafc-CE/yafc-ce/pull/671 for details.

The new libraries won't be in the repo until [this workflow-created PR](https://github.com/Yafc-CE/yafc-ce/pull/673) is merged.

It may still make sense to do something like set `DYLD_LIBRARY_PATH` to the location of the nix-provided libraries and omit the library copying step of the build process. 

From digging into this a bit more, it looks like `LD_LIBRARY_PATH` is set for libraries listed in [`runtimeDeps`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md?plain=1#L120). macOS uses `DYLD_LIBRARY_PATH` instead of `LD_LIBRARY_PATH`. I'm probably missing something though because it seems like this would affect every dotnet package that uses `dlopen()` on macOS.
