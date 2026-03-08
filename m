From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.13.2 -> 1.14.1
Date: Sun, 08 Mar 2026 14:09:49 +0000
Message-ID: <497001.c4019116591@nixpkgs.nixlore.dev>
In-Reply-To: <497001@nixpkgs.nixlore.dev>
References: <497001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497001#issuecomment-4019116591
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can and should compare the outputs if you have the old FOD locally.
```
diff '--color=auto' -r result/conda/faiss/meta.yaml /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/conda/faiss/meta.yaml
48c48
<         - mkl-devel >=2024.2.2  # [x86_64]
---
>         - mkl-devel =2024.2.2  # [x86_64]
51,52c51,52
<         - mkl-devel >=2024.2.2  # [x86_64 and not win]
<         - mkl-devel >=2024.2.2  # [x86_64 and win]
---
>         - mkl-devel =2024.2.2  # [x86_64 and not win]
>         - mkl-devel =2024.2.2  # [x86_64 and win]
54,57d53
<         {% else %}
<         - mkl-devel >=2024.2.2  # [x86_64 and not win]
<         - mkl-devel >=2024.2.2  # [x86_64 and win]
<         - python_abi
63c59
<         - libsvs-runtime =0.2.0  # [x86_64 and linux]
---
>         - libsvs-runtime =0.1.0  # [x86_64 and linux]
65c61
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl =2024.2.2  # [x86_64]
68,69c64,65
<         - mkl >=2024.2.2  # [x86_64 and not win]
<         - mkl >=2024.2.2  # [x86_64 and win]
---
>         - mkl =2024.2.2  # [x86_64 and not win]
>         - mkl =2024.2.2  # [x86_64 and win]
77c73
<         - libsvs-runtime =0.2.0  # [x86_64 and linux]
---
>         - libsvs-runtime =0.1.0  # [x86_64 and linux]
79c75
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl =2024.2.2  # [x86_64]
82,83c78,79
<         - mkl >=2024.2.2  # [x86_64 and not win]
<         - mkl >=2024.2.2  # [x86_64 and win]
---
>         - mkl =2024.2.2  # [x86_64 and not win]
>         - mkl =2024.2.2  # [x86_64 and win]
116c112
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl =2024.2.2  # [x86_64]
119,120c115,116
<         - mkl >=2024.2.2  # [x86_64 and not win]
<         - mkl >=2024.2.2  # [x86_64 and win]
---
>         - mkl =2024.2.2  # [x86_64 and not win]
>         - mkl =2024.2.2  # [x86_64 and win]
127d122
<         - setuptools
132c127
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl =2024.2.2  # [x86_64]
135,136c130,131
<         - mkl >=2024.2.2  # [x86_64 and not win]
<         - mkl >=2024.2.2  # [x86_64 and win]
---
>         - mkl =2024.2.2  # [x86_64 and not win]
>         - mkl =2024.2.2  # [x86_64 and win]
147c142
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl =2024.2.2  # [x86_64]
150,151c145,146
<         - mkl >=2024.2.2  # [x86_64 and not win]
<         - mkl >=2024.2.2  # [x86_64 and win]
---
>         - mkl =2024.2.2  # [x86_64 and not win]
>         - mkl =2024.2.2  # [x86_64 and win]
161c156
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl =2024.2.2  # [x86_64]
164,165c159,160
<         - mkl >=2024.2.2  # [x86_64 and not win]
<         - mkl >=2024.2.2  # [x86_64 and win]
---
>         - mkl =2024.2.2  # [x86_64 and not win]
>         - mkl =2024.2.2  # [x86_64 and win]
diff '--color=auto' -r result/conda/faiss-gpu/meta.yaml /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/conda/faiss-gpu/meta.yaml
51c51
<         - mkl-devel >=2024.2.2  # [x86_64]
---
>         - mkl-devel >=2024.2.2,<2025.0a0  # [x86_64]
54c54
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
56c56
<         - libsvs-runtime =0.2.0  # [x86_64 and linux]
---
>         - libsvs-runtime =0.1.0  # [x86_64 and linux]
58c58
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
62c62
<         - libsvs-runtime =0.2.0  # [x86_64 and linux]
---
>         - libsvs-runtime =0.1.0  # [x86_64 and linux]
89c89
<         - mkl-devel >=2024.2.2  # [x86_64]
---
>         - mkl-devel >=2024.2.2,<2025.0a0  # [x86_64]
91c91
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
94d93
<         - setuptools
98c97
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
diff '--color=auto' -r result/conda/faiss-gpu-cuvs/meta.yaml /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/conda/faiss-gpu-cuvs/meta.yaml
50,51c50,51
<         - mkl >=2024.2.2  # [x86_64]
<         - mkl-devel >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
>         - mkl-devel >=2024.2.2,<2025.0a0  # [x86_64]
61c61
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
65c65
<         - libsvs-runtime =0.2.0  # [x86_64 and linux]
---
>         - libsvs-runtime =0.1.0  # [x86_64 and linux]
68c68
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
75c75
<         - libsvs-runtime =0.2.0  # [x86_64 and linux]
---
>         - libsvs-runtime =0.1.0  # [x86_64 and linux]
100c100
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
103c103
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
107d106
<         - setuptools
110c109
<         - mkl >=2024.2.2  # [x86_64]
---
>         - mkl >=2024.2.2,<2025.0a0  # [x86_64]
diff '--color=auto' -r result/faiss/impl/RaBitQuantizer.cpp /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/faiss/impl/RaBitQuantizer.cpp
317,319d316
<     float qr_base = (metric_type == MetricType::METRIC_INNER_PRODUCT)
<             ? query_fac.q_dot_c
<             : query_fac.qr_to_c_L2sqr;
325c322,323
<             qr_base,
---
>             query_fac.qr_to_c_L2sqr,
>             query_fac.qr_norm_L2sqr,
371,372d368
<         query_fac.q_dot_c =
<                 centroid ? fvec_inner_product(x, centroid, d) : 0.0f;
487,489d482
<     float qr_base = (metric_type == MetricType::METRIC_INNER_PRODUCT)
<             ? query_fac.q_dot_c
<             : query_fac.qr_to_c_L2sqr;
495c488,489
<             qr_base,
---
>             query_fac.qr_to_c_L2sqr,
>             query_fac.qr_norm_L2sqr,
diff '--color=auto' -r result/faiss/impl/RaBitQuantizerMultiBit.cpp /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/faiss/impl/RaBitQuantizerMultiBit.cpp
219,225c219,237
<         // For IP: direct dot-product formulation
<         // f_add_ex = <c, r> (dot product of centroid and residual)
<         // f_rescale_ex = ||r|| / ipnorm (positive scaling)
<         float c_dot_r =
<                 centroid ? fvec_inner_product(residual, centroid, d) : 0.0f;
<         ex_factors.f_add_ex = c_dot_r;
<         ex_factors.f_rescale_ex = ipnorm_inv * norm;
---
>         // For IP: Need to compute ||x||^2 for the correction term
>         // The distance formula expects f_add_ex = ||x - c||^2 - ||x||^2
>         // to match the 1-bit formula's or_minus_c_l2sqr for IP metric
>         //
>         // Reconstruct ||x||^2 from residual and centroid:
>         // x = residual + centroid, so ||x||^2 = ||residual + centroid||^2
>         float or_L2sqr = 0;
>         if (centroid != nullptr) {
>             for (size_t i = 0; i < d; i++) {
>                 float x_val = residual[i] + centroid[i];
>                 or_L2sqr += x_val * x_val;
>             }
>         } else {
>             // If no centroid, x = residual
>             or_L2sqr = l2_sqr;
>         }
> 
>         ex_factors.f_add_ex = l2_sqr - or_L2sqr;
>         ex_factors.f_rescale_ex = ipnorm_inv * -2.0f * norm;
267,269c279
<     // Handle degenerate case: residual is (near-)zero, meaning x ≈ centroid.
<     // For both L2 and IP, f_add_ex and f_rescale_ex are trivially zero:
<     //   L2: ||r||² ≈ 0, IP: <c,r> ≈ 0 and ||r||/ipnorm ≈ 0
---
>     // Handle degenerate case
274c284
<         ex_factors.f_rescale_ex = 0.0f;
---
>         ex_factors.f_rescale_ex = 1.0f;
diff '--color=auto' -r result/faiss/impl/RaBitQUtils.cpp /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/faiss/impl/RaBitQUtils.cpp
247d246
<     query_factors.q_dot_c = 0.0f;
250,252d248
<         if (centroid != nullptr) {
<             query_factors.q_dot_c = fvec_inner_product(query, centroid, d);
<         }
314c310,311
<         float qr_base,
---
>         float qr_to_c_L2sqr,
>         float qr_norm_L2sqr,
323c320
<     float dist = qr_base + ex_fac.f_add_ex + ex_fac.f_rescale_ex * ex_ip;
---
>     float dist = qr_to_c_L2sqr + ex_fac.f_add_ex + ex_fac.f_rescale_ex * ex_ip;
325c322,324
<     if (metric_type == MetricType::METRIC_L2) {
---
>     if (metric_type == MetricType::METRIC_INNER_PRODUCT) {
>         dist = -0.5f * (dist - qr_norm_L2sqr);
>     } else {
diff '--color=auto' -r result/faiss/impl/RaBitQUtils.h /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/faiss/impl/RaBitQUtils.h
73d72
<     float q_dot_c = 0; // <query, centroid> for IP metric; 0 for L2
324c323,324
<  * @param qr_base         precomputed base term: ||q-c||^2 for L2, <q,c> for IP
---
>  * @param qr_to_c_L2sqr   precomputed ||query_rotated - centroid||^2
>  * @param qr_norm_L2sqr   precomputed ||query_rotated||^2 (0 for L2 metric)
335c335,336
<         float qr_base,
---
>         float qr_to_c_L2sqr,
>         float qr_norm_L2sqr,
diff '--color=auto' -r result/faiss/IndexIVFRaBitQFastScan.cpp /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/faiss/IndexIVFRaBitQFastScan.cpp
285a286
>     // Override query norm for inner product if original query is provided
289,290d289
<         query_factors.q_dot_c = query_factors.qr_norm_L2sqr -
<                 fvec_inner_product(original_query, residual, d);
817,819c816,817
<             (index->metric_type == MetricType::METRIC_INNER_PRODUCT)
<                     ? query_factors.q_dot_c
<                     : query_factors.qr_to_c_L2sqr,
---
>             query_factors.qr_to_c_L2sqr,
>             query_factors.qr_norm_L2sqr,
diff '--color=auto' -r result/faiss/IndexRaBitQFastScan.cpp /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/faiss/IndexRaBitQFastScan.cpp
754,756c754,755
<             (rabitq_index->metric_type == MetricType::METRIC_INNER_PRODUCT)
<                     ? query_factors.q_dot_c
<                     : query_factors.qr_to_c_L2sqr,
---
>             query_factors.qr_to_c_L2sqr,
>             query_factors.qr_norm_L2sqr,
diff '--color=auto' -r result/.github/actions/build_cmake/action.yml /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/.github/actions/build_cmake/action.yml
55c55
<         conda install -y -q python=3.12 cmake=3.30.4 make=4.2 swig=4.0 "numpy>=2.0,<3.0" scipy=1.16 pytest=7.4 gflags=2.2 setuptools
---
>         conda install -y -q python=3.12 cmake=3.30.4 make=4.2 swig=4.0 "numpy>=2.0,<3.0" scipy=1.16 pytest=7.4 gflags=2.2
82c82
<           conda install -y -q libsvs-runtime -c conda-forge
---
>           conda install -y -q libsvs-runtime -c https://software.repos.intel.com/python/conda -c conda-forge
diff '--color=auto' -r result/.github/actions/build_conda/action.yml /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/.github/actions/build_conda/action.yml
47a48,50
>         # Add Intel channel with lowest priority for libsvs-runtime only
>         conda config --append channels https://software.repos.intel.com/python/conda
>         conda config --set channel_priority flexible
72c75
<         conda build faiss --python 3.12 --user pytorch --label ${{ inputs.label }} -c pytorch
---
>         conda build faiss --user pytorch --label ${{ inputs.label }} -c pytorch
89c92
<         conda build faiss-gpu --python 3.12 --variants '{ "cudatoolkit": "${{ inputs.cuda }}" }' \
---
>         conda build faiss-gpu --variants '{ "cudatoolkit": "${{ inputs.cuda }}" }' \
107c110
<         conda build faiss-gpu-cuvs --python 3.12 --variants '{ "cudatoolkit": "${{ inputs.cuda }}" }' \
---
>         conda build faiss-gpu-cuvs --variants '{ "cudatoolkit": "${{ inputs.cuda }}" }' \
Only in result/tests/index_io_backward_compatibility: cmake_conda_io_utils.py
diff '--color=auto' -r result/tests/index_io_backward_compatibility/cmake_reader.py /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/tests/index_io_backward_compatibility/cmake_reader.py
15c15
< from cmake_conda_io_utils import read_test_all_files
---
> from common_io import read_test_all_files
diff '--color=auto' -r result/tests/index_io_backward_compatibility/cmake_writer.py /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/tests/index_io_backward_compatibility/cmake_writer.py
15c15
< from cmake_conda_io_utils import write_test_all_files
---
> from common_io import write_test_all_files
Only in /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/tests/index_io_backward_compatibility: common_io.py
diff '--color=auto' -r result/tests/index_io_backward_compatibility/conda_reader.py /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/tests/index_io_backward_compatibility/conda_reader.py
15c15
< from cmake_conda_io_utils import read_test_all_files
---
> from common_io import read_test_all_files
diff '--color=auto' -r result/tests/index_io_backward_compatibility/conda_writer.py /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/tests/index_io_backward_compatibility/conda_writer.py
15c15
< from cmake_conda_io_utils import write_test_all_files
---
> from common_io import write_test_all_files
diff '--color=auto' -r result/tests/test_rabitq.py /nix/store/jnhw1dbd3hbyj856alqyiapr16akq3qx-source/tests/test_rabitq.py
968,1009d967
<     def test_degenerate_centroid_distance(self):
<         """Test that a doc identical to its centroid gets correct distances.
< 
<         When a vector's residual (x - centroid) has near-zero norm,
<         quantize_ex_bits hits a degenerate early-return path. A previous
<         bug set f_rescale_ex=1 (should be 0) and f_add_ex=0 (should be
<         metric-dependent), causing wildly wrong multi-bit distances.
<         """
<         d = 128
<         nlist = 16
<         rs = np.random.RandomState(42)
<         xt = rs.randn(2000, d).astype("float32")
<         xt /= np.linalg.norm(xt, axis=1, keepdims=True)
< 
<         query = rs.randn(1, d).astype("float32")
<         query /= np.linalg.norm(query)
< 
<         for metric in [faiss.METRIC_L2, faiss.METRIC_INNER_PRODUCT]:
<             for nb_bits in [2, 3, 4]:
<                 with self.subTest(metric=metric, nb_bits=nb_bits):
<                     quantizer = faiss.IndexFlat(d, metric)
<                     index = faiss.IndexIVFRaBitQ(
<                         quantizer, d, nlist, metric, True, nb_bits
<                     )
<                     index.train(xt)
<                     index.nprobe = nlist  # exhaustive
< 
<                     # Add the centroid itself as the only document
<                     centroid = index.quantizer.reconstruct(0).reshape(1, d)
<                     index.add(centroid)
< 
<                     D, I = index.search(query, 1)
< 
<                     if metric == faiss.METRIC_INNER_PRODUCT:
<                         true_dist = (query @ centroid.T).item()
<                     else:
<                         true_dist = float(np.sum((query - centroid) ** 2))
< 
<                     np.testing.assert_allclose(
<                         D[0, 0], true_dist, atol=0.15,
<                         err_msg=f"nb_bits={nb_bits}")
< 

```
