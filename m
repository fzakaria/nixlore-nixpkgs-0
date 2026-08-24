From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Mon, 24 Aug 2026 08:16:48 +0000
Message-ID: <501444.c5392487093@nixpkgs.nixlore.dev>
In-Reply-To: <501444@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#issuecomment-5392487093
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed: fixes the `aarch64-darwin` failure from the last `nixpkgs-review` run. no version change.

**Cause.** `python3Packages.reusables` failed only on darwin, in `test/test_web.py::TestWeb::test_server_and_download`. The test starts a real `http.server` on a random localhost port and downloads from it, and the darwin sandbox denies the socket bind:

```
self.socket.bind(self.server_address)
E   PermissionError: [Errno 1] Operation not permitted
.../python3.14/socketserver.py:478: PermissionError
1 failed, 125 passed
```

The linux sandbox permits loopback, which is why the same test passed on `x86_64-linux` and `aarch64-linux`.

**Fix.** Skip that one test on darwin only; the remaining 125 still run there.

```nix
disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
  # binds a local TCP socket, which the darwin sandbox denies
  "test_server_and_download"
];
```

**Verified locally (`x86_64-linux`):**

- `python3Packages.reusables` builds, **126/126 pass** - the test is not disabled on linux, so coverage there is unchanged
- eval for `aarch64-darwin` gives `disabledTests = [ "test_server_and_download" ]`, with `__structuredAttrs = true` and `strictDeps = true` still set
- `nixfmt-tree` clean

**`nixpkgs-review` on the pushed commit (`a5410a3`, `x86_64-linux`): 9/9 built.**

```
9 packages built:
fastflix python313Packages.ffmpeg-normalize python313Packages.iso639-lang
python313Packages.pgsrip python313Packages.reusables
python314Packages.ffmpeg-normalize python314Packages.iso639-lang
python314Packages.pgsrip python314Packages.reusables
```

I have no darwin machine, so the darwin side is reasoned from the build log rather than tested - a fresh `nixpkgs-review` run would confirm it.

---

*This comment was drafted with Claude Code (claude-opus-5).*
