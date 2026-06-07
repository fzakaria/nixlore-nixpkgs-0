From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certvalidator: migrate to pyproject
Date: Sun, 07 Jun 2026 03:40:31 +0000
Message-ID: <529003.c4641325036@nixpkgs.nixlore.dev>
In-Reply-To: <529003@nixpkgs.nixlore.dev>
References: <529003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529003#issuecomment-4641325036
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529003`
Commit: [`8caa0b549bcdecd0a8de1e1ed364100043fd0d30`](https://github.com/NixOS/nixpkgs/commit/8caa0b549bcdecd0a8de1e1ed364100043fd0d30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8caa0b549bcdecd0a8de1e1ed364100043fd0d30..pull/529003/head))
Merge: [`28d8ad53c1ae35fe57f6ebe14bab26969a607000`](https://github.com/NixOS/nixpkgs/commit/28d8ad53c1ae35fe57f6ebe14bab26969a607000)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27080812002

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- opshin
- opshin.dist
- python313Packages.cose
- python313Packages.cose.dist
- python314Packages.cose
- python314Packages.cose.dist

  :white_check_mark: 16 packages built:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python313Packages.certvalidator
- python313Packages.certvalidator.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python313Packages.signify
- python313Packages.signify.dist
- python314Packages.certvalidator
- python314Packages.certvalidator.dist
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist
- python314Packages.kopf
- python314Packages.kopf.dist
- python314Packages.signify
- python314Packages.signify.dist

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- opshin
- opshin.dist
- python313Packages.cose
- python313Packages.cose.dist
- python314Packages.cose
- python314Packages.cose.dist

  :white_check_mark: 16 packages built:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python313Packages.certvalidator
- python313Packages.certvalidator.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python313Packages.signify
- python313Packages.signify.dist
- python314Packages.certvalidator
- python314Packages.certvalidator.dist
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist
- python314Packages.kopf
- python314Packages.kopf.dist
- python314Packages.signify
- python314Packages.signify.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- opshin
- opshin.dist
- python313Packages.cose
- python313Packages.cose.dist
- python314Packages.cose
- python314Packages.cose.dist

  :x: 8 packages failed to build:

- python313Packages.kopf
- python313Packages.kopf.dist
- python313Packages.signify
- python313Packages.signify.dist
- python314Packages.kopf
- python314Packages.kopf.dist
- python314Packages.signify
- python314Packages.signify.dist

  :white_check_mark: 8 packages built:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python313Packages.certvalidator
- python313Packages.certvalidator.dist
- python314Packages.certvalidator
- python314Packages.certvalidator.dist
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist

---

Error logs: `x86_64-darwin`

python313Packages.kopf
<pre>        thread_was_called = threading.Event()

        def thread_fn():
            thread_was_called.set()
            event(OBJ1, type=&#x27;type1&#x27;, reason=&#x27;reason1&#x27;, message=&#x27;message1&#x27;)

        with chronometer, looptime.Chronometer(loop.time) as loopometer:
            threader(0.5, lambda: loop.call_soon_threadsafe(lambda: None))
            threader(0.2, thread_fn)
            await event_queue.get()

&gt;       assert 0.2 &lt;= chronometer.seconds &lt; 0.3
E       assert 0.3601854999999432 &lt; 0.3
E        +  where 0.3601854999999432 = &lt;Chronometer: 0.3601854999999432s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:137: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_threadsafe_indeed_works - assert 0.30326229199999943 &lt; 0.3
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.3601854999999432 &lt; 0.3
==== 2 failed, 6992 passed, 220 skipped, 1 deselected in 186.12s (0:03:06) =====</pre>

python313Packages.signify
<pre>FAILED tests/authenticode/file_types/test_pe.py::test_pciide - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_19e8_valid_within_period - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_sw_reporter - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_whois_valid_countersignature_rfc3161 - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_jameslth_valid_when_revocation_not_checked - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_jameslth_revoked - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[all] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[best] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[any] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[first] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[best-dfbdc3905728da39d9f74d857ac1d228a0ac0218-expected1] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[any-dfbdc3905728da39d9f74d857ac1d228a0ac0218-expected2] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[any-a74a343be2234235f57f21b794fdbd379f246a388f7b17bf21cd1d26ece699ef-expected6] - signify.exceptions.AuthenticodeInvalidDigestError: The expected hash does n...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[first-a74a343be2234235f57f21b794fdbd379f246a388f7b17bf21cd1d26ece699ef-expected7] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_lifetime_signing[timestamp0-expected0] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_pe_sample_with_catalog - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_17ad_valid_without_strict - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe_old.py::test_software_update - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/test_authroot.py::test_open_authroot - AssertionError: assert (&lt;Authenticod...has failed.&#x27;)) == (&lt;Authenticod....O...
============ 41 failed, 58 passed, 2 skipped, 12 warnings in 25.14s ============</pre>

python314Packages.kopf
<pre>        loop = asyncio.get_running_loop()
        thread_was_called = threading.Event()

        def thread_fn():
            thread_was_called.set()
            asyncio.run_coroutine_threadsafe(event_queue.put(object()), loop=loop)

        with chronometer, looptime.Chronometer(loop.time) as loopometer:
            threader(0.5, lambda: loop.call_soon_threadsafe(lambda: None))
            threader(0.2, thread_fn)
            await event_queue.get()

&gt;       assert 0.2 &lt;= chronometer.seconds &lt; 0.3
E       assert 0.31791554100027497 &lt; 0.3
E        +  where 0.31791554100027497 = &lt;Chronometer: 0.31791554100027497s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:117: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_threadsafe_indeed_works - assert 0.31791554100027497 &lt; 0.3
==== 1 failed, 6993 passed, 220 skipped, 1 deselected in 433.66s (0:07:13) =====</pre>

python314Packages.signify
<pre>FAILED tests/authenticode/file_types/test_pe.py::test_pciide - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_19e8_valid_within_period - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_sw_reporter - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_whois_valid_countersignature_rfc3161 - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_jameslth_valid_when_revocation_not_checked - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_jameslth_revoked - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[all] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[best] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[any] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[first] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[best-dfbdc3905728da39d9f74d857ac1d228a0ac0218-expected1] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[any-dfbdc3905728da39d9f74d857ac1d228a0ac0218-expected2] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[any-a74a343be2234235f57f21b794fdbd379f246a388f7b17bf21cd1d26ece699ef-expected6] - signify.exceptions.AuthenticodeInvalidDigestError: The expected hash does n...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[first-a74a343be2234235f57f21b794fdbd379f246a388f7b17bf21cd1d26ece699ef-expected7] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_lifetime_signing[timestamp0-expected0] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_pe_sample_with_catalog - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_17ad_valid_without_strict - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe_old.py::test_software_update - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/test_authroot.py::test_open_authroot - AssertionError: assert (&lt;Authenticod...has failed.&#x27;)) == (&lt;Authenticod....O...
============ 41 failed, 58 passed, 2 skipped, 12 warnings in 32.08s ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- opshin
- opshin.dist
- python313Packages.cose
- python313Packages.cose.dist
- python314Packages.cose
- python314Packages.cose.dist

  :x: 6 packages failed to build:

- python313Packages.signify
- python313Packages.signify.dist
- python314Packages.kopf
- python314Packages.kopf.dist
- python314Packages.signify
- python314Packages.signify.dist

  :white_check_mark: 10 packages built:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python313Packages.certvalidator
- python313Packages.certvalidator.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.certvalidator
- python314Packages.certvalidator.dist
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist

---

Error logs: `aarch64-darwin`

python313Packages.signify
<pre>FAILED tests/authenticode/file_types/test_pe.py::test_pciide - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_19e8_valid_within_period - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_sw_reporter - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_whois_valid_countersignature_rfc3161 - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_jameslth_valid_when_revocation_not_checked - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_jameslth_revoked - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[all] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[best] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[any] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[first] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[best-dfbdc3905728da39d9f74d857ac1d228a0ac0218-expected1] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[any-dfbdc3905728da39d9f74d857ac1d228a0ac0218-expected2] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[any-a74a343be2234235f57f21b794fdbd379f246a388f7b17bf21cd1d26ece699ef-expected6] - signify.exceptions.AuthenticodeInvalidDigestError: The expected hash does n...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[first-a74a343be2234235f57f21b794fdbd379f246a388f7b17bf21cd1d26ece699ef-expected7] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_lifetime_signing[timestamp0-expected0] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_pe_sample_with_catalog - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_17ad_valid_without_strict - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe_old.py::test_software_update - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/test_authroot.py::test_open_authroot - AssertionError: assert (&lt;Authenticod...has failed.&#x27;)) == (&lt;Authenticod....O...
============ 41 failed, 58 passed, 2 skipped, 12 warnings in 7.51s =============</pre>

python314Packages.kopf
<pre>        loop = asyncio.get_running_loop()
        thread_was_called = threading.Event()

        def thread_fn():
            thread_was_called.set()
            event(OBJ1, type=&#x27;type1&#x27;, reason=&#x27;reason1&#x27;, message=&#x27;message1&#x27;)

        with chronometer, looptime.Chronometer(loop.time) as loopometer:
            threader(0.5, lambda: loop.call_soon_threadsafe(lambda: None))
            threader(0.2, thread_fn)
            await event_queue.get()

&gt;       assert 0.2 &lt;= chronometer.seconds &lt; 0.3
E       assert 0.33238845900007163 &lt; 0.3
E        +  where 0.33238845900007163 = &lt;Chronometer: 0.33238845900007163s (finished)&gt;.seconds

tests/posting/test_threadsafety.py:137: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.33238845900007163 &lt; 0.3
==== 1 failed, 6993 passed, 220 skipped, 1 deselected in 189.78s (0:03:09) =====</pre>

python314Packages.signify
<pre>FAILED tests/authenticode/file_types/test_pe.py::test_pciide - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_19e8_valid_within_period - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_sw_reporter - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_whois_valid_countersignature_rfc3161 - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_jameslth_valid_when_revocation_not_checked - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_jameslth_revoked - OSError: The add-in load operation has failed.
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[all] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[best] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[any] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_all_valid[first] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[best-dfbdc3905728da39d9f74d857ac1d228a0ac0218-expected1] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[any-dfbdc3905728da39d9f74d857ac1d228a0ac0218-expected2] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[any-a74a343be2234235f57f21b794fdbd379f246a388f7b17bf21cd1d26ece699ef-expected6] - signify.exceptions.AuthenticodeInvalidDigestError: The expected hash does n...
FAILED tests/authenticode/file_types/test_pe.py::test_multiple_signatures_one_invalid[first-a74a343be2234235f57f21b794fdbd379f246a388f7b17bf21cd1d26ece699ef-expected7] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_lifetime_signing[timestamp0-expected0] - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_pe_sample_with_catalog - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe.py::test_17ad_valid_without_strict - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/authenticode/file_types/test_pe_old.py::test_software_update - signify.exceptions.AuthenticodeCounterSignerError: An error occurred while ...
FAILED tests/test_authroot.py::test_open_authroot - AssertionError: assert (&lt;Authenticod...has failed.&#x27;)) == (&lt;Authenticod....O...
============ 41 failed, 58 passed, 2 skipped, 12 warnings in 5.40s =============</pre>
