From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Remove `fakeroot` from `checkInputs`
Date: Fri, 26 Sep 2025 07:22:11 +0000
Message-ID: <446259.r3270535389@nixpkgs.nixlore.dev>
In-Reply-To: <446259@nixpkgs.nixlore.dev>
References: <446259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446259#pullrequestreview-3270535389
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps consider adding something like

```nix
passthru.tests = lib.optionalAttrs (!stdenv.isDarwin) {
  withAllTests = rsync.overrideAttrs (_: { checkInputs = [ fakeroot ]; });
}
```

This will unfortunately rebuild all of rsync again and run some tests twice, but has the benefits of:
1. Keeping all tests which don't require extra dependency running even if you don't run `passthru.tests`
2. Not losing any tests on CI
3. Keeping consumers of rsync free of the fakeroot dependency.

Alternatively, just set `doCheck = false` on the main derivation and move both `doCheck = true` and `checkInputs` into `passthru.tests.withChecks` or similar. This will eliminate running tests twice (and will also speed up rebuilds a bit).
