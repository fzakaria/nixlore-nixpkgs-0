From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.23.5 -> 0.23.7
Date: Thu, 21 May 2026 19:37:28 +0000
Message-ID: <521232.c4512140849@nixpkgs.nixlore.dev>
In-Reply-To: <521232@nixpkgs.nixlore.dev>
References: <521232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521232#issuecomment-4512140849
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521232`
Commit: [`dd18d2930ee8056806f3f464e9ac1d9b90c2a211`](https://github.com/NixOS/nixpkgs/commit/dd18d2930ee8056806f3f464e9ac1d9b90c2a211) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd18d2930ee8056806f3f464e9ac1d9b90c2a211..pull/521232/head))
Merge: [`7dc8045afdb73bb63e71c0fb0f565ad2db430a66`](https://github.com/NixOS/nixpkgs/commit/7dc8045afdb73bb63e71c0fb0f565ad2db430a66)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26248134418

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521232-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9jsq98iz231bzgjklk8l19lbbj8v9mqr-python3.13-xonsh-0.23.7 \
  /nix/store/47kjgv299y0k0lhghy6anmapgc774sfb-python3.13-xonsh-0.23.7-dist \
  /nix/store/7dssbga07kkfcysnj0rny5wl1c98z4iy-python3.14-xonsh-0.23.7 \
  /nix/store/9370mg8wj1kgp8wanzmcvz4kiv2617db-python3.14-xonsh-0.23.7-dist \
  /nix/store/0dnhgpmqy39brwjb92sfmwdsnb1ggw79-xonsh-0.23.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521232-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6pwhvflp9ci2k1h2lf9y9chg5m70wrvz-python3.13-xonsh-0.23.7 \
  /nix/store/k02kzanpn57721xp0rfdz2lbf4cx4fgp-python3.13-xonsh-0.23.7-dist \
  /nix/store/56bdf927js4alwwiwzw5spd5m3828fww-python3.14-xonsh-0.23.7 \
  /nix/store/1g54im851hhqza77fvdd09ml2c4nnakp-python3.14-xonsh-0.23.7-dist \
  /nix/store/1kl3gxpdnyl587i9imv4rfqr7rs1axmh-xonsh-0.23.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---

python313Packages.xonsh
<pre>xession = &lt;xonsh.built_ins.XonshSession object at 0x10e3b2900&gt;

    @skip_if_on_windows
    def test_complete_inner_command_after_env_assign(completion_context_parse, xession):
        &quot;&quot;&quot;``sudo VAR=1 gre&lt;Tab&gt;`` — env-var assignments are not commands.&quot;&quot;&quot;
        ctx = completion_context_parse(&quot;sudo VAR=1 gre&quot;, 14).command
&gt;       assert &quot;grep&quot; in completions_from_result(xonsh_complete(ctx))
E       AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x111498e80&gt;
E        +  where &lt;generator object complete_command at 0x111498e80&gt; = completions_from_result(&lt;generator object complete_command at 0x111498e80&gt;)
E        +    where &lt;generator object complete_command at 0x111498e80&gt; = xonsh_complete(CommandContext(args=(CommandArg(value=&#x27;sudo&#x27;, opening_quote=&#x27;&#x27;, closing_quote=&#x27;&#x27;, is_io_redir=False), CommandArg(value..._index=2, prefix=&#x27;gre&#x27;, suffix=&#x27;&#x27;, opening_quote=&#x27;&#x27;, closing_quote=&#x27;&#x27;, is_after_closing_quote=False, subcmd_opening=&#x27;&#x27;))

tests/completers/test_sudo_llm.py:121: AssertionError
=========================== short test summary info ============================
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_plain - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_double_dash - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_double_dash_empty - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_flag_with_value - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_long_flag_with_value - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_env_assign - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
= 6 failed, 6985 passed, 64 skipped, 204 deselected, 3 xfailed in 216.97s (0:03:36) =</pre>

python314Packages.xonsh
<pre>xession = &lt;xonsh.built_ins.XonshSession object at 0x10d170980&gt;

    @skip_if_on_windows
    def test_complete_inner_command_after_env_assign(completion_context_parse, xession):
        &quot;&quot;&quot;``sudo VAR=1 gre&lt;Tab&gt;`` — env-var assignments are not commands.&quot;&quot;&quot;
        ctx = completion_context_parse(&quot;sudo VAR=1 gre&quot;, 14).command
&gt;       assert &quot;grep&quot; in completions_from_result(xonsh_complete(ctx))
E       AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11232c540&gt;
E        +  where &lt;generator object complete_command at 0x11232c540&gt; = completions_from_result(&lt;generator object complete_command at 0x11232c540&gt;)
E        +    where &lt;generator object complete_command at 0x11232c540&gt; = xonsh_complete(CommandContext(args=(CommandArg(value=&#x27;sudo&#x27;, opening_quote=&#x27;&#x27;, closing_quote=&#x27;&#x27;, is_io_redir=False), CommandArg(value..._index=2, prefix=&#x27;gre&#x27;, suffix=&#x27;&#x27;, opening_quote=&#x27;&#x27;, closing_quote=&#x27;&#x27;, is_after_closing_quote=False, subcmd_opening=&#x27;&#x27;))

tests/completers/test_sudo_llm.py:121: AssertionError
=========================== short test summary info ============================
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_plain - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x10...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_double_dash - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x10...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_double_dash_empty - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_flag_with_value - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_long_flag_with_value - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_env_assign - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
= 6 failed, 6985 passed, 64 skipped, 204 deselected, 3 xfailed in 225.61s (0:03:45) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---

python313Packages.xonsh
<pre>xession = &lt;xonsh.built_ins.XonshSession object at 0x10519a900&gt;

    @skip_if_on_windows
    def test_complete_inner_command_after_env_assign(completion_context_parse, xession):
        &quot;&quot;&quot;``sudo VAR=1 gre&lt;Tab&gt;`` — env-var assignments are not commands.&quot;&quot;&quot;
        ctx = completion_context_parse(&quot;sudo VAR=1 gre&quot;, 14).command
&gt;       assert &quot;grep&quot; in completions_from_result(xonsh_complete(ctx))
E       AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x107eace80&gt;
E        +  where &lt;generator object complete_command at 0x107eace80&gt; = completions_from_result(&lt;generator object complete_command at 0x107eace80&gt;)
E        +    where &lt;generator object complete_command at 0x107eace80&gt; = xonsh_complete(CommandContext(args=(CommandArg(value=&#x27;sudo&#x27;, opening_quote=&#x27;&#x27;, closing_quote=&#x27;&#x27;, is_io_redir=False), CommandArg(value..._index=2, prefix=&#x27;gre&#x27;, suffix=&#x27;&#x27;, opening_quote=&#x27;&#x27;, closing_quote=&#x27;&#x27;, is_after_closing_quote=False, subcmd_opening=&#x27;&#x27;))

tests/completers/test_sudo_llm.py:121: AssertionError
=========================== short test summary info ============================
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_plain - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x10...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_double_dash - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x10...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_double_dash_empty - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x10...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_flag_with_value - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x10...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_long_flag_with_value - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x10...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_env_assign - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x10...
= 6 failed, 6985 passed, 64 skipped, 204 deselected, 3 xfailed in 104.11s (0:01:44) =</pre>

python314Packages.xonsh
<pre>xession = &lt;xonsh.built_ins.XonshSession object at 0x1042f8980&gt;

    @skip_if_on_windows
    def test_complete_inner_command_after_env_assign(completion_context_parse, xession):
        &quot;&quot;&quot;``sudo VAR=1 gre&lt;Tab&gt;`` — env-var assignments are not commands.&quot;&quot;&quot;
        ctx = completion_context_parse(&quot;sudo VAR=1 gre&quot;, 14).command
&gt;       assert &quot;grep&quot; in completions_from_result(xonsh_complete(ctx))
E       AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x110f3b4c0&gt;
E        +  where &lt;generator object complete_command at 0x110f3b4c0&gt; = completions_from_result(&lt;generator object complete_command at 0x110f3b4c0&gt;)
E        +    where &lt;generator object complete_command at 0x110f3b4c0&gt; = xonsh_complete(CommandContext(args=(CommandArg(value=&#x27;sudo&#x27;, opening_quote=&#x27;&#x27;, closing_quote=&#x27;&#x27;, is_io_redir=False), CommandArg(value..._index=2, prefix=&#x27;gre&#x27;, suffix=&#x27;&#x27;, opening_quote=&#x27;&#x27;, closing_quote=&#x27;&#x27;, is_after_closing_quote=False, subcmd_opening=&#x27;&#x27;))

tests/completers/test_sudo_llm.py:121: AssertionError
=========================== short test summary info ============================
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_plain - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_double_dash - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_double_dash_empty - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_flag_with_value - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_long_flag_with_value - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/completers/test_sudo_llm.py::test_complete_inner_command_after_env_assign - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
= 6 failed, 6985 passed, 64 skipped, 204 deselected, 3 xfailed in 111.13s (0:01:51) =</pre>
