From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Wed, 21 Jan 2026 11:02:09 +0000
Message-ID: <462247.c3777481235@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#issuecomment-3777481235
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was backported upstream, yeah.

https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13894#note_642957
https://gitlab.haskell.org/ghc/ghc/-/merge_requests/14835

```nix
      ++ lib.optionals ((lib.versions.majorMinor haskell.compiler.ghc9123.version == "9.12" && lib.versionOlder haskell.compiler.ghc9123.version "9.12.3") || (lib.versions.majorMinor haskell.compiler.ghc9123.version != "9.12" && lib.versionOlder haskell.compiler.ghc9123.version "9.14.1")) [
```

I guess?
