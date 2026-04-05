From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_=EF=BB=BFhome-assistant.tests.components.conver?= =?utf-8?q?sation:_re-enable_test=5Ferror=5Fno=5Fdevice=5Fon=5Ffloor?=
Date: Sun, 05 Apr 2026 18:29:42 +0000
Message-ID: <507016.c4189319114@nixpkgs.nixlore.dev>
In-Reply-To: <507016@nixpkgs.nixlore.dev>
References: <507016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507016#issuecomment-4189319114
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507016`
Commit: [`96256d4b9d569b22cae21c3eb329568d5eda3d40`](https://github.com/NixOS/nixpkgs/commit/96256d4b9d569b22cae21c3eb329568d5eda3d40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96256d4b9d569b22cae21c3eb329568d5eda3d40..pull/507016/head))
Merge: [`285b33557e62126cb83566d932fe61fe0109fc44`](https://github.com/NixOS/nixpkgs/commit/285b33557e62126cb83566d932fe61fe0109fc44)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/24007635836

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tests.home-assistant-component-tests.conversation

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.conversation

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.conversation
<pre>2026-04-05 18:28:12.195 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded http from homeassistant.components.http
2026-04-05 18:28:12.196 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2026-04-05 18:28:12.196 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2026-04-05 18:28:12.206 INFO     MainThread homeassistant.setup:setup.py:393 Setting up intent
2026-04-05 18:28:12.207 INFO     MainThread homeassistant.setup:setup.py:393 Setting up conversation
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
69 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/conversation/test_default_agent.py::test_error_no_device_on_floor - AssertionError: assert &#x27;Sorry, I am ... ground floor&#x27; == &#x27;Sorry, I am ... g...
================== 1 failed, 213 passed, 2 warnings in 51.67s ==================</pre>
