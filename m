From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: fix build
Date: Mon, 16 Feb 2026 11:30:15 +0000
Message-ID: <490981.c3907962402@nixpkgs.nixlore.dev>
In-Reply-To: <490981@nixpkgs.nixlore.dev>
References: <490981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490981#issuecomment-3907962402
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`crystalline` also fails on 8908beaf744c2e4ac7eda1f2c182b931575faa09.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490981`
Commit: `b1a64efa0311db4342864da2c60f4536288d22d8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- crystalline

  :white_check_mark: 37 packages built:

- ahk_x11
- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal (crystal_1_19)
- crystal.bin (crystal_1_19.bin)
- crystal.lib (crystal_1_19.lib)
- crystal2nix
- crystal_1_14
- crystal_1_14.bin
- crystal_1_14.lib
- crystal_1_15
- crystal_1_15.bin
- crystal_1_15.lib
- crystal_1_16
- crystal_1_16.bin
- crystal_1_16.lib
- crystal_1_17
- crystal_1_17.bin
- crystal_1_17.lib
- crystal_1_18
- crystal_1_18.bin
- crystal_1_18.lib
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-linux`

crystalline
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Error: Could not find location of llvm-config. Please specify path in environment variable LLVM_CONFIG.
Supported LLVM versions: 22 21.1 20.1 19.1 18.1 17 16 15 14 13 12 11.1 11 10 9 8
Showing last frame. Use --error-trace for full trace.

In /nix/store/z9yd2mk75a00b7vh74j81fmzvm6q8bqw-crystal-1.19.1-lib/crystal/llvm/lib_llvm.cr:20:44

 20 | {% llvm_config = env(&quot;LLVM_CONFIG&quot;) || `sh #{__DIR__}/ext/find-llvm-config.sh`.stringify %}
                                             ^
Error: error executing command: sh /nix/store/z9yd2mk75a00b7vh74j81fmzvm6q8bqw-crystal-1.19.1-lib/crystal/llvm/ext/find-llvm-config.sh, got exit status 1
[1/14] Parse
[1/14] Parse
[2/14] Semantic (top level)              </pre>
