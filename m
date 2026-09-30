From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: use ocl-icd as the OpenCL loader
Date: Wed, 30 Sep 2026 23:49:30 +0000
Message-ID: <567831.c5921789351@nixpkgs.nixlore.dev>
In-Reply-To: <567831@nixpkgs.nixlore.dev>
References: <567831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567831#issuecomment-5921789351
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balsoft the bundled loader turned out to be the Khronos OpenCL ICD Loader 3.0.7, not ocl-icd. The Khronos loader in Nixpkgs (`khronos-ocl-icd-loader`) also looks only in `/etc/OpenCL/vendors`, so ocl-icd is the one that finds the NixOS drivers without `OCL_ICD_VENDORS`. The open-source `intel-llvm` also uses ocl-icd for its unified-runtime OpenCL adapter.

ocl-icd exports every symbol the bundled loader does, with the same symbol versions. Both read `OCL_ICD_VENDORS`, `OCL_ICD_FILENAMES`, `OPENCL_LAYERS` and `OPENCL_LAYER_PATH`.

The difference I found is the platform order when several OpenCL drivers are installed. ocl-icd puts platforms with GPUs first, while the Khronos loader orders them by `.icd` file name. SYCL and OpenMP offload choose devices themselves, so I don't expect a functional change. Before this change the bundled loader found no platforms on NixOS unless `OCL_ICD_VENDORS` was set.

IMO we should keep ocl-icd.
