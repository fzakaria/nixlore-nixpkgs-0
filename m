From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markpad: init at 2.7.6
Date: Wed, 07 Oct 2026 00:10:58 +0000
Message-ID: <566384.c6027893982@nixpkgs.nixlore.dev>
In-Reply-To: <566384@nixpkgs.nixlore.dev>
References: <566384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566384#issuecomment-6027893982
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> markpad> ---- fs_safety::tests::canonical_identity_folds_unicode_normalization_when_the_volume_does stdout ----
> markpad> thread 'fs_safety::tests::canonical_identity_folds_unicode_normalization_when_the_volume_does' (24555) panicked at src/fs_safety.rs:603:13:
> markpad> assertion `left == right` failed: one file must have one identity whichever way it is spelled
> markpad>   left: Some("/build/markpad-canon-nfd-1791241127352959564/cafe\u{301}.md")
> markpad>  right: Some("/build/markpad-canon-nfd-1791241127352959564/café.md")
> markpad> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> markpad> failures:
> markpad>     fs_safety::tests::canonical_identity_folds_unicode_normalization_when_the_volume_does
> markpad> test result: FAILED. 163 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.52s
> markpad> error: test failed, to rerun pass `--lib`
> markpad>
> markpad> error: build failed: Cannot build '/nix/store/b4k6ra7gygnayk8rsdh1mcji57wb15n8-markpad-2.7.6.drv'.
> markpad> Reason: builder failed with exit code 101.
> markpad> Output paths:
> markpad>   /nix/store/34rzs97w0lbfqvx89jspxvg4mp5krsq3-markpad-2.7.6
> markpad> For full logs, run:
> markpad>   nix log /nix/store/b4k6ra7gygnayk8rsdh1mcji57wb15n8-markpad-2.7.6.drv
> ```
> 
> Could be that this is happening because I am on zfs. If so, I would recommend to ignore the test.

⚪ Koda) 

Wow this is a rabbit hole. 

I've been blasted into the world of case folding and normalization in unicode. 

I'm assuming this has to do with the `casesensitivity`, `normalization` and `utf8only` options on ZFS. 

The code tries to figure out if the opened file is a existing file, not to reload the file when there's unsaved changes etc. 

The tests is implemented ala sftwrdotdev/markpad#416. I would've assumed that the tests for the functions would be written in a way that's file system agnostic, but it appears it's not. The tests checks for case sensitivity and symlinks, but is highly sensitive to the file system its running on.

This seems to be an upstream issue. I'm not sure how to handle this on the nix side. 

If you'd like @SuperSandro2000, it'd be helpful to get the zfs options and we can then can report them upstream.
