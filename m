From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] redis: 8.2.3 -> 8.6.3, adopt
Date: Thu, 07 May 2026 05:48:27 +0000
Message-ID: <517538.c4394427837@nixpkgs.nixlore.dev>
In-Reply-To: <517538@nixpkgs.nixlore.dev>
References: <517538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517538#issuecomment-4394427837
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are again flaky in `nixpkgs-review-gha`. It builds fine on native `x86_64-linux`.
Unstable already builds fine on Hydra https://hydra.nixos.org/build/328374887.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517538`
Commit: [`8f1c50c3f8c6ed9fdf51125b7f8d7d6de077b087`](https://github.com/NixOS/nixpkgs/commit/8f1c50c3f8c6ed9fdf51125b7f8d7d6de077b087) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f1c50c3f8c6ed9fdf51125b7f8d7d6de077b087..pull/517538/head))
Merge: [`b377454a7053d957cd48355fb8f8f176b1d7d428`](https://github.com/NixOS/nixpkgs/commit/b377454a7053d957cd48355fb8f8f176b1d7d428)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25477292930

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- discourse
- discourseAllPlugins
- redis

---

Error logs: `x86_64-linux`

redis
<pre>    invoked from within
&quot;start_server {overrides {cluster-enabled yes cluster-ping-interval 100 cluster-node-timeout 3000 cluster-slot-stats-enabled yes} tags {&quot;defrag externa...&quot;
    (&quot;uplevel&quot; body line 1)
    invoked from within
&quot;uplevel 1 $code&quot;
    (procedure &quot;start_multiple_servers&quot; line 5)
    invoked from within
&quot;start_multiple_servers $node_count $options $code&quot;
    (procedure &quot;start_cluster&quot; line 18)
    invoked from within
&quot;start_cluster 1 0 {tags {&quot;defrag external:skip tsan:skip debug_defrag:skip cluster needs:debug&quot;} overrides {appendonly yes auto-aof-rewrite-percentage...&quot;
    (&quot;eval&quot; body line 1117)
    invoked from within
&quot;eval $code&quot;
    (procedure &quot;execute_test_code&quot; line 3)
    invoked from within
&quot;execute_test_code $name $filename $code&quot;
    (procedure &quot;test_client_main&quot; line 13)
    invoked from within
&quot;test_client_main $::test_server_port &quot;</pre>

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- redis

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- redis
