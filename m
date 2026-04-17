From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Fri, 17 Apr 2026 16:44:44 +0000
Message-ID: <507139.c4269761193@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4269761193
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this seems to work on my machine (MacOS Tahoe)
> 
> ```
> /usr/bin/env codesign --help
> ...
> ```

That won't work if `darwin.sigtool` is installed in the path/profile, we'll get the same error we get now.

Hardcoding the path to `/usr/bin/codesign` might be the only way...  unless we have another way to fix the `libc++abi` error above.   @numinit - any thoughts on this? 

https://github.com/lmstudio-ai/lmstudio-bug-tracker/issues/347
