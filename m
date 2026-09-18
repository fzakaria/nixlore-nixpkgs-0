From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: 4.6.0 -> 4.7.0
Date: Fri, 18 Sep 2026 13:44:40 +0000
Message-ID: <564546.c5730883801@nixpkgs.nixlore.dev>
In-Reply-To: <564546@nixpkgs.nixlore.dev>
References: <564546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564546#issuecomment-5730883801
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh, `pkgs.lightgbm` now gives me linker errors if building with cuda:

```
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/treelearner/cuda/cuda_best_split_finder.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_000004aa_00000000-6_cuda_best_split_finder.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_201cc4b5_25_cuda_best_split_finder_cu_b7b755f6_1388'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/treelearner/cuda/cuda_data_partition.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_000004b0_00000000-6_cuda_data_partition.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_091fdd1d_22_cuda_data_partition_cu_b7b755f6_1380'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/boosting/cuda/cuda_score_updater.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_00000402_00000000-6_cuda_score_updater.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_4748c5b2_21_cuda_score_updater_cu_8cf69b9b'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/metric/cuda/cuda_pointwise_metric.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_00000421_00000000-6_cuda_pointwise_metric.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_e10a384c_24_cuda_pointwise_metric_cu_b7b755f6_1180'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/objective/cuda/cuda_binary_objective.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_00000444_00000000-6_cuda_binary_objective.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_35453402_24_cuda_binary_objective_cu_ea919f84'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/objective/cuda/cuda_multiclass_objective.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_0000044d_00000000-6_cuda_multiclass_objective.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_6b7bf9d7_28_cuda_multiclass_objective_cu_91eb5027'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/objective/cuda/cuda_rank_objective.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_00000456_00000000-6_cuda_rank_objective.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_b11b7729_22_cuda_rank_objective_cu_b7b755f6_1279'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/objective/cuda/cuda_regression_objective.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_00000470_00000000-6_cuda_regression_objective.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_d344fb16_28_cuda_regression_objective_cu_b7b755f6_1344'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/treelearner/cuda/cuda_gradient_discretizer.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_000004cd_00000000-6_cuda_gradient_discretizer.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_ab822e20_28_cuda_gradient_discretizer_cu_b7b755f6_1423'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/treelearner/cuda/cuda_histogram_constructor.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_000004d9_00000000-6_cuda_histogram_constructor.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_a07deee1_29_cuda_histogram_constructor_cu_b7b755f6_1421'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/treelearner/cuda/cuda_leaf_splits.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_000004ee_00000000-6_cuda_leaf_splits.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_dfe3ade9_19_cuda_leaf_splits_cu_b7b755f6_1428'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/treelearner/cuda/cuda_single_gpu_tree_learner.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_000004f7_00000000-6_cuda_single_gpu_tree_learner.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_3a31428c_31_cuda_single_gpu_tree_learner_cu_b7b755f6_1442'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/io/cuda/cuda_column_data.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_0000050d_00000000-6_cuda_column_data.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_a786f13e_19_cuda_column_data_cu_d8c9f699'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/io/cuda/cuda_tree.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_00000512_00000000-6_cuda_tree.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_7e7b2215_12_cuda_tree_cu_8bec7989'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/lightgbm_objs.dir/src/cuda/cuda_algorithms.cu.o: in function `__sti____cudaRegisterAll()':
tmpxft_000005ee_00000000-6_cuda_algorithms.compute_120.cudafe1.cpp:(.text.startup+0x1d): undefined reference to `__cudaRegisterLinkedBinary_14ce5bef_18_cuda_algorithms_cu_b7b755f6_1585'
[ 97%] Linking CUDA device code CMakeFiles/lightgbm.dir/cmake_device_link.o
collect2: error: ld returned 1 exit status
```
