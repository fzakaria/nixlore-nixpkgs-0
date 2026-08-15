From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actions-languageserver: init at 0.3.61
Date: Sat, 15 Aug 2026 12:05:27 +0000
Message-ID: <477307.c5302141088@nixpkgs.nixlore.dev>
In-Reply-To: <477307@nixpkgs.nixlore.dev>
References: <477307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477307#issuecomment-5302141088
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For who knows what reason, I cannot build this myself and only get this error:
```nix
error: Cannot build '/nix/store/3l7bq7r2igazpp4h10963zr90a9by9fv-actions-languageserver-0.3.34.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/z86wgibj359awcsqdmjhzdgya9bxcvb1-actions-languageserver-0.3.34
       Last 12 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/23c8ckmkwn0j9xwrmdbm280mwrjlc1v4-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /build/source/package-lock.json and /nix/store/rd855smhwfdlrpbl3r4j4mqc9pah49va-actions-languageserver-0.3.34-npm-deps/package-lock.json
       >
       > thread 'main' (23) panicked at src/main.rs:159:58:
       > called `Option::unwrap()` on a `None` value
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       For full logs, run:
         nix log /nix/store/3l7bq7r2igazpp4h10963zr90a9by9fv-actions-languageserver-0.3.34.drv
```

This is in some way caused by structuredAttrs but it works when rebased to master, and the nixpkgs-review-gha actions can build it so I guess it works. 

FWIW the nodejs pin can be removed if you update the package to its newest version `v0.3.61`, which is probably worth doing anyways so you avoid 1 update PR right away
