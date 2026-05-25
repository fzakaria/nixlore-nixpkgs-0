From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Mon, 25 May 2026 03:58:50 +0000
Message-ID: <493004.c4531365396@nixpkgs.nixlore.dev>
In-Reply-To: <493004@nixpkgs.nixlore.dev>
References: <493004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493004#issuecomment-4531365396
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow thanks for checking that @artemist :). I 

> but it does not seem to work for me,

What exactly happens there? Does it simply skips patching the shebang and keeps the build platforms shebang there?

> We also can't unconditionally add `bash` to `buildInputs` since that would cause an infinite loop.

Are you saying that specifically for curl this won't work? Or for the general solution suggested in https://github.com/NixOS/nixpkgs/pull/481311 ? If we are focusing on `curl` only, then I believe we can use `lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)`.

I was thinking of another idea for the general case: Add a fixup hook in cross compilation that will check if there are build platform dependencies in the host's `''${!outputBin}/bin` (this should also take into account the rare case where buildPlatform == targetPlatform). What do you think?
