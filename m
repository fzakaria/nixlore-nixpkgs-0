From: "candsastle" <candsastle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsecretspec: rename from secretspec-ffi; update to 0.21.0
Date: Mon, 28 Sep 2026 09:50:15 +0000
Message-ID: <566390.c5867536775@nixpkgs.nixlore.dev>
In-Reply-To: <566390@nixpkgs.nixlore.dev>
References: <566390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566390#issuecomment-5867536775
X-GitHub-Login: candsastle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Secretspec is failing to build on Nix-darwin (I'm using unstable nixpkgs). 2 tests failed.
```
┏━ 7 Errors:
 ⋮
┃        Output paths:
┃          /nix/store/8g4193pgyj49gzxd8l3vwrh94jrzmzb4-secretspec-0.21.0
┃        Last 25 log lines:
┃        > Error:   × Claude Code apiKeyHelper in /nix/var/nix/builds/nix-9370-
┃        >   │ 2986093559/.tmpxS4gZ5/project/.claude/settings.local.json is not managed
┃        >   │ by SecretSpec; refusing to replace it
┃        >
┃        >
┃        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
┃        >
┃        > ---- unconfigure_refuses_to_remove_an_edited_managed_helper stdout ----
┃        >
┃        > thread 'unconfigure_refuses_to_remove_an_edited_managed_helper' (15988459) panicked at tests/claude_integration.rs:402:5:
┃        > stderr:
┃        > Error:   × Claude Code apiKeyHelper in /nix/var/nix/builds/nix-9370-
┃        >   │ 2986093559/.tmpoWwGDg/project/.claude/settings.local.json changed outside
┃        >   │ SecretSpec; refusing to remove it
┃        >
┃        >
┃        >
┃        >
┃        > failures:
┃        >     configure_refuses_to_replace_an_unmanaged_helper
┃        >     unconfigure_refuses_to_remove_an_edited_managed_helper
┃        >
┃        > test result: FAILED. 19 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.51s
┃        >
┃        > error: test failed, to rerun pass `--test claude_integration`
┃        For full logs, run:
┃          nix log /nix/store/lxyw18mlclwsp5mcy29lfyr0xi0njf58-secretspec-0.21.0.drv
```
