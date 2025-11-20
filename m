From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {go,go_latest}: Default to gccgo on platforms that normal Go doesn't support
Date: Thu, 20 Nov 2025 11:46:16 +0000
Message-ID: <461644.c3557568788@nixpkgs.nixlore.dev>
In-Reply-To: <461644@nixpkgs.nixlore.dev>
References: <461644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461644#issuecomment-3557568788
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I have added a second commit that will also switch to gccgo when cross-compiling to a platform go wouldn't run on. I'm not sure if that's *fully correct* for every type of target, so this might need a closer look, but it would fix cross-compiling to powerpc64-linux. Happy to do further thinking on that one.~~

Ah right, `buildGoModule` would need some further work for cross with gccgo to work:
```
Building subPackage .
/nix/store/92ryq5brvdgb7ci03rnnbnny9s3qwar1-stdenv-linux/setup: line 1784: go: command not found
```
So scratch that for now I guess.
