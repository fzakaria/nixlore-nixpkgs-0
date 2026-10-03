From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua 5.4 is end of life
Date: Sat, 03 Oct 2026 14:51:23 +0000
Message-ID: <569726.c5970280891@nixpkgs.nixlore.dev>
In-Reply-To: <569726@nixpkgs.nixlore.dev>
References: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726#issuecomment-5970280891
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d favor keeping lua5_4, updating it to 5.4.9 via #569266, and migrating consumers individually.

Lua’s versioning scheme explicitly differs from SemVer: 5.4 is the version, while 5.4.9 is a release of that version. Releases preserve ABI compatibility, but moving from 5.4 to 5.5 requires rebuilding embedders/native modules and can introduce language and API incompatibilities. Compatibility flags only address some of those changes.

#569839 makes sense as a prerequisite for updating the public aliases to 5.5. Explicit dependencies let applications retain their required Lua version while the default moves forward. We also retain older Lua versions for compatibility, so removing 5.4 solely because releases have ended would need a consistent policy across those versions.

meta.problems already supports kind = "deprecated" for EOL dependencies. I’d prefer that annotation over a blanket insecure designation unless we establish a concrete security issue or explicitly adopt EOL as the blocking criterion.
