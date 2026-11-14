From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.raygeo: 1.68.0 -> 1.73.0
Date: Sat, 14 Nov 2026 02:07:30 +0000
Message-ID: <587278.c6869920935@nixpkgs.nixlore.dev>
In-Reply-To: <587278@nixpkgs.nixlore.dev>
References: <587278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587278#issuecomment-6869920935
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587278`
Commit: `f3ea66ac5f3586da7db04dfbe01b4a82ff6d5a16`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- rayforge

  ✅ 2 packages built:

- python313Packages.raygeo
- python314Packages.raygeo

---

rayforge
<pre>        assert scan_state is not None
        assert scan_state.power == pytest.approx(0.66)
        assert scan_state.feed_rate == pytest.approx(2000)

        # Verify the geometry and power values were flipped correctly
&gt;       assert ops.endpoint(move_idx) == pytest.approx(end_pt_overscan)
E       assert (35.0, 10.0, 0.0) == approx((15.0 ....0 ± 1.0e-12))
E
E         comparison failed. Mismatched elements: 1 / 3:
E         Max absolute difference: 20.0
E         Max relative difference: 0.5714285714285714
E         Index | Obtained | Expected
E         0     | 35.0     | 15.0 ± 1.5e-05

rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py:750: AssertionError
=========================== short test summary info ============================
FAILED tests/machine/driver/marlin/test_marlin_serial_driver.py::TestMarlinSerialDriverRealSerial::test_move_to_updates_simulator - assert 0.0 == 42.5 ± 0.1
FAILED rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py::test_run_optimization_with_unsplit_scanline - assert 10.0 == 0.0 ± 1.0e-12
FAILED rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py::test_run_optimization_with_overscan_and_flip_preserves_state - assert (35.0, 10.0, 0.0) == approx((15.0 ....0 ± 1.0e-12))
========== 3 failed, 6698 passed, 877 deselected in 140.12s (0:02:20) ==========</pre>
