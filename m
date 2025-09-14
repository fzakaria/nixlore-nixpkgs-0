From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: propagate .override
Date: Sun, 14 Sep 2025 12:11:56 +0000
Message-ID: <441853.c3289492678@nixpkgs.nixlore.dev>
In-Reply-To: <441853@nixpkgs.nixlore.dev>
References: <441853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441853#issuecomment-3289492678
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do think that not being able to express this kind of thing nicely is a wart of `by-name`.

With the same idea used in #442066, we could probably also make overrides "first class", something like:

```nix
{
  type = "override";
  package = "foo";
  override = self: old: {
    bar = old.bar.override { foobar = self.foobar_1_0; };
  };
}
```

This would then **not** go through `callPackage` again.
