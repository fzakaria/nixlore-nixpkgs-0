From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apprise: add support for macOS desktop notifications
Date: Sun, 11 Jan 2026 03:14:38 +0000
Message-ID: <478344.c3733921994@nixpkgs.nixlore.dev>
In-Reply-To: <478344@nixpkgs.nixlore.dev>
References: <478344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478344#issuecomment-3733921994
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478344`
Commit: [`3e991220051d642453df3a64ee5d7aa805187491`](https://github.com/NixOS/nixpkgs/commit/3e991220051d642453df3a64ee5d7aa805187491) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e991220051d642453df3a64ee5d7aa805187491..pull/478344/head))
Merge: [`715ca61bf5c06cd6dcf79bb3320997aa145fd500`](https://github.com/NixOS/nixpkgs/commit/715ca61bf5c06cd6dcf79bb3320997aa145fd500)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20888219643

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- pinchflat
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

  :white_check_mark: 16 packages built:

- apprise (python313Packages.apprise)
- apprise.dist (python313Packages.apprise.dist)
- borgmatic
- borgmatic.dist
- changedetection-io
- changedetection-io.dist
- healthchecks
- mealie
- mealie.dist
- moonraker
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- python314Packages.apprise
- python314Packages.apprise.dist
- unifi-protect-backup
- unifi-protect-backup.dist

---

Error logs: `x86_64-darwin`

pinchflat
<pre>    (public_key 1.20) pubkey_os_cacerts.erl:56: :pubkey_os_cacerts.get/0
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:101: Esbuild.NpmRegistry.do_fetch/1
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:67: Esbuild.NpmRegistry.fetch_file!/2
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:46: Esbuild.NpmRegistry.fetch_package!/2
    (esbuild 0.10.0) lib/esbuild.ex:241: Esbuild.install/0
    (elixir 1.18.4) lib/task/supervised.ex:101: Task.Supervised.invoke_mfa/2
Function: #Function&lt;1.110144940/0 in Esbuild.install&gt;
    Args: []

03:14:00.747 [debug] Downloading esbuild from https://registry.npmjs.org/@esbuild/darwin-x64/0.17.11
** (ErlangError) Erlang error: :enoent
    :erlang.open_port({:spawn_executable, ~c&quot;/nix/build/nix-18042-426273727/source/_build/esbuild-darwin-x64&quot;}, [:use_stdio, :stderr_to_stdout, {:env, [{~c&quot;NODE_PATH&quot;, ~c&quot;/nix/build/nix-18042-426273727/source/deps&quot;}]}, {:cd, &quot;/nix/build/nix-18042-426273727/source/assets&quot;}, :exit_status, :binary, :hide, {:args, [&quot;js/app.js&quot;, &quot;--bundle&quot;, &quot;--target=es2017&quot;, &quot;--outdir=../priv/static/assets&quot;, &quot;--external:/fonts/*&quot;, &quot;--external:/images/*&quot;, &quot;--minify&quot;]}])
    (elixir 1.18.4) lib/system.ex:1131: System.do_cmd/3
    (esbuild 0.10.0) lib/esbuild.ex:184: Esbuild.run/2
    (esbuild 0.10.0) lib/mix/tasks/esbuild.ex:56: Mix.Tasks.Esbuild.install_and_run/1
    (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
    (elixir 1.18.4) lib/enum.ex:987: Enum.&quot;-each/2-lists^foreach/1-0-&quot;/2
    (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
    (mix 1.18.4) lib/mix/cli.ex:107: Mix.CLI.run_task/2
erl_child_setup: failed with error 32 on line 284</pre>

prometheus-borgmatic-exporter
<pre>      )
    File &quot;/nix/store/pf95p3q4sfybf2k8qnmf11jh320s7v8l-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/pf95p3q4sfybf2k8qnmf11jh320s7v8l-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/pf95p3q4sfybf2k8qnmf11jh320s7v8l-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 1.76s ====================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- pinchflat
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

  :white_check_mark: 16 packages built:

- apprise (python313Packages.apprise)
- apprise.dist (python313Packages.apprise.dist)
- borgmatic
- borgmatic.dist
- changedetection-io
- changedetection-io.dist
- healthchecks
- mealie
- mealie.dist
- moonraker
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- python314Packages.apprise
- python314Packages.apprise.dist
- unifi-protect-backup
- unifi-protect-backup.dist

---

Error logs: `aarch64-darwin`

pinchflat
<pre>    (public_key 1.20) pubkey_os_cacerts.erl:301: :pubkey_os_cacerts.conv_error_reason(:no_cacerts_found)
    (public_key 1.20) pubkey_os_cacerts.erl:56: :pubkey_os_cacerts.get/0
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:101: Esbuild.NpmRegistry.do_fetch/1
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:67: Esbuild.NpmRegistry.fetch_file!/2
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:46: Esbuild.NpmRegistry.fetch_package!/2
    (esbuild 0.10.0) lib/esbuild.ex:241: Esbuild.install/0
    (elixir 1.18.4) lib/task/supervised.ex:101: Task.Supervised.invoke_mfa/2
Function: #Function&lt;1.110144940/0 in Esbuild.install&gt;
    Args: []

02:52:14.271 [debug] Downloading esbuild from https://registry.npmjs.org/@esbuild/darwin-arm64/0.17.11
** (ErlangError) Erlang error: :enoent
    :erlang.open_port({:spawn_executable, ~c&quot;/nix/build/nix-11156-3818307235/source/_build/esbuild-darwin-arm64&quot;}, [:use_stdio, :stderr_to_stdout, {:env, [{~c&quot;NODE_PATH&quot;, ~c&quot;/nix/build/nix-11156-3818307235/source/deps&quot;}]}, {:cd, &quot;/nix/build/nix-11156-3818307235/source/assets&quot;}, :exit_status, :binary, :hide, {:args, [&quot;js/app.js&quot;, &quot;--bundle&quot;, &quot;--target=es2017&quot;, &quot;--outdir=../priv/static/assets&quot;, &quot;--external:/fonts/*&quot;, &quot;--external:/images/*&quot;, &quot;--minify&quot;]}])
    (elixir 1.18.4) lib/system.ex:1131: System.do_cmd/3
    (esbuild 0.10.0) lib/esbuild.ex:184: Esbuild.run/2
    (esbuild 0.10.0) lib/mix/tasks/esbuild.ex:56: Mix.Tasks.Esbuild.install_and_run/1
    (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
    (elixir 1.18.4) lib/enum.ex:987: Enum.&quot;-each/2-lists^foreach/1-0-&quot;/2
    (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
    (mix 1.18.4) lib/mix/cli.ex:107: Mix.CLI.run_task/2</pre>

prometheus-borgmatic-exporter
<pre>      )
    File &quot;/nix/store/jzkjif7mlsn4mqd3pxq6mzjzhc0mgkzs-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/jzkjif7mlsn4mqd3pxq6mzjzhc0mgkzs-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/jzkjif7mlsn4mqd3pxq6mzjzhc0mgkzs-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 1.33s ====================</pre>
