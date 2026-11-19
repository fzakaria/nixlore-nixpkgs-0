From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.executorch: 1.5.1 -> 1.6.0
Date: Thu, 19 Nov 2026 20:49:33 +0000
Message-ID: <590387.c7021843356@nixpkgs.nixlore.dev>
In-Reply-To: <590387@nixpkgs.nixlore.dev>
References: <590387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590387#issuecomment-7021843356
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590387`
Commit: `bdcb343ac99aa7e9cf35e583c99a004cf0cbebae`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.executorch
- python313Packages.executorch

---

python314Packages.executorch
<pre>	Given atol: 0.001, rtol: 0.001.
	Output tensor shape: torch.Size([2, 2, 5, 5]), dtype: torch.float32
	Difference: max: 1.564911961555481, abs: 1.564911961555481, mean abs error: 0.2562207163870335.
	-- Model vs. Reference --
	 Numel: 100, 100
	Median: 0.1289108544588089, -0.2008880078792572
	  Mean: -0.11469195844605565, -0.16459552526474
	   Max: 1.1349728107452393, 0.19649113714694977
	   Min: -1.6497693061828613, -0.7798439860343933
FAILED backends/xnnpack/test/ops/test_conv2d.py::TestConv2d::test_qs8_conv_transpose_2d_quantize_per_channel_multi_axis - AssertionError: Output 0 does not match reference output.
	Given atol: 0.2479, rtol: 0.001.
	Output tensor shape: torch.Size([3, 5, 7, 7]), dtype: torch.float32
	Difference: max: 10.98705005645752, abs: 10.98705005645752, mean abs error: 1.6019947410136663.
	-- Model vs. Reference --
	 Numel: 735, 735
	Median: 0.0, 0.0
	  Mean: -0.030064693701510527, -0.031408368456525865
	   Max: 12.591900825500488, 7.4070000648498535
	   Min: -13.702950477600098, -8.641500473022461
= 2 failed, 3327 passed, 149 skipped, 33 deselected, 1 xfailed in 1695.65s (0:28:15) =</pre>

python313Packages.executorch
<pre>	Output tensor shape: torch.Size([2, 2, 5, 5]), dtype: torch.float32
	Difference: max: 1.564911961555481, abs: 1.564911961555481, mean abs error: 0.2562207163870335.
	-- Model vs. Reference --
	 Numel: 100, 100
	Median: 0.1289108544588089, -0.2008880078792572
	  Mean: -0.11469195844605565, -0.16459552526474
	   Max: 1.1349728107452393, 0.19649113714694977
	   Min: -1.6497693061828613, -0.7798439860343933
FAILED backends/xnnpack/test/ops/test_conv2d.py::TestConv2d::test_qs8_conv_transpose_2d_quantize_per_channel_multi_axis - AssertionError: Output 0 does not match reference output.
	Given atol: 0.2479, rtol: 0.001.
	Output tensor shape: torch.Size([3, 5, 7, 7]), dtype: torch.float32
	Difference: max: 10.98705005645752, abs: 10.98705005645752, mean abs error: 1.6019947410136663.
	-- Model vs. Reference --
	 Numel: 735, 735
	Median: 0.0, 0.0
	  Mean: -0.030064693701510527, -0.031408368456525865
	   Max: 12.591900825500488, 7.4070000648498535
	   Min: -13.702950477600098, -8.641500473022461
FAILED backends/xnnpack/test/passes/test_activation_fusion.py::TestActivationFusion::test_activation_fusion_conv_transpose_relu - RuntimeError: torch.histc: range of [-nan, -nan] is not finite
= 3 failed, 3328 passed, 149 skipped, 31 deselected, 1 xfailed in 1771.85s (0:29:31) =</pre>
