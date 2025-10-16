From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: init at 0.0.156
Date: Thu, 16 Oct 2025 04:02:04 +0000
Message-ID: <446292.rc2434502045@nixpkgs.nixlore.dev>
In-Reply-To: <446292.rc2434387937@nixpkgs.nixlore.dev>
References: <446292@nixpkgs.nixlore.dev> <446292.rc2434387937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2434502045
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix

I have not tested this with the latest version, 0.0.161.

However, in the version for this PR (0.0.156), enabling sandbox mode on GitHub Actions caused the LSP tests to fail if that line was [removed](https://github.com/NixOS/nixpkgs/commit/3938d6af7bca8db3fffd8b65abc9fadc93119b0d).

You can check the results here:

- sandbox enabled: https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/18549197616
- sandbox disabled: https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/18549201196/job/52873306506

```

------------[0m [ 00:02:47]  3871/3871: 0 running, 3869 passed, 2 failed, 68 skipped                                                                               
     Summary [ 167.585s] 3871 tests run: 3869 passed, 2 failed, 68 skipped
        FAIL [   0.038s] rumdl lsp::tests::test_multiple_tcp_connections
        FAIL [   0.033s] rumdl lsp::tests::test_tcp_server_bind
error: test run failed/3871: 0 running, 3869 passed, 2 failed, 68 skipped                                                                               
error: Cannot build '/nix/store/ndl1h3fwgvixxblmb9y4dwv1ab263sf7-rumdl-0.0.156.drv'.
       Reason: builder failed with exit code 100.
       Output paths:
         /nix/store/ay8c2gpm1cqwjjxzhhymck2k6bhmcn1i-rumdl-0.0.156
       Last 25 log lines:
       >     
       >
       >         PASS [   0.025s] rumdl::vscode_tests test_term_program_variations1mfailed, 68 skipped                                                                               
       >   stdout ---
       >
       >     running 1 test
       >     test test_term_program_variations ... ok
       >
       >     test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 11 filtered out; finished in 0.02s
       >     
       >
       >         PASS [  42.270s] rumdl::real_world_repository_tests test_memory_usage_with_large_content[1m68 skipped                                                                               
       >   stdout ---
       >
       >     running 1 test
       >     test test_memory_usage_with_large_content ... ok
       >
       >     test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 1 filtered out; finished in 42.25s
       >     
       >
       > ------------[0m [ 00:02:47]  3871/3871: 0 running, 3869 passed, 2 failed, 68 skipped                                                                               
       >      Summary [ 167.585s] 3871 tests run: 3869 passed, 2 failed, 68 skipped
       >         FAIL [   0.038s] rumdl lsp::tests::test_multiple_tcp_connections
       >         FAIL [   0.033s] rumdl lsp::tests::test_tcp_server_bind
       > error: test run failed/3871: 0 running, 3869 passed, 2 failed, 68 skipped                                                                               
       For full logs, run:
         nix log /nix/store/ndl1h3fwgvixxblmb9y4dwv1ab263sf7-rumdl-0.0.156.drv
```
