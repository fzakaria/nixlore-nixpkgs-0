From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: fix tests broken due to virtualenv update
Date: Thu, 30 Jul 2026 01:31:19 +0000
Message-ID: <546940.c5125293236@nixpkgs.nixlore.dev>
In-Reply-To: <546940@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940#issuecomment-5125293236
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546940`
Commit: `1887e062010d51c9a471419bee147d881bb020fb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- poetryPlugins.poetry-plugin-migrate

  :white_check_mark: 5 packages built:

- poetry
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up

---

poetryPlugins.poetry-plugin-migrate
<pre>    ):
        application_tester.execute(&quot;migrate -n --no-backup&quot;)
        assert application_tester.status_code == 0
&gt;       assert pyproject_file.read_text() == expected_file.read_text()
E       assert &#x27;# This file ... &lt; &quot;4.0&quot;\&#x27;]\n&#x27; == &#x27;# This file ... &lt; &quot;4.0&quot;\&#x27;]\n&#x27;
E
E         Skipping 1020 identical leading characters in diff, use -v to show
E         -  &quot;win32&quot;,  python = &quot;&gt;=3.8&quot;, source = &quot;private&quot; }, { platform = &quot;darwin&quot;  }, { platform = &quot;linux&quot;,  python = &quot;&gt;=3.6,&lt;3.8&quot; }]
E         +  &quot;win32&quot;, , python = &quot;&gt;=3.8&quot;, source = &quot;private&quot; }, { platform = &quot;darwin&quot;  }, { platform = &quot;linux&quot;, , python = &quot;&gt;=3.6,&lt;3.8&quot; }]
E         ?           +                                                                                         +
E         - chocolate = [{ platform = &quot;win32&quot;,   source = &quot;private&quot; }, { p...
E
E         ...Full output truncated (40 lines hidden), use &#x27;-vv&#x27; to show

tests/e2e/test_e2e.py:28: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  poetry.core.packages.path_dependency:path_dependency.py:83 Path /build/local_package for local-package does not exist
=========================== short test summary info ============================
FAILED tests/e2e/test_e2e.py::test_non_interactive[non-interactive-poetry18] - assert &#x27;# This file ... &lt; &quot;4.0&quot;\&#x27;]\n&#x27; == &#x27;# This file ... &lt; &quot;4.0&quot;\&#x27;]\n&#x27;
========================= 1 failed, 3 passed in 0.80s ==========================</pre>
