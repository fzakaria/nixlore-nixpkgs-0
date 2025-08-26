From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceHanPackages: move packages to toplevel only
Date: Tue, 26 Aug 2025 17:51:04 +0000
Message-ID: <437190.r3156698186@nixpkgs.nixlore.dev>
In-Reply-To: <437190@nixpkgs.nixlore.dev>
References: <437190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437190#pullrequestreview-3156698186
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So these packages *are* already built, because they are exposed as individual top-level packages below. I'm not sure why they are *additionally* exposed as `sourceHanPackages`.

There are not going to be many implications of this change. I assume that hydra has to eval a few more packages, not sure whether that is going to make *any* difference.

I wonder whether the `sourceHanPackages` is actually needed or whether we could just do:

```
inherit (callPackage ..) source-han-sans ...;
```

@emilazy WDYT?
