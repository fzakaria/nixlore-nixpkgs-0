From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: init at 2.12
Date: Wed, 24 Dec 2025 08:28:03 +0000
Message-ID: <473703.c3689078311@nixpkgs.nixlore.dev>
In-Reply-To: <473703@nixpkgs.nixlore.dev>
References: <473703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473703#issuecomment-3689078311
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When built with `cudaSupport`, some `onnxscript` tests crash with:
```
onnxscript/rewriter/rules/common/_basic_rules_test.py .......s....Fatal Python error: Aborted

Current thread 0x00007ffff7603740 (most recent call first):
  File "/nix/store/7smdv1zy2z48jxghc0daj61rd30c8dd0-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 561 in _create_inference_session
  File "/nix/store/7smdv1zy2z48jxghc0daj61rd30c8dd0-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 472 in __init__
  File "/build/source/onnxscript/rewriter/testing.py", line 124 in _ort_session_initializer
  File "/build/source/onnxscript/rewriter/testing.py", line 86 in assert_numerically_equal
  File "/build/source/onnxscript/rewriter/rules/common/_basic_rules_test.py", line 482 in test_reshape_reshape_rule
```
