From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everest{,-bin}: init at 5806 (work around nixpkgs-update bot)
Date: Sun, 19 Oct 2025 22:29:20 +0000
Message-ID: <452674.c3420011598@nixpkgs.nixlore.dev>
In-Reply-To: <452674@nixpkgs.nixlore.dev>
References: <452674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452674#issuecomment-3420011598
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this needed? Should this be considered a bug of nixpkgs? CC @NixOS/dotnet.

This will keep breaking when the runtime is updated.  You need to pull the .net 8 target packages into the sdk like:

```
  dotnet-sdk =
    with dotnetCorePackages;
    sdk_9_0
    // {
      inherit
        (combinePackages [
          sdk_9_0
          sdk_8_0
        ])
        packages
        targetPackages
        ;
    };
```

That's assuming it needs to target both 8 and 9.  If it only needs 8 it would be:

```
  dotnet-sdk =
    with dotnetCorePackages;
    sdk_9_0
    // {
      inherit (sdk_8_0)
        packages
        targetPackages
        ;
    };
```

Running fetch-deps after that should remove them.
