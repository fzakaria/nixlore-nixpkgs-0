From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uhashring: init at 2.4
Date: Sat, 18 Oct 2025 22:16:08 +0000
Message-ID: <453091.c3418875683@nixpkgs.nixlore.dev>
In-Reply-To: <453091@nixpkgs.nixlore.dev>
References: <453091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453091#issuecomment-3418875683
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453091`
Commit: `28ce7cfc81957692273f48feb0fc17813ebb5e27`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.uhashring
- python312Packages.uhashring.dist
- python313Packages.uhashring
- python313Packages.uhashring.dist

---

Error logs: `x86_64-linux`

python312Packages.uhashring
<pre>
        def _get_server(self, key):
            if isinstance(key, tuple):
                return self._old_get_server(key)

            for i in range(self._SERVER_RETRIES):
                for node in self.uhashring.range(key):
                    if node[&quot;instance&quot;].connect():
                        return node[&quot;instance&quot;], key

            return None, None

&gt;       memcache = __import__(&quot;memcache&quot;)
                   ^^^^^^^^^^^^^^^^^^^^^^
E       ModuleNotFoundError: No module named &#x27;memcache&#x27;

uhashring/monkey.py:36: ModuleNotFoundError
=========================== short test summary info ============================
FAILED tests/test_monkey.py::test_patch_memcache - ModuleNotFoundError: No module named &#x27;memcache&#x27;
=================== 1 failed, 19 passed, 1 skipped in 0.25s ====================</pre>

python313Packages.uhashring
<pre>
        def _get_server(self, key):
            if isinstance(key, tuple):
                return self._old_get_server(key)

            for i in range(self._SERVER_RETRIES):
                for node in self.uhashring.range(key):
                    if node[&quot;instance&quot;].connect():
                        return node[&quot;instance&quot;], key

            return None, None

&gt;       memcache = __import__(&quot;memcache&quot;)
                   ^^^^^^^^^^^^^^^^^^^^^^
E       ModuleNotFoundError: No module named &#x27;memcache&#x27;

uhashring/monkey.py:36: ModuleNotFoundError
=========================== short test summary info ============================
FAILED tests/test_monkey.py::test_patch_memcache - ModuleNotFoundError: No module named &#x27;memcache&#x27;
=================== 1 failed, 19 passed, 1 skipped in 0.23s ====================</pre>
