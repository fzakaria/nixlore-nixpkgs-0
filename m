From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.python.withPackages: respect package set overrides
Date: Tue, 20 Oct 2026 00:26:04 +0000
Message-ID: <556255.rc4320242323@nixpkgs.nixlore.dev>
In-Reply-To: <556255.rc4320141090@nixpkgs.nixlore.dev>
References: <556255@nixpkgs.nixlore.dev> <556255.rc4320141090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556255#discussion_r4320242323
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -210,11 +210,23 @@ let
>                self;

i found this in the python docs, so its somewhat documented

### How to enable interpreter optimizations? {#optimizations}

The Python interpreters are by default not built with optimizations enabled, because
the builds are in that case not reproducible. To enable optimizations, override the
interpreter of interest, e.g using

```nix
let
  pkgs = import ./. { };
  mypython = pkgs.python3.override {
    enableOptimizations = true;
    reproducibleBuild = false;
    self = mypython;
  };
in
mypython
```
