From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvino-genai: fix build with GCC 16
Date: Mon, 05 Oct 2026 07:34:35 +0000
Message-ID: <570391.c5990124674@nixpkgs.nixlore.dev>
In-Reply-To: <570391@nixpkgs.nixlore.dev>
References: <570391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570391#issuecomment-5990124674
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure `nixpkgs-review-gha` reported is not from the GCC 16 fix. `MtpModelTransforms.GraftedLogitsMatchTiedWeightMatmul` (`tests/cpp/mtp_model_transforms.cpp:178`) is a `1e-4` float check that trips on this runner and passes on mine ([log](https://github.com/liberodark/nixpkgs-review-gha/actions/runs/37270421451/job/111636074053)). OpenVINO selects CPU kernels by ISA, so some CPUs exceed the tolerance.

`aarch64-linux` is green only because `doCheck` is off there.

I've temporarily excluded this one test from the checkPhase `--gtest_filter`, so the suite passes on any CPU while the rest keep running. Upstream hasn't fixed it (`tests/cpp/mtp_model_transforms.cpp` is identical in `2026.4.1.0` and `master`).
