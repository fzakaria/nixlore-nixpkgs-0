From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcraft: init at 0.7.0
Date: Fri, 09 Oct 2026 15:28:30 +0000
Message-ID: <572121.rc4231767912@nixpkgs.nixlore.dev>
In-Reply-To: <572121.patch.b33ffc74d406@nixpkgs.nixlore.dev>
References: <572121@nixpkgs.nixlore.dev> <572121.patch.b33ffc74d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572121#discussion_r4231767912
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridcraft/package.nix b/pkgs/by-name/gr/gridcraft/package.nix

Nice PR, but it seems you need to disable some of the tests run by cargo

```
  gridcraft> test result: FAILED. 10 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.05s
  gridcraft> 
  gridcraft> error: test failed, to rerun pass `-p gridcraft-mcp --lib`
  error: Cannot build '/nix/store/5z105rngq7vvvgjx167wwpk2lrpl3k80-gridcraft-0.3.0.drv'.
         Reason: builder failed with exit code 101.
         Output paths:
           /nix/store/5g7zrl8wdxv1clmadfs7fgndbg2vy40h-gridcraft-0.3.0
         Last 25 log lines:
         > test tests::every_tool_survives_hostile_arguments ... ok
         > test tests::malformed_input_never_panics ... ok
         > test tests::basic_tools ... ok
         > test tests::remote_backend_over_tcp ... FAILED
         > test tests::serve_loop_over_buffers ... ok
         > test tests::sort_and_filter ... ok
         > test tests::resources ... ok
         > test tests::tools_list_has_schemas ... ok
         > test tests::save_and_open_roundtrip ... ok
         >
         > failures:
         >
         > ---- tests::remote_backend_over_tcp stdout ----
         >
         > thread 'tests::remote_backend_over_tcp' (148623) panicked at crates/mcp/src/tests.rs:346:63:
         > called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
         > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
         >
         >
         > failures:
         >     tests::remote_backend_over_tcp
         >
         > test result: FAILED. 10 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.05s
         >
         > error: test failed, to rerun pass `-p gridcraft-mcp --lib`
         For full logs, run:
           nix log /nix/store/5z105rngq7vvvgjx167wwpk2lrpl3k80-gridcraft-0.3.0.drv
  1 package failed to build:
  gridcraft
 ```
