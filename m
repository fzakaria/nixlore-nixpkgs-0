From: "savtrip" <savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.155.3 -> 0.158.0
Date: Sat, 21 Mar 2026 13:24:36 +0000
Message-ID: <501531.rc2969585359@nixpkgs.nixlore.dev>
In-Reply-To: <501531.patch.55b9584b705c@nixpkgs.nixlore.dev>
References: <501531@nixpkgs.nixlore.dev> <501531.patch.55b9584b705c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501531#discussion_r2969585359
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
> @@ -11,22 +11,23 @@
> [...]
> +  vendorHash = "sha256-StGdZ1FP6906jFbqoYQgrbEOx1YPCsqE+01ITQgtaEU=";
>  
>    checkFlags =
>      let
>        skippedTestPrefixes = [
>          # Workaround for "failed to load modules"
>          "TestCommands/mod"
> +        "TestCommands/hugo__static_issue14507"

What is the reason to skip this test? Was this investigated further?

I am investigating further myself now to confirm.

From what I'm seeing the test cases are failing due to its inability to access git for this specific test case: https://nixpkgs-update-logs.nix-community.org/hugo/2026-03-15.log

```
--- FAIL: TestCommands (0.00s)
    --- FAIL: TestCommands/hugo__static_issue14507 (0.12s)
        testscript.go:584: > hugo
            [stdout]
            Total in 28 ms
            [stderr]
            go: no module dependencies to download
            go: github.com/gohugoio/hugoTestModule2@upgrade: git init --bare in $WORK/hugocache/modules/filecache/modules/pkg/mod/cache/vcs/d2f91cdfc76314648077ca39b736383f6f0c08314f7cec8ae977d44a738e2220: exec: "git": executable file not found in $PATH
            failed to load modules: failed to get ["github.com/gohugoio/hugoTestModule2@upgrade"]: failed to execute 'go [get github.com/gohugoio/hugoTestModule2@upgrade]': failed to execute binary "go" with args [get github.com/gohugoio/hugoTestModule2@upgrade]: go: github.com/gohugoio/hugoTestModule2@upgrade: git init --bare in $WORK/hugocache/modules/filecache/modules/pkg/mod/cache/vcs/d2f91cdfc76314648077ca39b736383f6f0c08314f7cec8ae977d44a738e2220: exec: "git": executable file not found in $PATH
             *errors.errorString
            [exit status 1]
            FAIL: testscripts/commands/hugo__static_issue14507.txt:1: unexpected command failure
```

Relevant PR: https://github.com/gohugoio/hugo/pull/14508
