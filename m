From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compressed-tensors: 0.14.0.1 -> 0.15.0.1
Date: Sat, 11 Apr 2026 15:13:38 +0000
Message-ID: <508924.c4229649832@nixpkgs.nixlore.dev>
In-Reply-To: <508924@nixpkgs.nixlore.dev>
References: <508924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508924#issuecomment-4229649832
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin breakage: while importing `torchinductor`, `symbol not found in flat namespace '___kmpc_barrier'`

Since aarch64-Darwin doesn't use the named CPUs/GPUs, it's probably fine to disable these tests:

* `tests/test_compressors/test_compress_decompress_module.py::test_compress_decompress_module[cpu-NVFP4A16-nvfp4-pack-quantized-None]`
* `tests/test_compressors/test_compress_decompress_module.py::test_compress_decompress_module[cpu-NVFP4-nvfp4-pack-quantized-None]`
* `tests/test_compressors/test_compress_decompress_module.py::test_compress_decompress_module_mxfp4[cpu-MXFP4A16-mxfp4-pack-quantized]`
* `tests/test_compressors/test_compress_decompress_module.py::test_compress_decompress_module_mxfp4[cpu-MXFP4-mxfp4-pack-quantized]`
