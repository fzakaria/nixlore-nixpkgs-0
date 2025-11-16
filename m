From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwchem: use system versions of libxc and scalapack
Date: Sun, 16 Nov 2025 12:08:49 +0000
Message-ID: <460967.c3538681872@nixpkgs.nixlore.dev>
In-Reply-To: <460967@nixpkgs.nixlore.dev>
References: <460967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460967#issuecomment-3538681872
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheepforce this broke nwchem?
```
#   `mpirun -np $TEST_NUM_CPUS nwchem nwchem.inp > nwchem.out' failed with status 139
#
# Program received signal SIGSEGV: Segmentation fault - invalid memory reference.
#
# Backtrace for this error:
#
# Program received signal SIGSEGV: Segmentation fault - invalid memory reference.
#
# Backtrace for this error:
# #0  0x7fffea22d9bf in ???
# #1  0x7ffff6f7e6d0 in dgemv_n_ZEN
# #2  0x7ffff5e9d513 in gemv_kernel
# #3  0x7ffff61ac551 in exec_threads
# #4  0x7ffff61ac9bd in exec_blas._omp_fn.1
# #5  0x7fffea1b2ba5 in GOMP_parallel
# #6  0x7ffff61acc4a in exec_blas
# #7  0x7ffff5e9d905 in dgemv_thread_n
# #8  0x7ffff5e26dc6 in dgemv_
# #9  0x7ffff7b187bb in pdsymv_
# #10  0x7ffff7e2616a in pdlatrd_
# #11  0x7ffff7e58cbf in pdsytrd_
# #12  0x7ffff7e4b7bc in pdsyevd_
# #13  0x555559c704b3 in ga_pdsyevd_
# #14  0x55555582ebf4 in dft_scaleig_
# #15  0x5555558109c2 in dft_main0d_
# #16  0x5555558056b8 in nwdft_
# #17  0x5555557803c5 in dft_energy_gradient_
# #18  0x555555586bf7 in task_gradient_doit_
# #19  0x555555588c38 in task_gradient_
# #20  0x5555556d4439 in driver_
# #21  0x555555589c02 in task_optimize_
# #22  0x555555573018 in task_
# #23  0x555555568186 in MAIN__
# #24  0x55555556880a in main
```
