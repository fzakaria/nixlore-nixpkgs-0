From: "moonpiedumplings" <moonpiedumplings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: fix #256074
Date: Tue, 28 Jul 2026 17:41:22 +0000
Message-ID: <521713.c5107644215@nixpkgs.nixlore.dev>
In-Reply-To: <521713@nixpkgs.nixlore.dev>
References: <521713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521713#issuecomment-5107644215
X-GitHub-Login: moonpiedumplings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this also pin the other dependencies of Typst and others? I know `quarto check` can run "strict" tests for particular dependencies.

Nothing needs to be pinned, everything else works fine. `quarto check` whines about dependencies but runs anyways and the check works.

As for pandoc, that postFixup patch makes it work.

However, I did have issues with caches breaking, seemingly related to different versions of deno. Both `~/.cache/quarto/sass` and `examplequartoproject/.quarto` had to be deleted before quarto check or quarto render would work properly without crashing. 

I am wondering how to handle this, and if it is worth implementing a solution like patching quarto or the wrapper to handle or delete caches?

EDIT: another problem is that the fix implemented here will probably break when pandoc in nixpkgs is updated to 3.8 or later.
