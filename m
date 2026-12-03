From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.21.0 -> 2.22.0
Date: Thu, 03 Dec 2026 00:18:25 +0000
Message-ID: <595805.r6161450485@nixpkgs.nixlore.dev>
In-Reply-To: <595805@nixpkgs.nixlore.dev>
References: <595805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595805#pullrequestreview-6161450485
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review from GPT-6.2-Sol:

1. [P1] The new Python 3.14 GPU package pairs a CUDA 12 wheel with CUDA 13.5. The selected x86_64 wheel’s headers specify CUDA runtime and cuBLAS major version 12. Nixpkgs supplies CUDA 13.5 by default. TensorFlow loads those libraries at runtime and skips GPU registration if they’re missing, so the import check can pass with CUDA unusable. The mismatch predates this PR for older Python versions. For CUDA 13, select upstream’s new tensorflow-cuda13 wheel and normalize its distribution metadata to tensorflow for downstream Python dependencies
2.  [P2] Free-threaded Python 3.14 selects an incompatible wheel. The wheel key uses python.pythonVersion, so python314FreeThreading.pkgs.tensorflow selects the regular cp314-cp314 wheel. Free-threaded CPython requires the cp314t ABI. Guard wheel availability with python.isFreeThreaded. Wheel selector (https://github.com/NixOS/nixpkgs/blob/a82d9c0192f539a9721d2a352ccf8244137a3f36/pkgs/development/python-modules/tensorflow/bin.nix#L48-L63) · CPython ABI documentation (https://docs.python.org/3.14/howto/free-threading-extensions.html#building-extensions-for-the-free-threaded-build)

1 is pre-existing, have we tested these packages on CUDA?
