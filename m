From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: 8.2.3 -> 8.6.3, adopt
Date: Sun, 19 Apr 2026 11:11:08 +0000
Message-ID: <508449.c4275772096@nixpkgs.nixlore.dev>
In-Reply-To: <508449@nixpkgs.nixlore.dev>
References: <508449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508449#issuecomment-4275772096
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests on `x86_64-linux` are a bit flaky in `nixpkgs-review-gha`...It builds fine on my machine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508449`
Commit: [`2a9dd84dc1a504c123c260cc8c582dccf488ff01`](https://github.com/NixOS/nixpkgs/commit/2a9dd84dc1a504c123c260cc8c582dccf488ff01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a9dd84dc1a504c123c260cc8c582dccf488ff01..pull/508449/head))
Merge: [`9d6a6b74f9dabb39127b6bbf85fbfc8de1320b77`](https://github.com/NixOS/nixpkgs/commit/9d6a6b74f9dabb39127b6bbf85fbfc8de1320b77)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25387072589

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
