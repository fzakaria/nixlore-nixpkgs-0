From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tor: 0.4.9.12 -> 0.4.9.13
Date: Thu, 24 Sep 2026 08:17:30 +0000
Message-ID: <566401.c5810474457@nixpkgs.nixlore.dev>
In-Reply-To: <566401@nixpkgs.nixlore.dev>
References: <566401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566401#issuecomment-5810474457
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error is due to a failing test. Don't know about that:

log excerpt
```text
  tor>   FAIL src/test/test_util.c:6171: assert(0 OP_EQ socketpair_result): 0 vs -1
  tor>   [socketpair_ersatz FAILED]
  tor> util/max_mem: OK
  tor> util/hostname_validation: OK
  tor> util/dest_validation_edgecase: OK
  tor> util/ipv4_validation: OK
  tor> util/ipv6_validation: OK
  tor> util/writepid: OK
  tor> util/get_avail_disk_space: OK
  tor> util/touch_file: OK
  tor> util/pwdb: [forking] OK
  tor> util/calloc_check: OK
  tor> util/monotonic_time: OK
  tor> util/monotonic_time_ratchet: [forking] OK
  tor> util/monotonic_time_zero: OK
  tor> util/monotonic_time_add_msec: OK
  tor> util/timegm_real: OK
  tor> util/htonll: OK
  tor> util/get_unquoted_path: OK
  tor> util/map_anon: OK
  tor> util/map_anon_nofork: OK
  tor> util/format/unaligned_accessors: OK
  tor> util/format/base64_encode: OK
  tor> util/format/base64_decode_oddsize: OK
  tor> util/format/base64_decode: OK
  tor> util/format/base16_decode: OK
  tor> util/format/base32_encode: OK
  tor> util/format/base32_decode: OK
  tor> util/format/encoded_size: OK
  tor> util/handle/basic: OK
  tor> util/logging/sigsafe_err_fds: [forking] OK
  tor> util/logging/sigsafe_err: [forking] OK
  tor> util/logging/ratelim: OK
  tor> util/process/set_waitpid_callback: OK
  tor> util/process/clear_waitpid_callback: OK
  tor> util/thread/basic: [forking] OK
  tor> util/thread/conditionvar: [forking] OK
  tor> util/thread/conditionvar_timeout: [forking] OK
  tor> 1/171 TESTS FAILED. (1414 skipped)
  tor> FAIL src/test/unittest_part8.sh (exit status: 1)
  tor> 
  tor> ============================================================================
  tor> Testsuite summary for tor 0.4.9.13
  tor> ============================================================================
  tor> # TOTAL: 25
  tor> # PASS:  19
  tor> # SKIP:  5
  tor> # XFAIL: 0
  tor> # FAIL:  1
  tor> # XPASS: 0
  tor> # ERROR: 0
  tor> ============================================================================
  tor> See ./test-suite.log
  tor> ============================================================================
  tor> make[2]: *** [Makefile:23694: test-suite.log] Error 1
  tor> make[2]: Leaving directory '/nix/build/nix-5386-2382093400/tor-0.4.9.13'
  tor> make[1]: *** [Makefile:23802: check-TESTS] Error 2
  tor> make[1]: Leaving directory '/nix/build/nix-5386-2382093400/tor-0.4.9.13'
  tor> make: *** [Makefile:24232: check-am] Error 2
```
