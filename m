From: "juk0de" <juk0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aider-chat-full [python3.12-ibis-framework-12.0.0]
Date: Tue, 14 Apr 2026 07:54:47 +0000
Message-ID: <509849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509849
X-GitHub-Login: juk0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I've update my flake a few minutes ago (from `dfd9566f82a6e1d55c30f861879186440614696e` to `13043924aaa7375ce482ebe2494338e058282925`), rebuilt and got the error below while building `pkgs.aider-chat-full`.

Note that, while I was trying to install / build `aider-chat-full`, the error happened while building `python3.12-ibis-framework-12.0.0` (tests failed). I've checked Hydra for both packages but the search always returns `500 Internal Server Error`. This is my first issue here, so I'm not sure how to handle this. I've decided put both packages in the title and hope that's fine...

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/67i13v0bf07gdhgfjb7xznk2jk8bzgrp-python3.12-ibis-framework-12.0.0.drv'.                                                                                                                                                                                                                  
       Reason: builder failed with exit code 1.                                                                                                                                                                                                                                                                          
       Output paths:                                                                                                                                                                                                                                                                                                     
         /nix/store/6fzm6yhxhkm6zizwfznj059x9z7yqxqa-python3.12-ibis-framework-12.0.0                                                                                                                                                                                                                                    
         /nix/store/9kfvh6a6a67hh1dkf4d1brd7jpjf88ab-python3.12-ibis-framework-12.0.0-dist                                                                                                                                                                                                                               
       Last 25 log lines:                                                                                                                                                                                                                                                                                                
       > ERROR ibis/backends/tests/test_array.py::test_array_concat_with_null[duckdb-right] - SystemError: <built-in function __import__> returned a result with an exception set                                                                                                                                        
       > ERROR ibis/backends/tests/test_array.py::test_range_start_stop_step_zero[duckdb-7-7] - SystemError: <built-in function __import__> returned a result with an exception set                                                                                                                                      
       > ERROR ibis/backends/tests/test_array.py::test_unnest_struct[duckdb] - SystemError: <built-in function __import__> returned a result with an exception set                                                                                                                                                       
       > ERROR ibis/backends/tests/test_array.py::test_array_position[duckdb-some-empty] - SystemError: <built-in function __import__> returned a result with an exception set                                                                                                                                           
       > ERROR ibis/backends/tests/test_array.py::test_range_start_stop_step[duckdb--1--7-0] - SystemError: <built-in function __import__> returned a result with an exception set                                                                                                                                       
       > ERROR ibis/backends/tests/test_array.py::test_array_agg_numeric[duckdb-no-nulls-sums] - SystemError: <built-in function __import__> returned a result with an exception set                                                                                                                                     
       > ERROR ibis/backends/tests/test_array.py::test_range_start_stop_step[duckdb-1-0--7] - SystemError: <built-in function __import__> returned a result with an exception set                                                                                                                                        
       > ERROR ibis/backends/tests/test_array.py::test_range_start_stop_step[duckdb--1--7--7] - SystemError: <built-in function __import__> returned a result with an exception set                                                                                                                                      
       > ERROR ibis/backends/tests/test_array.py::test_table_unnest_array_of_struct_of_array[duckdb] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_zip_null[duckdb-null-zip-non-null] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_length[duckdb] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_flatten[duckdb-mixed_nulls] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_filter[duckdb-lambda-no_nulls] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_filter[duckdb-partial-no_nulls] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_range_start_stop_step_zero[duckdb-0--7] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_map_with_index[duckdb-partial-no_nulls] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_unnest_struct_with_multiple_fields[duckdb] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_index[duckdb-2] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_map_with_index[duckdb-lambda-no_nulls] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_timestamp_range_zero_step[duckdb-utc-pos] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_unnest_default_name[duckdb] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_agg_numeric[duckdb-no-nulls-maxs] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_filter_with_index_lambda[duckdb-partial-no_nulls] - SystemError: <built-in function __import__> returned a result with an exception set
       > ERROR ibis/backends/tests/test_array.py::test_array_remove[duckdb-including-empty-array] - SystemError: <built-in function __import__> returned a result with an exception set
       > = 14 failed, 5900 passed, 207 skipped, 578 xfailed, 1858 errors in 271.11s (0:04:31) =
       For full logs, run:
         nix log /nix/store/67i13v0bf07gdhgfjb7xznk2jk8bzgrp-python3.12-ibis-framework-12.0.0.drv
error: Cannot build '/nix/store/2d44pqidsg1x4lfm0b4hj1vi67j5d4n1-python3.12-narwhals-2.16.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5d90w0pdfcqxnj4ybcxmmvw876mgd0p9-python3.12-narwhals-2.16.0-dist
         /nix/store/p9wm0n0wxbhkjsm2myzkv4wi5kfdnwrd-python3.12-narwhals-2.16.0                                                                             
error: Cannot build '/nix/store/5h1qbxccwlccrpsxfsi1h9rl3s7imcw4-python3.12-altair-6.0.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hhaghqs59iv2r34a34mavzzd9iqfdqja-python3.12-altair-6.0.0-dist
         /nix/store/np6xc0rdp2xw2jmd9r5qyw14sbsdwl1r-python3.12-altair-6.0.0
error: Cannot build '/nix/store/jgj0ix17qb6xgb8l7i7ybf85ny5ysxnz-python3.12-bokeh-3.8.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g0kxpkpr2gi7klbckblxyws5n252pvic-python3.12-bokeh-3.8.2-dist                                                                            
         /nix/store/ijmwzlffw0hp2k6fh0wj2mdif0b06k63-python3.12-bokeh-3.8.2
error: Cannot build '/nix/store/haahyslrznr4xiy0zbz07zbc2k9drpgh-python3.12-streamlit-1.55.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/190y6a37rg1xzyycjc5r46yrj9c2r2s7-python3.12-streamlit-1.55.0-dist
         /nix/store/7zgy4p6ylan0ygv13ffvaxs7pfbznyx4-python3.12-streamlit-1.55.0                                                                            
error: Cannot build '/nix/store/9yqqds0qbl5qp2sfwqwjf651nqmp14cw-python3.12-wandb-0.25.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c72cls3b53cx9x6900s6k4g043n6f0l7-python3.12-wandb-0.25.1
         /nix/store/sr84824wvrqfsax17v4w5gb8pc08kgcl-python3.12-wandb-0.25.1-dist
error: Cannot build '/nix/store/gjghjmg8hbv5yrrybdk67fzb9xn8gc3y-aider-chat-playwright-browser-help-bedrock-0.86.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dnwcqmbd64mdf538r048ynpfycqpzqkk-aider-chat-playwright-browser-help-bedrock-0.86.1
         /nix/store/vwdc47kcqv8lb5wlyaw44qn9y193v9g6-aider-chat-playwright-browser-help-bedrock-0.86.1-dist
```
### Additional context

I'm installing the package using home-manager:
```
{ config, pkgs, ... }:

{
  programs.aider-chat = {
    enable = true;
    package = pkgs.aider-chat-full;
    settings = {
      model = "gpt-5.2";      
      chat-language = "english";      
      model-settings-file = "${config.home.homeDirectory}/.config/aider/aider.model.settings.yml";      
      auto-commits = false;      
      dirty-commits = false;      
      env-file = "/run/agenix/ai_api_keys.env";
    };
  }; 
  home.file = {
    ".config/aider/aider.model.settings.yml".source = ./files/aider/aider.model.settings.yml;
  };
}
```
### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260407.dfd9566`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3+1`
 - nixpkgs: `/nix/store/9ypl7656d54kj4c8s2q7lzzfj9z976ir-source`

### Notify maintainers

@happysalada @yzx9 @cpcloud @sarahec

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509849
