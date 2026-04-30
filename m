From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make a library
Date: Thu, 30 Apr 2026 16:13:25 +0000
Message-ID: <515095.c4354139452@nixpkgs.nixlore.dev>
In-Reply-To: <515095@nixpkgs.nixlore.dev>
References: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095#issuecomment-4354139452
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @pkpbynum, can you show me more how you intend to use it?
> 
> an overlay like this should suffice to my understanding:
> 
> ```nix
> final: prev: {
>   nixos-test-driver = pkgs.callPackage ./my/completely/different/implementation { };
> }
> ```

Yes, that's true. I think overriding the option/using `readOnly = false` is just more ergonomic than using an overlay. I'm happy to remove it from this PR if desired.

The primary part of this PR is exposing the test driver as a library: I want to continue using some of the primitives (`Machine`, `VLan`, etc.), but essentially replace the logic in `main`. For example, we have `extraDriverArgs` today, but adding an argument causes the `main` impl to throw with an argparse error--so it's not _really_ extensible without being able to replace `main`. As an extra aside--it would be nice to have the library accessible to enable better DX/intellisense when working with test scripts as separate python files ([e.g.](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/pam/test_chfn.py)).
