From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simple-websocket: cleanup, skip failing test on python>=3.14
Date: Mon, 05 Jan 2026 10:00:42 +0000
Message-ID: <477078.c3709743669@nixpkgs.nixlore.dev>
In-Reply-To: <477078@nixpkgs.nixlore.dev>
References: <477078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477078#issuecomment-3709743669
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477078`
Commit: `22a7ffc3b8e880503f6ab05c086be9353c99ddfa`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- python314Packages.locust
- python314Packages.locust-cloud
- python314Packages.locust-cloud.dist
- python314Packages.locust.dist
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.nicegui-highcharts.dist
- python314Packages.nicegui.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.yalexs
- python314Packages.yalexs.dist

  :white_check_mark: 24 packages built:

- python314Packages.aioambient
- python314Packages.aioambient.dist
- python314Packages.aioaudiobookshelf
- python314Packages.aioaudiobookshelf.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.flask-sock
- python314Packages.flask-sock.dist
- python314Packages.flask-socketio
- python314Packages.flask-socketio.dist
- python314Packages.python-engineio
- python314Packages.python-engineio.dist
- python314Packages.python-socketio
- python314Packages.python-socketio.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.simple-websocket
- python314Packages.simple-websocket.dist
- python314Packages.tago
- python314Packages.tago.dist
- python314Packages.tagoio-sdk
- python314Packages.tagoio-sdk.dist
- python314Packages.uptime-kuma-api
- python314Packages.uptime-kuma-api.dist

---

Error logs: `x86_64-linux`

python314Packages.locust-cloud
<pre>            textwrap.dedent(
                &quot;&quot;&quot;
                    def bar():
                        return &quot;baz&quot;
                &quot;&quot;&quot;
            )
        )
        try:
            with temporary_file(&quot;import test_package&quot;) as f:
&gt;               assert get_imported_files(Path(f)) == {test_package.relative_to(Path.cwd())}
E               AssertionError: assert set() == {PosixPath(&#x27;test_package&#x27;)}
E
E                 Extra items in the right set:
E                 PosixPath(&#x27;test_package&#x27;)
E                 Use -v to get more diff

tests/import_finder_test.py:135: AssertionError
=========================== short test summary info ============================
FAILED tests/import_finder_test.py::test_package_imports - AssertionError: assert set() == {PosixPath(&#x27;test_package&#x27;)}
================== 1 failed, 11 passed, 2 deselected in 0.09s ==================</pre>
