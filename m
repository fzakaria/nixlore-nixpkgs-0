From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Tue, 26 Aug 2025 22:57:20 +0000
Message-ID: <431820.c3225987233@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3225987233
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excuse me for not like doing a super deep read into this, I'm pretty exhausted rn, but heres my immediate thoughts.

If I recall, windows searches PATH for dlls, so one solution is obviously to use `lib/` and wrap the program and set PATH to include lib. Unlike linux I dont think windows has any special ld env variables, so its just PATH.
Another option, if I remember right (dont trust me lol), windows 7 and lower doesn't have support for syscalls which set dll paths, so if we drop theoretical support for win 7 and lower, then we can wrap the program with a binary that directly sets dll paths.
https://learn.microsoft.com/en-us/windows/win32/api/libloaderapi/nf-libloaderapi-adddlldirectory
idk how I feel about symlinking lib into bin, but I suppose it sounds... sound.
Something I havent really seen, is maybe there is room for exploring a new output dir convention for windows? `exe` or something? Just throwing some brainstorming around.
Also, if we're working with source code, we can pretty easily just directly patch it to load the library directly
https://learn.microsoft.com/en-us/windows/win32/api/libloaderapi/nf-libloaderapi-loadlibrarya

I personally think the best approach is to take the more technically appealing solution of patching using `LoadLibrary` when possible, and then when we find a program where that cannot be done, we revisit and allow it to set a precedent. I don't know if it does, but I also have a hunch that children processes inherit their parents libraries on windows, so we could also just use a super simple loader that calls `LoadLibrary` for each library.

Apologies if anything I said is factually incorrect, I don't really have a windows VM on hand to test these things out.

EDIT: dropping this here for anyone who doesnt know this exists: https://learn.microsoft.com/en-us/windows/win32/dlls/dynamic-link-library-search-order
