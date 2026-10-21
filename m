From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Wed, 21 Oct 2026 01:27:05 +0000
Message-ID: <569770.c6305723332@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6305723332
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay so checking back in, the watcher service errors disappear after applying a patch created by my agent (adding an overlay to my nixpkgs that creates a rewrapped opencode with the following added to the wrapper).

```
--prefix LD_LIBRARY_PATH : "${final.lib.makeLibraryPath [ final.stdenv.cc.cc.lib ]}"
```

It's kinda hacky but it did seem to resolve the issue. Again I didn't really investigate this thoroughly but it seems there is some kind of problem here with an internal dep failing to load a shared library due to our packaging.
