From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vector: 0.58.0 -> 0.59.0
Date: Wed, 07 Oct 2026 17:11:42 +0000
Message-ID: <571111.c6042903226@nixpkgs.nixlore.dev>
In-Reply-To: <571111@nixpkgs.nixlore.dev>
References: <571111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571111#issuecomment-6042903226
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571111 --additional-package vector.tests`
Commit: `fa8124ca7e010cf79b7737ec1e4a7c9a58d0eea9`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- vector
- vector.tests.file-sink
- vector.tests.api
- vector.tests.journald-clickhouse
- vector.tests.nginx-clickhouse
- vector.tests.caddy-clickhouse
- vector.tests.dnstap

---

vector
<pre>test transforms::log_to_metric::tests::parse_failure ... ok

failures:

---- sources::exec::tests::test_graceful_shutdown stdout ----

thread &#x27;sources::exec::tests::test_graceful_shutdown&#x27; (66832) panicked at src/sources/exec/tests.rs:422:21:
missing exit status

---- topology::test::reload::topology_disk_buffer_config_change_chained_does_not_stall stdout ----
2026-10-07T17:11:23.793787Z ERROR vector::topology::builder: Configuration error. error=Sink &quot;out&quot;: error occurred when building buffer: failed to build individual stage 1: failed to load/create ledger: failed to lock buffer.lock; is another Vector process running and using this buffer? internal_log_rate_limit=false

failures:
    sources::exec::tests::test_graceful_shutdown
    topology::test::reload::topology_disk_buffer_config_change_chained_does_not_stall

test result: FAILED. 2760 passed; 2 failed; 3 ignored; 0 measured; 26 filtered out; finished in 25.86s

error: test failed, to rerun pass `--lib`</pre>
