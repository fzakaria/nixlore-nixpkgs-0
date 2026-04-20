From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patreon-downloader: init at 32
Date: Mon, 20 Apr 2026 22:59:03 +0000
Message-ID: <507156.c4284799111@nixpkgs.nixlore.dev>
In-Reply-To: <507156@nixpkgs.nixlore.dev>
References: <507156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507156#issuecomment-4284799111
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that AspNetCore still appears in deps.json though I use `combinePackages`. Not sure how to deal with that...

You'll probably want to do something like this:

https://github.com/NixOS/nixpkgs/pull/510960/changes

```nix
  dotnet-sdk =
    with dotnetCorePackages;
    sdk_10_0
    // {
      inherit (sdk_9_0)
        packages
        targetPackages
        ;
    };
```

What that means is that it'll use SDK 10, with the targeting packages from SDK 9.  `combinePackages` is only necessary if you need to target multiple runtimes.

You should also be able to omit `dotnet-runtime`, and it'll default to `dotnet-sdk.runtime`, which should be fine.
