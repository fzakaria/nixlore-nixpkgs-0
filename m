From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blasfeo: 0.1.4.2 -> 0.1.4.3, hpipm: 0.1.3-unstable-2025-07-25 -> 0.1.4, casadi: 3.7.2 -> 3.8.0
Date: Tue, 28 Jul 2026 11:28:16 +0000
Message-ID: <546606.c5103542465@nixpkgs.nixlore.dev>
In-Reply-To: <546606@nixpkgs.nixlore.dev>
References: <546606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546606#issuecomment-5103542465
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks casadi:
```cpp
[227/397] Building CXX object casadi/interfaces/hpipm/CMakeFiles/casadi_conic_hpipm.dir/hpipm_interface.cpp.o
FAILED: [code=1] casadi/interfaces/hpipm/CMakeFiles/casadi_conic_hpipm.dir/hpipm_interface.cpp.o 
/nix/store/adcz0m6qq2flmshdf0zz2xwjr5zbq1gr-gcc-wrapper-15.3.0/bin/g++ -DCASADI_DEFAULT_COMPILER_PLUGIN=shell -DCASADI_IS_RELEASE=1 -DCASADI_MAJOR_VERSION=3 -DCASADI_MINOR_VERSION=7 -DCASADI_PATCH_VERSION=2 -DCASADI_SNPRINTF=snprintf -DCASADI_VERSION=31 -DCASADI_WITH_THREAD -DCASADI_WITH_THREADSAFE_SYMBOLICS -DHAVE_MKSTEMPS -DUSE_CXX11 -DWITH_DEEPBIND -DWITH_DEPRECATED_FEATURES -DWITH_DL -D_SCL_SECURE_NO_WARNINGS -D_USE_MATH_DEFINES -Dcasadi_conic_hpipm_EXPORTS -I/build/source/. -I/build/source/build -I/build/source/build/casadi/interfaces/hpipm -I/build/source/build/casadi/core/runtime -I/build/source/casadi/core/../.. -I/build/source/build/casadi/core/../.. -fopenmp -DWITH_OPENMP -pthread -fPIC  -O3 -DNDEBUG -fPIC -MD -MT casadi/interfaces/hpipm/CMakeFiles/casadi_conic_hpipm.dir/hpipm_interface.cpp.o -MF casadi/interfaces/hpipm/CMakeFiles/casadi_conic_hpipm.dir/hpipm_interface.cpp.o.d -o casadi/interfaces/hpipm/CMakeFiles/casadi_conic_hpipm.dir/hpipm_interface.cpp.o -c /build/source/casadi/interfaces/hpipm/hpipm_interface.cpp
In file included from /build/source/casadi/interfaces/hpipm/hpipm_interface.hpp:69,
                 from /build/source/casadi/interfaces/hpipm/hpipm_interface.cpp:25:
/build/source/casadi/interfaces/hpipm/hpipm_runtime.hpp: In function 'int casadi::casadi_hpipm_solve(casadi_hpipm_data<T1>*, const double**, double**, casadi_int*, double*)':
/build/source/casadi/interfaces/hpipm/hpipm_runtime.hpp:392:59: error: cannot convert 'int*' to 'd_ocp_qp_dim*' [-Wtemplate-body]
  392 |       const_cast<int*>(p->ng), const_cast<int*>(p->nsbx), const_cast<int*>(p->nsbu), const_cast<int*>(p->nsg), &dim);
      |                                                           ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                           |
      |                                                           int*
In file included from /nix/store/qw5gwyr451b02gzpqln25dpfhbj5d0s6-hpipm-0.1.4/include/hpipm_d_ocp_qp_ipm.h:45,
                 from /build/source/casadi/interfaces/hpipm/hpipm_interface.hpp:61:
/nix/store/qw5gwyr451b02gzpqln25dpfhbj5d0s6-hpipm-0.1.4/include/hpipm_d_ocp_qp_dim.h:74:104: note: initializing argument 7 of 'void d_ocp_qp_dim_set_all(int*, int*, int*, int*, int*, int*, d_ocp_qp_dim*)'
   74 | void d_ocp_qp_dim_set_all(int *nx, int *nu, int *nbx, int *nbu, int *ng, int *ns, struct d_ocp_qp_dim *dim);
      |                                                                                   ~~~~~~~~~~~~~~~~~~~~~^~~
/build/source/casadi/interfaces/hpipm/hpipm_runtime.hpp: In instantiation of 'int casadi::casadi_hpipm_solve(casadi_hpipm_data<T1>*, const double**, double**, casadi_int*, double*) [with T1 = double; casadi_int = long long int]':
/build/source/casadi/interfaces/hpipm/hpipm_interface.cpp:719:23:   required from here
  719 |     casadi_hpipm_solve(&m->d, arg, res, iw, w);
      |     ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/casadi/interfaces/hpipm/hpipm_runtime.hpp:476:10: error: cannot convert 'double**' to 'int**'
  476 |       d->hlls, d->hlus, &qp);
      |       ~~~^~~~
      |          |
      |          double**
In file included from /nix/store/qw5gwyr451b02gzpqln25dpfhbj5d0s6-hpipm-0.1.4/include/hpipm_d_ocp_qp_ipm.h:46:
/nix/store/qw5gwyr451b02gzpqln25dpfhbj5d0s6-hpipm-0.1.4/include/hpipm_d_ocp_qp.h:90:321: note: initializing argument 24 of 'void d_ocp_qp_set_all(double**, double**, double**, double**, double**, double**, double**, double**, int**, double**, double**, int**, double**, double**, double**, double**, double**, double**, double**, double**, double**, double**, int**, int**, double**, double**, d_ocp_qp*)'
   90 | void d_ocp_qp_set_all(double **A, double **B, double **b, double **Q, double **S, double **R, double **q, double **r, int **idxbx, double **lbx, double **ubx, int **idxbu, double **lbu, double **ubu, double **C, double **D, double **lg, double **ug, double **Zl, double **Zu, double **zl, double **zu, int **idxs, int **idxs_rev, double **ls, double **us, struct d_ocp_qp *qp);
      |                                                                                                                                                                                                                                                                                                                           ~~~~~~^~~~~~~~
