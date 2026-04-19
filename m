From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages: fix evaluation in cross
Date: Sun, 19 Apr 2026 15:08:55 +0000
Message-ID: <511302.c4276184491@nixpkgs.nixlore.dev>
In-Reply-To: <511302@nixpkgs.nixlore.dev>
References: <511302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511302#issuecomment-4276184491
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i understand why it was needed.  The evaluation of the release packages was moved outside of the `makeScopeWithSplicing'`, which broke splicing for them.  Unfortunately the change that broke it also made it so it couldn't be evaluated as one scope without recursion.  Long term I think this will be cleaned up by moving the source/binary sdk combination stuff to metadata generation (updateScript) instead of doing it at eval time.

As for the test, I'm not exactly sure where to put it.  I've been trying to make it so all the tests get picked up by e.g. `dotnet-sdk_8.tests`, so the auto updater will run them.

The closest thing I can find is packages that do something like:

```
  passthru.tests = {
    [...]
    musl = pkgsCross.musl64.openexr;
  };
```

and I can't think of a clean way of setting that up to work for all the sdk packages...
