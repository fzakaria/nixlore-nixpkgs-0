From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: Enable simde when avaliable, simplify option handling
Date: Thu, 19 Nov 2026 01:14:18 +0000
Message-ID: <589746.r5967824572@nixpkgs.nixlore.dev>
In-Reply-To: <589746@nixpkgs.nixlore.dev>
References: <589746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589746#pullrequestreview-5967824572
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like how clean the `cmakeFlags` list looks compared to the nested mess from before. :)

With or without your commit, the solanum tests fail on my `x86_64-linux` box. So I assume the failure is unrelated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589746`
Commit: `c099487661932b58aeaab1e58c3225a9bf71f194`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- solanum

  ✅ 5 packages built:

- noseyparker
- python313Packages.pyperscan
- vectorscan
- python314Packages.pyperscan
- unblob

### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- python313Packages.hyperscan
- python314Packages.hyperscan
- babeldoc

  ❌ 1 package failed to build:

- solanum

  ✅ 11 packages built:

- noseyparker
- python313Packages.pyperscan
- python314Packages.pyperscan
- rspamd
- secretscanner
- rspamd-trainer
- suricata
- todds
- vectorscan
- unblob
- rimsort

---

solanum
<pre>
Config testing complete.
  notice: loading module autoload/cap_account_tag.so ...
  notice: loading module autoload/cap_server_time.so ...

TAP parsing error: Too few tests run (expected 4922, got 4921)

[15-16/16] 🌒 solanum:serv_connect1                           0s   16 subtests passed
15/16 solanum:send_multiline1                 OK              0.38s   25 subtests passed
16/16 solanum:serv_connect1                   OK              0.37s   16 subtests passed

Summary of Failures:

14/16 solanum:send1                   ERROR           0.32s   4921 subtests passed

Ok:                15
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
