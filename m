From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markpad: init at 2.7.6
Date: Mon, 05 Oct 2026 23:06:43 +0000
Message-ID: <566384.c6005053233@nixpkgs.nixlore.dev>
In-Reply-To: <566384@nixpkgs.nixlore.dev>
References: <566384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566384#issuecomment-6005053233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
markpad> ---- fs_safety::tests::canonical_identity_folds_unicode_normalization_when_the_volume_does stdout ----
markpad> thread 'fs_safety::tests::canonical_identity_folds_unicode_normalization_when_the_volume_does' (24555) panicked at src/fs_safety.rs:603:13:
markpad> assertion `left == right` failed: one file must have one identity whichever way it is spelled
markpad>   left: Some("/build/markpad-canon-nfd-1791241127352959564/cafe\u{301}.md")
markpad>  right: Some("/build/markpad-canon-nfd-1791241127352959564/café.md")
markpad> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
markpad> failures:
markpad>     fs_safety::tests::canonical_identity_folds_unicode_normalization_when_the_volume_does
markpad> test result: FAILED. 163 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.52s
markpad> error: test failed, to rerun pass `--lib`
markpad>
markpad> error: build failed: Cannot build '/nix/store/b4k6ra7gygnayk8rsdh1mcji57wb15n8-markpad-2.7.6.drv'.
markpad> Reason: builder failed with exit code 101.
markpad> Output paths:
markpad>   /nix/store/34rzs97w0lbfqvx89jspxvg4mp5krsq3-markpad-2.7.6
markpad> For full logs, run:
markpad>   nix log /nix/store/b4k6ra7gygnayk8rsdh1mcji57wb15n8-markpad-2.7.6.drv
```

Could be that this is happening because I am on zfs. If so, I would recommend to ignore the test.
