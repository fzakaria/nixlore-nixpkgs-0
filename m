From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino*: 2026.4.0 -> 2026.4.1; python3Packages.ai-edge-litert: 2.1.6 -> 2.3.0
Date: Sat, 21 Nov 2026 05:00:15 +0000
Message-ID: <590603.c7057616172@nixpkgs.nixlore.dev>
In-Reply-To: <590603@nixpkgs.nixlore.dev>
References: <590603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590603#issuecomment-7057616172
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openvinotoolkit/openvino#39798 (still open) fixes the onnxruntime failure. I backported it to 2026.4.1, and onnxruntime at 4f40bd76 then builds with its checkPhase passing. The 222 failures from the review on #589326 all depend on onnxruntime, though I only built onnxruntime itself.

The bug is in the CPU plugin and is already in 2026.4.0. openvinotoolkit/openvino#37998 made the ONNX frontend use MatMulNBits' `g_idx`, which gives every weight its own scale, and the CPU plugin gets that case wrong: bad results with 1 to 4 input rows, SIGFPE from 5 rows up. Tested on x86_64 with AVX2.
