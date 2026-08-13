From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Thu, 13 Aug 2026 00:54:23 +0000
Message-ID: <524484.rc3771530404@nixpkgs.nixlore.dev>
In-Reply-To: <524484.patch.79b4a3dc4da6@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev> <524484.patch.79b4a3dc4da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#discussion_r3771530404
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
> @@ -0,0 +1,88 @@
> [...]
> +  postInstall = ''
> +    # The Python wheel expects libmlx.dylib and mlx.metallib to live under
> +    # mlx/lib next to the extension module, but those files are shipped by the
> +    # separate mlx-metal wheel.
> +    ln -s ${mlx-metal}/${python.sitePackages}/mlx/lib $out/${python.sitePackages}/mlx/lib
> +  '';
> +
> +  pythonImportsCheck = [ "mlx" ];

Would it be possible to also run their test examples, like source-built `mlx` package does, to prove the package works, not just imports? We could probably reuse same test cases for both for simplicity and easy comparison.

This worked for me:

```diff
+    mlxTest =
+      runCommandLocal "run-mlx-bin-examples"
+        {
+          __noChroot = true;
+          buildInputs = [ finalAttrs.finalPackage ];
+          nativeBuildInputs = [ python ];
+        }
+        ''
+          cp ${mlx.src}/examples/python/logistic_regression.py .
+          ${python.interpreter} logistic_regression.py
+          rm logistic_regression.py
+
+          cp ${mlx.src}/examples/python/linear_regression.py .
+          ${python.interpreter} linear_regression.py
+          rm linear_regression.py
+
+          cp ${mlx.src}/benchmarks/python/batch_matmul_bench.py .
+          cp ${mlx.src}/benchmarks/python/time_utils.py .
+          ${python.interpreter} batch_matmul_bench.py --gpu
+          rm batch_matmul_bench.py time_utils.py
+
+          touch $out
+        '';
```

This is, largely, the same tests run in `mlx`, the only caveat is you need to avoid sandbox to get access to Metal device, plus I force `runCommandLocal` to make sure the test is running locally (it's easier to compare with CPU).

Funnily, the results for existing examples from `mlx` actually show that Metal build is slower, but I think it's because of degenerate test cases that don't make use of GPU offload much if at all.

I added another bench case from the examples above, which is more GPU friendly, and compared with CPU build for the same:

With metal:

```
nixpkgs git:mlx-bin 21:21 >  nix build .#python313Packages.mlx-bin.tests.mlxTest --rebuild -L
run-mlx-bin-examples> Loss 0.02673, Accuracy 1.00000 Throughput 3970.45413 (it/s)
run-mlx-bin-examples> Loss 0.00004, L2 distance: |w-w*| = 0.00361, Throughput 4328.12028 (it/s)
run-mlx-bin-examples> Timing matmul ... 1.75194 msec
run-mlx-bin-examples> Timing batch_vjp_first ... 2.04272 msec
run-mlx-bin-examples> Timing batch_vjp_second ... 2.44258 msec
run-mlx-bin-examples> Timing matmul ... 1.89712 msec
run-mlx-bin-examples> Timing unbatch_vjp_first ... 2.05331 msec
run-mlx-bin-examples> Timing unbatch_vjp_second ... 2.49678 msec
```

With CPU:

```
nixpkgs git:mlx-bin 21:30 >  nix build .#python313Packages.mlx.tests.mlxTest --rebuild -L
run-mlx-examples> Loss 0.03690, Accuracy 0.99800 Throughput 19515.17316 (it/s)
run-mlx-examples> Loss 0.00004, L2 distance: |w-w*| = 0.00324, Throughput 22137.65432 (it/s)
run-mlx-examples> Timing matmul ... 3.79327 msec
run-mlx-examples> Timing batch_vjp_first ... 3.98254 msec
run-mlx-examples> Timing batch_vjp_second ... 4.36990 msec
run-mlx-examples> Timing matmul ... 3.77654 msec
run-mlx-examples> Timing unbatch_vjp_first ... 3.98620 msec
run-mlx-examples> Timing unbatch_vjp_second ... 4.36136 msec
```
