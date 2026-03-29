From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bats: use writeText instead of passAsFile
Date: Sun, 29 Mar 2026 20:00:25 +0000
Message-ID: <498267.c4150981278@nixpkgs.nixlore.dev>
In-Reply-To: <498267@nixpkgs.nixlore.dev>
References: <498267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498267#issuecomment-4150981278
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This sounded surprising to me too so I figured double checking this and reporting upstream was a good first bite. I _do_ see an error status with a missing file, though it will pass on a dir that has no .bats files. I'm not familiar enough with `passAsFile` under the hood to know if that would make sense here.

If `__structuredAttrs` is enabled `$testScriptPath` is empty, so we're calling `bats ""`. I would expect the empty string to still be treated as some sort of argument, even if it is empty, because it is quoted.
In other PRs related to `__structuredAttrs` I've had to explicitly make sure that e.g. lists of flags don't have empty strings because software complains about the empty arguments, so maybe it's just me being surprised by `bats`' behaviour because of that.

> > I also noticed that if you try to call `getExe` on `bats.withLibraries [ ... ]` you get an eval warning - how would you feel about letting `withLibraries` inherit `meta.mainProgram` from `bats` itself?
> 
> That makes sense. Should it just inherit the whole meta?

Could do. I'm a bit of two minds if inheriting the whole meta makes sense for something that is not the actual package but a `symlinkJoin`.
