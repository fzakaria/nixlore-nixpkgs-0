From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.telethon: drop patches
Date: Thu, 05 Mar 2026 17:13:42 +0000
Message-ID: <495032.r3898260727@nixpkgs.nixlore.dev>
In-Reply-To: <495032@nixpkgs.nixlore.dev>
References: <495032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495032#pullrequestreview-3898260727
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes the build on python 3.13, but it's still broken on 3.14. But I think that can be handled on a separate PR, no idea how difficult it would be to unbreak that.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495032`
Commit: `d167920c3ef8c54548b76283536d641427eecb7a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.telethon
- python314Packages.telethon.dist

  :white_check_mark: 6 packages built:

- python313Packages.telethon
- python313Packages.telethon.dist
- tg-archive
- tg-archive.dist
- tgeraser
- tgeraser.dist

---

Error logs: `x86_64-linux`

python314Packages.telethon
<pre>    def get_event_loop(self):
        &quot;&quot;&quot;Get the event loop for the current context.

        Returns an instance of EventLoop or raises an exception.
        &quot;&quot;&quot;
        if self._local._loop is None:
&gt;           raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
                               % threading.current_thread().name)
E           RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.

/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/asyncio/events.py:715: RuntimeError
=============================== warnings summary ===============================
tests/telethon/test_helpers.py::TestSyncifyAsyncContext::test_sync_acontext
  /build/source/telethon/helpers.py:432: DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    return asyncio.get_event_loop_policy().get_event_loop()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/telethon/test_helpers.py::TestSyncifyAsyncContext::test_sync_acontext - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=================== 1 failed, 35 passed, 1 warning in 1.70s ====================</pre>

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
