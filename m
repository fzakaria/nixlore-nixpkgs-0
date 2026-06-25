From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Thu, 25 Jun 2026 16:55:27 +0000
Message-ID: <535046.c4802126689@nixpkgs.nixlore.dev>
In-Reply-To: <535046@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#issuecomment-4802126689
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue when `hoptorch` tries to compile C++ dynamically:
```sh
        /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:577:9: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             577 |         ##__VA_ARGS__));                      \
E                 |         ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:498:7: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             498 |       ##__VA_ARGS__))
E                 |       ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:577:9: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             577 |         ##__VA_ARGS__));                      \
E                 |         ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:498:7: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             498 |       ##__VA_ARGS__))
E                 |       ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:577:9: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             577 |         ##__VA_ARGS__));                      \
E                 |         ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:498:7: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             498 |       ##__VA_ARGS__))
E                 |       ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:577:9: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             577 |         ##__VA_ARGS__));                      \
E                 |         ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:498:7: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             498 |       ##__VA_ARGS__))
E                 |       ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:577:9: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             577 |         ##__VA_ARGS__));                      \
E                 |         ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:498:7: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             498 |       ##__VA_ARGS__))
E                 |       ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:577:9: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             577 |         ##__VA_ARGS__));                      \
E                 |         ^
E           /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/c10/util/Exception.h:498:7: warning: token pasting of ',' and __VA_ARGS__ is a GNU extension [-Wgnu-zero-variadic-macro-arguments]
E             498 |       ##__VA_ARGS__))
E                 |       ^
E           12 warnings and 1 error generated.
E
E
E           Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

/nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/_inductor/cpp_builder.py:683: InductorError
----------------------------- Captured stderr call -----------------------------
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284] before min_cut_partition:
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284] class <lambda>(torch.nn.Module):
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]     def forward(self, primals_0: "f32[]", primals_1: "f32[]", primals_2: "f32[]", tangents_0: "f32[]", tangents_1: "f32[]"):
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         # No stacktrace found for following nodes
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         mul: "f32[]" = torch.ops.aten.mul.Tensor(primals_0, primals_2)
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         add: "f32[]" = torch.ops.aten.add.Tensor(mul, primals_1);  mul = None
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         mul_1: "f32[]" = torch.ops.aten.mul.Tensor(add, primals_2)
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         mul_2: "f32[]" = torch.ops.aten.mul.Tensor(tangents_1, add)
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         mul_3: "f32[]" = torch.ops.aten.mul.Tensor(tangents_1, primals_2);  tangents_1 = None
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         add_1: "f32[]" = torch.ops.aten.add.Tensor(tangents_0, mul_3);  tangents_0 = mul_3 = None
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         mul_4: "f32[]" = torch.ops.aten.mul.Tensor(add_1, primals_0);  primals_0 = None
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         mul_5: "f32[]" = torch.ops.aten.mul.Tensor(add_1, primals_2);  add_1 = primals_2 = None
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         add_2: "f32[]" = torch.ops.aten.add.Tensor(mul_2, mul_4);  mul_2 = mul_4 = None
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         zeros_like: "f32[]" = torch.ops.aten.zeros_like.default(primals_1, pin_memory = False);  primals_1 = None
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]         return (add, mul_1, mul_5, zeros_like, add_2)
V0625 16:46:40.307000 61047 torch/_higher_order_ops/partitioner.py:284]
V0625 16:46:40.330000 61047 torch/_higher_order_ops/partitioner.py:297] after partition_fn:
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298] fw_gm:
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298] class GraphModule(torch.nn.Module):
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298]     def forward(self, primals_0: "f32[]", primals_1: "f32[]", primals_2: "f32[]"):
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298]         # No stacktrace found for following nodes
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298]         mul: "f32[]" = torch.ops.aten.mul.Tensor(primals_0, primals_2)
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298]         add: "f32[]" = torch.ops.aten.add.Tensor(mul, primals_1);  mul = None
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298]         mul_1: "f32[]" = torch.ops.aten.mul.Tensor(add, primals_2)
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298]         zeros_like: "f32[]" = torch.ops.aten.zeros_like.default(primals_1, pin_memory = False);  primals_1 = None
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298]         return (add, mul_1, primals_0, primals_2, add, zeros_like)
V0625 16:46:40.331000 61047 torch/_higher_order_ops/partitioner.py:298]
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299] bw_gm:
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299] class GraphModule(torch.nn.Module):
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]     def forward(self, primals_0: "f32[]", primals_2: "f32[]", add: "f32[]", zeros_like: "f32[]", tangents_0: "f32[]", tangents_1: "f32[]"):
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]         # No stacktrace found for following nodes
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]         mul_2: "f32[]" = torch.ops.aten.mul.Tensor(tangents_1, add);  add = None
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]         mul_3: "f32[]" = torch.ops.aten.mul.Tensor(tangents_1, primals_2);  tangents_1 = None
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]         add_1: "f32[]" = torch.ops.aten.add.Tensor(tangents_0, mul_3);  tangents_0 = mul_3 = None
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]         mul_4: "f32[]" = torch.ops.aten.mul.Tensor(add_1, primals_0);  primals_0 = None
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]         mul_5: "f32[]" = torch.ops.aten.mul.Tensor(add_1, primals_2);  add_1 = primals_2 = None
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]         add_2: "f32[]" = torch.ops.aten.add.Tensor(mul_2, mul_4);  mul_2 = mul_4 = None
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]         return (mul_5, zeros_like, add_2)
V0625 16:46:40.332000 61047 torch/_higher_order_ops/partitioner.py:299]
=============================== warnings summary ===============================
tests/test_public_api.py: 14 warnings
  /nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/jit/_script.py:359: DeprecationWarning: `torch.jit.script_method` is not supported in Python 3.14+ and may break. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_scan_backward.py::ScanBackwardIntegrationTests::test_compile_inductor_lowers_scan_without_scalar_capture - torch._inductor.exc.InductorError: CppCompileError: C++ compile error

Command:
clang++ /nix/var/nix/b/69g25s8jxizp7853ji35bc1ajr/tmprkhqnfce/header.hpp -D TORCH_INDUCTOR_CPP_WRAPPER -D STANDALONE_TORCH_HEADER -D TORCH_INDUCTOR_PRECOMPILE_HEADERS -D C10_USING_CUSTOM_GENERATED_MACROS -D CPU_CAPABILITY_NEON -D AT_BUILD_ARM_VEC256_WITH_SLEEF -O3 -DNDEBUG -fno-trapping-math -funsafe-math-optimizations -ffinite-math-only -fno-signed-zeros -fno-math-errno -fno-finite-math-only -fno-unsafe-math-optimizations -ffp-contract=off -fexcess-precision=fast -shared -fPIC -undefined dynamic_lookup -Wall -std=c++20 -Wno-unused-variable -Wno-unknown-pragmas -pedantic -Xclang -fopenmp -I/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/include/python3.14 -I/nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include -I/nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/torch/csrc/api/include -E -P -o /nix/var/nix/b/69g25s8jxizp7853ji35bc1ajr/tmprkhqnfce/header.i

Output:
clang++: warning: argument unused during compilation: '-shared' [-Wunused-command-line-argument]
clang++: warning: argument unused during compilation: '-undefined dynamic_lookup' [-Wunused-command-line-argument]
In file included from /nix/var/nix/b/69g25s8jxizp7853ji35bc1ajr/tmprkhqnfce/header.hpp:1:
/nix/store/sr91g63ds9xhbnyr01wmi5d4ywbkgw0j-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/include/torch/csrc/inductor/cpp_prefix.h:4:10: error: expected "FILENAME" or <FILENAME>
    4 | #include /nix/store/nldfa68q97khyrkwlgvm9mb4800wp05z-openmp-21.1.8-dev/include/omp.h
```
