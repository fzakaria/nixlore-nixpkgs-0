From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Mon, 12 Jan 2026 00:03:14 +0000
Message-ID: <450587.c3736452243@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#issuecomment-3736452243
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not intentionally do that? I had some weird merge conflicts when rebasing it to latest master, so maybe I overlooked something when resolving this. Feel free to change it back to what it is supposed to be.

Maybe I don't remember correctly, np then.

Regarding ROCM, they seem to have dropped support entirely: https://github.com/microsoft/onnxruntime/pull/25181
(although some ROCM references remain in the source code).
cc @Madouura 

The CUDA build is failing though:
```
[ 97%] Building CUDA object CMakeFiles/onnxruntime_providers_cuda.dir/build/source/onnxruntime/contrib_ops/cuda/sparse/sparse_attention_impl.cu.o
/nix/store/ip71anq0iybvic2d1skxk44p3vhz1zk5-protobuf-32.1/include/google/protobuf/message_lite.h(298): error: variable cannot have incomplete type "google::protobuf::internal::EnumTraitsImpl::Undefined"
    static Undefined value;
    ^

1 error detected in the compilation of "/build/source/onnxruntime/contrib_ops/cuda/moe/ft_moe/moe_kernel.cu".
make[2]: *** [CMakeFiles/onnxruntime_providers_cuda.dir/build.make:7774: CMakeFiles/onnxruntime_providers_cuda.dir/build/source/onnxruntime/contrib_ops/cuda/moe/ft_moe/moe_kernel.cu.o] Error 2
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1490: CMakeFiles/onnxruntime_providers_cuda.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```
