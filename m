From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: roslyn-ls
Date: Tue, 02 Sep 2025 00:14:12 +0000
Message-ID: <438429.c3243437662@nixpkgs.nixlore.dev>
In-Reply-To: <438429@nixpkgs.nixlore.dev>
References: <438429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438429#issuecomment-3243437662
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run `fetch-deps` again with the new SDK you'll get a bunch of new dependencies, and it will fix the build.  However, I think it might be caused by a bug or behaviour change in the SDK.  In preview 6 there is a section in project.assets.json:

```
        "packagesToPrune": {
          "Microsoft.Win32.Primitives": "(,4.3.0]",
          "System.AppContext": "(,4.3.0]",
          "System.Collections": "(,4.3.0]",
          "System.Collections.NonGeneric": "(,4.3.0]",
          "System.Collections.Specialized": "(,4.3.0]",
          "System.ComponentModel": "(,4.0.1]",
```

This is for netstandard2.0, and it seems to list a bunch of dependencies to prune (presumably because they are no longer required with that runtime).

However in preview 7, the `packagesToPrune` key is completely missing for netstandard2.0.

It should be safe to add these dependencies, but I'll do some investigation to see if it's a bug in the sdk.
