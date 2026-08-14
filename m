From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pebble: 5.2.0 -> 5.2.1
Date: Fri, 14 Aug 2026 20:32:58 +0000
Message-ID: <546303.c5297902197@nixpkgs.nixlore.dev>
In-Reply-To: <546303@nixpkgs.nixlore.dev>
References: <546303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546303#issuecomment-5297902197
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says it indeed broke `cvise`:
```
running 'nix' 'build' '--no-link' 'cvise' '-f.'
error: Cannot build '/nix/store/id8mc5xjrlhzyqyrzql9lygdq96zx844-cvise-2.12.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/jgdpv0s0pmvdhw6mc5ik9xixf7kq87mk-cvise-2.12.0
       Last 25 log lines:
       >     self.workers_channel.close()
       > /nix/store/6sq32abgi8i7l3y9ivwkw4vvr0ifqcw2-python3.14-pebble-5.2.1/lib/python3.14/site-packages/pebble/pool/channel.py:136: in close
       >     self.mutex.unlink()
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > self = <pebble.pool.channel.ChannelMutex object at 0x7ffff55816d0>
       >
       >     def unlink(self):
       >         """Ensure named semaphores are cleaned up on Posix OSes using spawn."""
       >         del self.reader_mutex
       > >       del self.writer_mutex
       >             ^^^^^^^^^^^^^^^^^
       > E       AttributeError: 'ChannelMutex' object has no attribute 'writer_mutex'
       >
       > /nix/store/6sq32abgi8i7l3y9ivwkw4vvr0ifqcw2-python3.14-pebble-5.2.1/lib/python3.14/site-packages/pebble/pool/channel.py:198: AttributeError
       > ------------------------------ Captured log call -------------------------------
       > WARNING  root:testing.py:293 SlowUnalteredThenStoppingPass has encountered a non fatal bug: pass failed to modify the variant
       > =========================== short test summary info ============================
       > FAILED cvise/tests/test_test_manager.py::test_succeed_via_naive_pass - AttributeError: 'ChannelMutex' object has no attribute 'writer_mutex'
       > FAILED cvise/tests/test_test_manager.py::test_succeed_via_n_one_off_passes - AttributeError: 'ChannelMutex' object has no attribute 'writer_mutex'
       > FAILED cvise/tests/test_test_manager.py::test_succeed_after_n_invalid_results - AttributeError: 'ChannelMutex' object has no attribute 'writer_mutex'
       > FAILED cvise/tests/test_test_manager.py::test_give_up_on_stuck_pass - AttributeError: 'ChannelMutex' object has no attribute 'writer_mutex'
       > FAILED cvise/tests/test_test_manager.py::test_halt_on_unaltered - AttributeError: 'ChannelMutex' object has no attribute 'writer_mutex'
       > FAILED cvise/tests/test_test_manager.py::test_halt_on_unaltered_after_stop - AttributeError: 'ChannelMutex' object has no attribute 'writer_mutex'
       > ============ 6 failed, 257 passed, 2 skipped, 1 deselected in 8.78s ============
       For full logs, run:
         nix log /nix/store/id8mc5xjrlhzyqyrzql9lygdq96zx844-cvise-2.12.0.drv
```
