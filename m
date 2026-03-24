From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bson: fix build with python 3.14; several improvements
Date: Tue, 24 Mar 2026 14:11:36 +0000
Message-ID: <502657.c4118630532@nixpkgs.nixlore.dev>
In-Reply-To: <502657@nixpkgs.nixlore.dev>
References: <502657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502657#issuecomment-4118630532
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Cannot reproduce the `oterm` failure on `x86_64-linux`
- Cannot reproduce the `python313Packages.django-q2` failure on `x86_64-darwin`
- `python314Packages.django-q2` is not a regression

## `nixpkgs-review` result for [#502657](https://github.com/NixOS/nixpkgs/pull/502657)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502657`
Commit: [`374c4ec59ab050eca357fb134b1deac40aa3c563`](https://github.com/NixOS/nixpkgs/commit/374c4ec59ab050eca357fb134b1deac40aa3c563) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/374c4ec59ab050eca357fb134b1deac40aa3c563..pull/502657/head))
Merge: [`e22b9e14ca17d46f9aec81e8d12fae849dd7f517`](https://github.com/NixOS/nixpkgs/commit/e22b9e14ca17d46f9aec81e8d12fae849dd7f517)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23486968755

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- oterm
- oterm.dist
- python314Packages.django-q2
- python314Packages.django-q2.dist

  :white_check_mark: 26 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- ha-mcp
- ha-mcp.dist
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- mcp-nixos
- mcp-nixos.dist
- python313Packages.bson
- python313Packages.bson.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.pymarshal
- python313Packages.pymarshal.dist
- python314Packages.bson
- python314Packages.bson.dist
- python314Packages.pymarshal
- python314Packages.pymarshal.dist

---

Error logs: `x86_64-linux`

oterm
<pre>    from oterm.config import envConfig
  File &quot;{{storeDir}}/lib/python3.13/site-packages/oterm/config.py&quot;, line 57, in &lt;module&gt;
    appConfig = AppConfig()
  File &quot;{{storeDir}}/lib/python3.13/site-packages/oterm/config.py&quot;, line 41, in __init__
    Path.mkdir(self._path.parent, parents=True, exist_ok=True)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  [Previous line repeated 1 more time]
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: &#x27;&quot;&#x27;</pre>

python314Packages.django-q2
<pre>django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-03-27 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_recycle - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x7ffff3736a50&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_max_rss - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x7ffff358a5d0&gt;.reincarnations
= 2 failed, 45 passed, 2 skipped, 1 deselected, 5 warnings in 80.26s (0:01:20) =</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- oterm
- oterm.dist
- python314Packages.django-q2
- python314Packages.django-q2.dist

  :white_check_mark: 26 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- ha-mcp
- ha-mcp.dist
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- mcp-nixos
- mcp-nixos.dist
- python313Packages.bson
- python313Packages.bson.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.pymarshal
- python313Packages.pymarshal.dist
- python314Packages.bson
- python314Packages.bson.dist
- python314Packages.pymarshal
- python314Packages.pymarshal.dist

---

Error logs: `aarch64-linux`

oterm
<pre>    from oterm.config import envConfig
  File &quot;{{storeDir}}/lib/python3.13/site-packages/oterm/config.py&quot;, line 57, in &lt;module&gt;
    appConfig = AppConfig()
  File &quot;{{storeDir}}/lib/python3.13/site-packages/oterm/config.py&quot;, line 41, in __init__
    Path.mkdir(self._path.parent, parents=True, exist_ok=True)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  [Previous line repeated 1 more time]
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: &#x27;&quot;&#x27;</pre>

python314Packages.django-q2
<pre>django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/qf1jjsmrrl8123ngyfh7prjd9vglfw55-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-03-27 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/qf1jjsmrrl8123ngyfh7prjd9vglfw55-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/qf1jjsmrrl8123ngyfh7prjd9vglfw55-python3.14-django-5.2.12/lib/python3.14/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_recycle - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0xfffff2f13450&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_max_rss - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0xfffff2f623f0&gt;.reincarnations
= 2 failed, 45 passed, 2 skipped, 1 deselected, 5 warnings in 75.50s (0:01:15) =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.django-q2
- python313Packages.django-q2.dist
- python314Packages.django-q2
- python314Packages.django-q2.dist

  :white_check_mark: 10 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- python313Packages.bson
- python313Packages.bson.dist
- python313Packages.pymarshal
- python313Packages.pymarshal.dist
- python314Packages.bson
- python314Packages.bson.dist
- python314Packages.pymarshal
- python314Packages.pymarshal.dist

---

Error logs: `x86_64-darwin`

python313Packages.django-q2
<pre>    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/9cy7lg9ngqfsxkv4ibhy4lwndppc3cbb-python3.13-django-5.2.12/lib/python3.13/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/9cy7lg9ngqfsxkv4ibhy4lwndppc3cbb-python3.13-django-5.2.12/lib/python3.13/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_timeout[1-async_task_kwargs0] - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x10fc83d90&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_timeout[10-async_task_kwargs1] - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x110044e10&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_timeout[None-async_task_kwargs2] - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x11022a9e0&gt;.reincarnations
===== 3 failed, 37 passed, 10 deselected, 5 warnings in 106.76s (0:01:46) ======</pre>

python314Packages.django-q2
<pre>    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/ghjsxar07rg6p0aq4hdp7pcmbyks9mc9-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/ghjsxar07rg6p0aq4hdp7pcmbyks9mc9-python3.14-django-5.2.12/lib/python3.14/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_timeout[1-async_task_kwargs0] - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x10ea9b250&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_timeout[10-async_task_kwargs1] - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x10ebe5bd0&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_timeout[None-async_task_kwargs2] - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x10eb27820&gt;.reincarnations
====== 3 failed, 37 passed, 10 deselected, 5 warnings in 88.52s (0:01:28) ======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.django-q2
- python313Packages.django-q2.dist

  :white_check_mark: 24 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- ha-mcp
- ha-mcp.dist
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.bson
- python313Packages.bson.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.pymarshal
- python313Packages.pymarshal.dist
- python314Packages.bson
- python314Packages.bson.dist
- python314Packages.django-q2
- python314Packages.django-q2.dist
- python314Packages.pymarshal
- python314Packages.pymarshal.dist

---

Error logs: `aarch64-darwin`

python313Packages.django-q2
<pre>    warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/d61ilk33r16zl2s4kgl4fmn0gbyna2nj-python3.13-django-5.2.12/lib/python3.13/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-03-27 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/d61ilk33r16zl2s4kgl4fmn0gbyna2nj-python3.13-django-5.2.12/lib/python3.13/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/d61ilk33r16zl2s4kgl4fmn0gbyna2nj-python3.13-django-5.2.12/lib/python3.13/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_timeout[1-async_task_kwargs0] - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x103e9a710&gt;.reincarnations
====== 1 failed, 39 passed, 10 deselected, 5 warnings in 74.22s (0:01:14) ======</pre>
