From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: 0.42.0 -> 1.0.0
Date: Wed, 18 Mar 2026 13:17:34 +0000
Message-ID: <498876.c4082505820@nixpkgs.nixlore.dev>
In-Reply-To: <498876@nixpkgs.nixlore.dev>
References: <498876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498876#issuecomment-4082505820
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug upstream with `TestGetVersionsSinceOrder` was fixed yesterday https://github.com/steveyegge/beads/commit/0e13cb52399c60f76d53170689eb1195ad2bf1

You can either use `fetchpatch` to patch the release (it's better than moving to an `unstable` version)
```nix
  patches = [
    # FAIL: TestGetVersionsSinceOrder 
    (fetchpatch {
      url = "https://github.com/steveyegge/beads/commit/0e13cb52399c60f76d53170689eb1195ad2bf190.patch";
      sha256 = "sha256-8l0VYBp5Stmob/GztdlPTsHFRxjM8o22eJ2+ddi+SfU=";
    })
  ];
```

Or disable the test
```nix
  checkFlags =
    let
      skippedTests = [
        # https://github.com/steveyegge/beads/commit/0e13cb52399c60f76d53170689eb1195ad2bf1
        "TestGetVersionsSinceOrder"
      ]
      # Skip security tests on Darwin - they check for /etc/passwd which isn't available in sandbox
      ++ lib.optionals stdenv.hostPlatform.isDarwin [
        "TestCleanupMergeArtifacts_CommandInjectionPrevention"
      ];
    in
    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
```

I'd be in favor of `fetchpatch` because it'll be easier to remove when a new release comes out
