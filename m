From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.base36: migrate to pyproject
Date: Sat, 06 Jun 2026 08:09:40 +0000
Message-ID: <528695.c4637915916@nixpkgs.nixlore.dev>
In-Reply-To: <528695@nixpkgs.nixlore.dev>
References: <528695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528695#issuecomment-4637915916
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528695`
Commit: [`5c3201bd2940482a29e7c90edbb3cdaf1b05dbb5`](https://github.com/NixOS/nixpkgs/commit/5c3201bd2940482a29e7c90edbb3cdaf1b05dbb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c3201bd2940482a29e7c90edbb3cdaf1b05dbb5..pull/528695/head))
Merge: [`a00dfda0d20198d3bbf6025fc3029f50797c7975`](https://github.com/NixOS/nixpkgs/commit/a00dfda0d20198d3bbf6025fc3029f50797c7975)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27056931076

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.base36
- python313Packages.base36.dist
- python313Packages.hap-python
- python313Packages.hap-python.dist
- python314Packages.base36
- python314Packages.base36.dist
- python314Packages.hap-python
- python314Packages.hap-python.dist
- tests.home-assistant-components.homekit
- vwsfriend
- vwsfriend.dist

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.base36
- python313Packages.base36.dist
- python313Packages.hap-python
- python313Packages.hap-python.dist
- python314Packages.base36
- python314Packages.base36.dist
- python314Packages.hap-python
- python314Packages.hap-python.dist
- tests.home-assistant-components.homekit
- vwsfriend
- vwsfriend.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.hap-python
- python313Packages.hap-python.dist
- python314Packages.hap-python
- python314Packages.hap-python.dist
- vwsfriend
- vwsfriend.dist

  :white_check_mark: 4 packages built:

- python313Packages.base36
- python313Packages.base36.dist
- python314Packages.base36
- python314Packages.base36.dist

---

Error logs: `x86_64-darwin`

python313Packages.hap-python
<pre>                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 0): [errno 1] operation not permitted

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/asyncio/base_events.py:1641: PermissionError
=============================== warnings summary ===============================
tests/test_accessory_driver.py::test_start_from_sync
  /nix/build/nix-4924-2344375085/source/pyhap/accessory_driver.py:327: DeprecationWarning: &#x27;SafeChildWatcher&#x27; is deprecated as of Python 3.12 and will be removed in Python 3.14.
    watcher = asyncio.SafeChildWatcher()  # pylint: disable=deprecated-class

tests/test_accessory_driver.py::test_start_from_sync
  /nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/asyncio/events.py:848: DeprecationWarning: &#x27;set_child_watcher&#x27; is deprecated as of Python 3.12 and will be removed in Python 3.14.
    return get_event_loop_policy().set_child_watcher(watcher)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_hap_server.py::test_we_can_connect - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0....
FAILED tests/test_hap_server.py::test_idle_connection_cleanup - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0....
================== 2 failed, 187 passed, 2 warnings in 3.76s ===================</pre>

python314Packages.hap-python
<pre>                        sock.bind(sa)
                    except OSError as err:
                        msg = (&#x27;error while attempting &#x27;
                               &#x27;to bind on address %r: %s&#x27;
                               % (sa, str(err).lower()))
                        if err.errno == errno.EADDRNOTAVAIL:
                            # Assume the family is not enabled (bpo-30945)
                            sockets.pop()
                            sock.close()
                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 0): [errno 1] operation not permitted

/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/asyncio/base_events.py:1638: PermissionError
=========================== short test summary info ============================
FAILED tests/test_hap_server.py::test_we_can_connect - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0....
FAILED tests/test_hap_server.py::test_idle_connection_cleanup - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0....
================= 2 failed, 186 passed, 1 deselected in 3.66s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.hap-python
- python313Packages.hap-python.dist
- python314Packages.hap-python
- python314Packages.hap-python.dist
- vwsfriend
- vwsfriend.dist

  :white_check_mark: 4 packages built:

- python313Packages.base36
- python313Packages.base36.dist
- python314Packages.base36
- python314Packages.base36.dist

---

Error logs: `aarch64-darwin`

python313Packages.hap-python
<pre>                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 0): [errno 1] operation not permitted

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/asyncio/base_events.py:1641: PermissionError
=============================== warnings summary ===============================
tests/test_accessory_driver.py::test_start_from_sync
  /nix/build/nix-5480-2841649764/source/pyhap/accessory_driver.py:327: DeprecationWarning: &#x27;SafeChildWatcher&#x27; is deprecated as of Python 3.12 and will be removed in Python 3.14.
    watcher = asyncio.SafeChildWatcher()  # pylint: disable=deprecated-class

tests/test_accessory_driver.py::test_start_from_sync
  /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/asyncio/events.py:848: DeprecationWarning: &#x27;set_child_watcher&#x27; is deprecated as of Python 3.12 and will be removed in Python 3.14.
    return get_event_loop_policy().set_child_watcher(watcher)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_hap_server.py::test_we_can_connect - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0....
FAILED tests/test_hap_server.py::test_idle_connection_cleanup - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0....
================== 2 failed, 187 passed, 2 warnings in 3.86s ===================</pre>

python314Packages.hap-python
<pre>                        sock.bind(sa)
                    except OSError as err:
                        msg = (&#x27;error while attempting &#x27;
                               &#x27;to bind on address %r: %s&#x27;
                               % (sa, str(err).lower()))
                        if err.errno == errno.EADDRNOTAVAIL:
                            # Assume the family is not enabled (bpo-30945)
                            sockets.pop()
                            sock.close()
                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 0): [errno 1] operation not permitted

/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/asyncio/base_events.py:1638: PermissionError
=========================== short test summary info ============================
FAILED tests/test_hap_server.py::test_we_can_connect - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0....
FAILED tests/test_hap_server.py::test_idle_connection_cleanup - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;0.0....
================= 2 failed, 186 passed, 1 deselected in 3.62s ==================</pre>
