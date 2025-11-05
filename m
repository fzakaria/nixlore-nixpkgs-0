From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Wed, 05 Nov 2025 17:21:41 +0000
Message-ID: <457803.c3492452229@nixpkgs.nixlore.dev>
In-Reply-To: <457803@nixpkgs.nixlore.dev>
References: <457803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803#issuecomment-3492452229
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just attempting building Firefox since this PR made its way to nixos-unstable-small, it seems like the onmxruntime tests are failing

```log
[  FAILED  ] 17 tests, listed below:
[  FAILED  ] QDQTransformerTests.Conv_U8X8U8
[  FAILED  ] QDQTransformerTests.ConvMaxPoolReshape_UInt8
[  FAILED  ] QDQTransformerTests.ConvMaxPoolReshape_Int8
[  FAILED  ] QDQTransformerTests.ConvRelu
[  FAILED  ] QDQTransformerTests.ConvAveragePoolReshape_UInt8
[  FAILED  ] QDQTransformerTests.ConvAveragePoolReshape_Int8
[  FAILED  ] QDQTransformerTests.ConvTranspose_QBackward
[  FAILED  ] QDQTransformerTests.QBackward_MutilpleSteps
[  FAILED  ] QDQTransformerTests.ConvTranspose_DQForward
[  FAILED  ] QDQTransformerTests.DQForward_MutilpleSteps
[  FAILED  ] NhwcTransformerTests.Conv
[  FAILED  ] NhwcTransformerTests.ConvBlockBinary
[  FAILED  ] NhwcTransformerTests.ConvMaxPool
[  FAILED  ] NhwcTransformerTests.ConvGlobalAveragePool
[  FAILED  ] NhwcTransformerTests.ConvAveragePool
[  FAILED  ] NhwcTransformerTests.ConvPad
[  FAILED  ] NhwcTransformerTests.ConvBlockActivation
```
Unsure if it's from this PR though

EDIT for clarification: This is the Firefox package directly, cuda support is not enabled.
