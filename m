From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] magma: preserve sparse workspace and resource ownership
Date: Fri, 24 Jul 2026 02:02:52 +0000
Message-ID: <545092.patch.f1471b767606@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/f1471b76760624140adc1778df608bd763042e34
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retain checked workspaces across symbolic and numeric phases, release sparse conversion resources, and match dense descriptor dimensions to the operation.

Assisted-by: Codex
---
 pkgs/by-name/ma/magma/coo2csr-resources.patch | 133 +++++++
 pkgs/by-name/ma/magma/csr2csc-workspace.patch | 153 ++++++++
 .../by-name/ma/magma/csrgeam2-workspace.patch | 151 ++++++++
 pkgs/by-name/ma/magma/package.nix             |  15 +
 .../by-name/ma/magma/sparse-free-status.patch |  55 +++
 pkgs/by-name/ma/magma/spgemm-resources.patch  | 124 +++++++
 .../ma/magma/spmv-spmm-workspace.patch        | 239 +++++++++++++
 pkgs/by-name/ma/magma/tests/README.md         |  42 +++
 pkgs/by-name/ma/magma/tests/runtime.py        | 155 +++++++++
 .../ma/magma/tests/sparse-consumer.cpp        | 329 ++++++++++++++++++
 pkgs/by-name/ma/magma/tests/sparse.nix        |  44 +++
 pkgs/by-name/ma/magma/trsm-test-version.patch |  39 +++
 12 files changed, 1479 insertions(+)
 create mode 100644 pkgs/by-name/ma/magma/coo2csr-resources.patch
 create mode 100644 pkgs/by-name/ma/magma/csr2csc-workspace.patch
 create mode 100644 pkgs/by-name/ma/magma/csrgeam2-workspace.patch
 create mode 100644 pkgs/by-name/ma/magma/sparse-free-status.patch
 create mode 100644 pkgs/by-name/ma/magma/spgemm-resources.patch
 create mode 100644 pkgs/by-name/ma/magma/spmv-spmm-workspace.patch
 create mode 100644 pkgs/by-name/ma/magma/tests/README.md
 create mode 100644 pkgs/by-name/ma/magma/tests/runtime.py
 create mode 100644 pkgs/by-name/ma/magma/tests/sparse-consumer.cpp
 create mode 100644 pkgs/by-name/ma/magma/tests/sparse.nix
 create mode 100644 pkgs/by-name/ma/magma/trsm-test-version.patch

diff --git a/pkgs/by-name/ma/magma/coo2csr-resources.patch b/pkgs/by-name/ma/magma/coo2csr-resources.patch
new file mode 100644
index 000000000000..f7c6570f4c3e
--- /dev/null
+++ b/pkgs/by-name/ma/magma/coo2csr-resources.patch
@@ -0,0 +1,133 @@
+From d10a7ec141bd75029bd8a3b3e4517dcdf32072e2 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:27:41 -0700
+Subject: [PATCH] sparse: release COO conversion resources on every exit
+
+---
+ sparse/control/magma_zmconvert.cpp | 72 +++++++++++++++++++-----------
+ 1 file changed, 47 insertions(+), 25 deletions(-)
+
+diff --git a/sparse/control/magma_zmconvert.cpp b/sparse/control/magma_zmconvert.cpp
+index 6d991d8..b0f5d55 100644
+--- a/sparse/control/magma_zmconvert.cpp
++++ b/sparse/control/magma_zmconvert.cpp
+@@ -182,6 +182,14 @@ magma_zmconvert(
+ 
+     cusparseHandle_t cusparseHandle = 0;
+     cusparseMatDescr_t descr = 0;
++#if CUDA_VERSION >= 7000
++    void *coo_workspace = NULL;
++    magma_index_t *coo_rows = NULL, *coo_permutation = NULL;
++#endif
++#if CUDA_VERSION >= 12000
++    cusparseSpVecDescr_t coo_permuted_values = NULL;
++    cusparseDnVecDescr_t coo_values = NULL;
++#endif
+     
+     // make sure the target structure is empty
+     magma_zmfree( B, queue );
+@@ -1888,8 +1896,6 @@ magma_zmconvert(
+             // CUSPARSE context //
+ 
+             size_t pBufferSizeInBytes = 0;
+-            void *pBuffer = NULL;
+-            int *P = NULL;
+ 
+             CHECK_CUSPARSE( cusparseCreate( &cusparseHandle ));
+             CHECK_CUSPARSE( cusparseSetStream( cusparseHandle, queue->cuda_stream() ));
+@@ -1897,49 +1903,45 @@ magma_zmconvert(
+             // end CUSPARSE context //
+ 
+             CHECK( magma_zmalloc( &B->dval, B->nnz ));
+-            CHECK( magma_index_malloc( &B->drowidx, B->nnz ));
++            CHECK( magma_index_malloc( &coo_rows, B->nnz ));
+             CHECK( magma_index_malloc( &B->dcol, B->nnz ));
+             CHECK( magma_index_malloc( &B->drow, B->num_rows + 1 ));
+ 
+             magma_zcopyvector( A.nnz, A.dval, 1, B->dval, 1, queue );
+             magma_index_copyvector( A.nnz, A.dcol, 1, B->dcol, 1, queue );
+-            magma_index_copyvector( A.nnz, A.drowidx, 1, B->drowidx, 1, queue );
++            magma_index_copyvector( A.nnz, A.drowidx, 1, coo_rows, 1, queue );
+ 
+             // step 1: allocate buffer
+-            cusparseXcoosort_bufferSizeExt(cusparseHandle, m, n, nnz, B->drowidx, B->dcol, &pBufferSizeInBytes);
+-            CHECK( magma_malloc( &pBuffer, sizeof(char)* pBufferSizeInBytes ));
++            CHECK_CUSPARSE( cusparseXcoosort_bufferSizeExt(
++                cusparseHandle, m, n, nnz, coo_rows, B->dcol, &pBufferSizeInBytes ));
++            if (pBufferSizeInBytes > 0) {
++                CHECK( magma_malloc( &coo_workspace, pBufferSizeInBytes ));
++            }
+             // step 2: setup permutation vector P to identity
+-            CHECK( magma_index_malloc( &P, nnz ));
+-            cusparseCreateIdentityPermutation(cusparseHandle, nnz, P);
++            CHECK( magma_index_malloc( &coo_permutation, nnz ));
++            CHECK_CUSPARSE( cusparseCreateIdentityPermutation(cusparseHandle, nnz, coo_permutation) );
+ 
+             // step 3: sort COO format by Row
+-            cusparseXcoosortByRow(cusparseHandle, m, n, nnz, B->drowidx, B->dcol, P, pBuffer);
++            CHECK_CUSPARSE( cusparseXcoosortByRow(
++                cusparseHandle, m, n, nnz, coo_rows, B->dcol, coo_permutation, coo_workspace) );
+ 
+             // step 4: gather sorted cooVals
+ #if CUDA_VERSION >= 12000
+-            cusparseSpVecDescr_t vec_permutation;
+-            cusparseDnVecDescr_t vec_values;
+-            CHECK_CUSPARSE( cusparseCreateSpVec(&vec_permutation, A.nnz, A.nnz,
+-                                                P, B->dval,
++            CHECK_CUSPARSE( cusparseCreateSpVec(&coo_permuted_values, A.nnz, A.nnz,
++                                                coo_permutation, B->dval,
+                                                 CUSPARSE_INDEX_32I,
+                                                 CUSPARSE_INDEX_BASE_ZERO, CUDA_C_64F) );
+-            CHECK_CUSPARSE( cusparseCreateDnVec(&vec_values, A.nnz, A.dval, CUDA_C_64F) );
+-            CHECK_CUSPARSE( cusparseGather(cusparseHandle, vec_values, vec_permutation) );
+-            
+-            // destroy matrix/vector descriptors
+-            CHECK_CUSPARSE( cusparseDestroySpVec(vec_permutation) );
+-            CHECK_CUSPARSE( cusparseDestroyDnVec(vec_values) );
++            CHECK_CUSPARSE( cusparseCreateDnVec(&coo_values, A.nnz, A.dval, CUDA_C_64F) );
++            CHECK_CUSPARSE( cusparseGather(cusparseHandle, coo_values, coo_permuted_values) );
+ #else
+-            cusparseZgthr(cusparseHandle, nnz, A.dval, B->dval, P, CUSPARSE_INDEX_BASE_ZERO);
++            CHECK_CUSPARSE( cusparseZgthr(
++                cusparseHandle, nnz, A.dval, B->dval, coo_permutation, CUSPARSE_INDEX_BASE_ZERO) );
+ #endif
+ 
+             // conversion using CUSPARSE
+-            cusparseXcoo2csr( cusparseHandle, B->drowidx,
++            CHECK_CUSPARSE( cusparseXcoo2csr( cusparseHandle, coo_rows,
+                               A.nnz, A.num_rows, B->drow,
+-                              CUSPARSE_INDEX_BASE_ZERO );
+-            magma_free( B->drowidx );
+-            magma_free( pBuffer );
+-            magma_free( P );
++                              CUSPARSE_INDEX_BASE_ZERO ));
+ #else
+                 printf("error: conversion on GPU only supported for CUDA version >= 7.0.\n");
+ 
+@@ -1955,6 +1957,26 @@ magma_zmconvert(
+     }
+ 
+ cleanup:
++#if CUDA_VERSION >= 12000
++    if (coo_permuted_values != NULL) {
++        magma_int_t cleanup_info = cusparse2magma_error( cusparseDestroySpVec( coo_permuted_values ));
++        if (info == MAGMA_SUCCESS) info = cleanup_info;
++    }
++    if (coo_values != NULL) {
++        magma_int_t cleanup_info = cusparse2magma_error( cusparseDestroyDnVec( coo_values ));
++        if (info == MAGMA_SUCCESS) info = cleanup_info;
++    }
++#endif
++#if CUDA_VERSION >= 7000
++    // These are conversion scratch arrays, not part of the returned CSR matrix.
++    void *coo_allocations[] = { coo_workspace, coo_rows, coo_permutation };
++    for (void *allocation : coo_allocations) {
++        if (allocation != NULL) {
++            magma_int_t cleanup_info = magma_free( allocation );
++            if (info == MAGMA_SUCCESS) info = cleanup_info;
++        }
++    }
++#endif
+     cusparseDestroyMatDescr(descr);
+     cusparseDestroy(cusparseHandle);
+     descr = NULL;
diff --git a/pkgs/by-name/ma/magma/csr2csc-workspace.patch b/pkgs/by-name/ma/magma/csr2csc-workspace.patch
new file mode 100644
index 000000000000..7491c3a27c2f
--- /dev/null
+++ b/pkgs/by-name/ma/magma/csr2csc-workspace.patch
@@ -0,0 +1,153 @@
+From 1486f084c34cfe909ecd4433195e590b067724a8 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:27:41 -0700
+Subject: [PATCH] sparse: own CSR-to-CSC workspace and preserve conversion
+ failures
+
+---
+ sparse/blas/zilu.cpp                  | 18 +++----------
+ sparse/control/magma_zmconvert.cpp    | 19 +++-----------
+ sparse/control/magma_zmtranspose.cpp  | 19 +++-----------
+ sparse/control/magmasparse_internal.h | 38 +++++++++++++++++++++++++++
+ 4 files changed, 47 insertions(+), 47 deletions(-)
+
+diff --git a/sparse/blas/zilu.cpp b/sparse/blas/zilu.cpp
+index c3f5709..4c6bd81 100644
+--- a/sparse/blas/zilu.cpp
++++ b/sparse/blas/zilu.cpp
+@@ -91,21 +91,9 @@
+ #endif
+ 
+ #if CUDA_VERSION >= 11000
+-#define cusparseZcsr2csc(handle, cols, rows, nnz, dval, drow, dcol, prdval, prdcol, prdrow,     \
+-                         action, base)                                                          \
+-    {                                                                                           \
+-        size_t bufsize;                                                                         \
+-        void *buf;                                                                              \
+-        cusparseCsr2cscEx2_bufferSize(handle, cols, rows, nnz, dval, drow, dcol, prdval,        \
+-                                      prdcol, prdrow, CUDA_C_64F, action, base,                 \
+-                                      CUSPARSE_CSR2CSC_ALG1, &bufsize);                         \
+-        if (bufsize > 0)                                                                        \
+-           magma_malloc(&buf, bufsize);                                                         \
+-        cusparseCsr2cscEx2(handle, cols, rows, nnz, dval, drow, dcol, prdval, prdcol, prdrow,   \
+-                           CUDA_C_64F, action, base, CUSPARSE_CSR2CSC_ALG1, buf);               \
+-        if (bufsize > 0)                                                                        \
+-           magma_free(buf);                                                                     \
+-    }
++#define cusparseZcsr2csc(handle, cols, rows, nnz, dval, drow, dcol, prdval, prdcol, prdrow, action, base) \
++    CHECK( magma_csr2csc_ex2( handle, cols, rows, nnz, dval, drow, dcol, \
++                             prdval, prdrow, prdcol, CUDA_C_64F, action, base ))
+ #endif
+ 
+ // todo: info is passed from analysis; to change info with this linfo & remove linfo from here
+diff --git a/sparse/control/magma_zmconvert.cpp b/sparse/control/magma_zmconvert.cpp
+index 15e9a3d..6d991d8 100644
+--- a/sparse/control/magma_zmconvert.cpp
++++ b/sparse/control/magma_zmconvert.cpp
+@@ -19,23 +19,10 @@
+ #endif
+ 
+ 
+-// todo: check if we need buf later
+ #if CUDA_VERSION >= 11000
+-#define cusparseZcsr2csc(handle, m, n, nnz, valA, rowA, colA, valB, rowB, colB,                \
+-                         action, base)                                                         \
+-    {                                                                                          \
+-        size_t bufsize;                                                                        \
+-        void *buf;                                                                             \
+-        cusparseCsr2cscEx2_bufferSize(handle, m, n, nnz, valA, rowA, colA,                     \
+-                                      valB, colB, rowB, CUDA_C_64F, action, base,              \
+-                                      CUSPARSE_CSR2CSC_ALG1, &bufsize);                        \
+-        if (bufsize > 0)                                                                       \
+-           CHECK( magma_malloc(&buf, bufsize) );                                                        \
+-        cusparseCsr2cscEx2(handle, m, n, nnz, valA, rowA, colA, valB, colB, rowB,              \
+-                           CUDA_C_64F, action, base, CUSPARSE_CSR2CSC_ALG1, buf);              \
+-        if (bufsize > 0)                                                                       \
+-           magma_free(buf);                                                                    \
+-    }
++#define cusparseZcsr2csc(handle, m, n, nnz, valA, rowA, colA, valB, rowB, colB, action, base) \
++    CHECK( magma_csr2csc_ex2( handle, m, n, nnz, valA, rowA, colA, \
++                             valB, colB, rowB, CUDA_C_64F, action, base ))
+ #endif
+ 
+ 
+diff --git a/sparse/control/magma_zmtranspose.cpp b/sparse/control/magma_zmtranspose.cpp
+index 60b91f1..85c2272 100644
+--- a/sparse/control/magma_zmtranspose.cpp
++++ b/sparse/control/magma_zmtranspose.cpp
+@@ -19,23 +19,10 @@
+   #define hipblasDoubleComplex hipDoubleComplex
+ #endif
+ 
+-// todo: check if we need buf later
+ #if CUDA_VERSION >= 11000
+-#define cusparseZcsr2csc(handle, m, n, nnz, valA, rowA, colA, valB, colB, rowB,                \
+-                         action, base)                                                         \
+-    {                                                                                          \
+-        size_t bufsize;                                                                        \
+-        void *buf;                                                                             \
+-        cusparseCsr2cscEx2_bufferSize(handle, m, n, nnz, valA, rowA, colA,                     \
+-                                      valB, rowB, colB, CUDA_C_64F, action, base,              \
+-                                      CUSPARSE_CSR2CSC_ALG1, &bufsize);                        \
+-        if (bufsize > 0)                                                                       \
+-           CHECK( magma_malloc(&buf, bufsize) );                                               \
+-        cusparseCsr2cscEx2(handle, m, n, nnz, valA, rowA, colA, valB, rowB, colB,              \
+-                           CUDA_C_64F, action, base, CUSPARSE_CSR2CSC_ALG1, buf);              \
+-        if (bufsize > 0)                                                                       \
+-           magma_free(buf);                                                                    \
+-    }
++#define cusparseZcsr2csc(handle, m, n, nnz, valA, rowA, colA, valB, rowB, colB, action, base) \
++    CHECK( magma_csr2csc_ex2( handle, m, n, nnz, valA, rowA, colA, \
++                             valB, colB, rowB, CUDA_C_64F, action, base ))
+ #endif
+ 
+ /**
+diff --git a/sparse/control/magmasparse_internal.h b/sparse/control/magmasparse_internal.h
+index 9de6351..d6d4aee 100644
+--- a/sparse/control/magmasparse_internal.h
++++ b/sparse/control/magmasparse_internal.h
+@@ -74,6 +74,44 @@ magma_int_t cusparse2magma_error( cusparseStatus_t status );
+     } while(0)
+ 
+ 
++#if defined(MAGMA_HAVE_CUDA) && CUDA_VERSION >= 11000
++// Own the workspace for legacy CSR-to-CSC callers. The generic API takes
++// the CSC column pointers before its row indices, unlike the legacy API.
++static inline magma_int_t
++magma_csr2csc_ex2(
++    cusparseHandle_t handle, int m, int n, int nnz,
++    const void *csrval, const int *csrrow, const int *csrcol,
++    void *cscval, int *csccol, int *cscrow,
++    cudaDataType value_type, cusparseAction_t action, cusparseIndexBase_t base )
++{
++    magma_int_t info = MAGMA_SUCCESS;
++    size_t workspace_size = 0;
++    void *workspace = NULL;
++
++    CHECK_CUSPARSE( cusparseCsr2cscEx2_bufferSize(
++        handle, m, n, nnz, csrval, csrrow, csrcol,
++        cscval, csccol, cscrow, value_type, action, base,
++        CUSPARSE_CSR2CSC_ALG1, &workspace_size ));
++    if (workspace_size > 0) {
++        CHECK( magma_malloc( &workspace, workspace_size ));
++    }
++    CHECK_CUSPARSE( cusparseCsr2cscEx2(
++        handle, m, n, nnz, csrval, csrrow, csrcol,
++        cscval, csccol, cscrow, value_type, action, base,
++        CUSPARSE_CSR2CSC_ALG1, workspace ));
++
++cleanup:
++    if (workspace != NULL) {
++        magma_int_t cleanup_info = magma_free( workspace );
++        if (info == MAGMA_SUCCESS) {
++            info = cleanup_info;
++        }
++    }
++    return info;
++}
++#endif
++
++
+ #ifdef __cplusplus
+ } // extern C
+ #endif
diff --git a/pkgs/by-name/ma/magma/csrgeam2-workspace.patch b/pkgs/by-name/ma/magma/csrgeam2-workspace.patch
new file mode 100644
index 000000000000..f43e8602e861
--- /dev/null
+++ b/pkgs/by-name/ma/magma/csrgeam2-workspace.patch
@@ -0,0 +1,151 @@
+From 5a7c1a010a8a1397643a5155d9c1f37f3895b0f5 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:27:40 -0700
+Subject: [PATCH] sparse: retain checked CSR addition workspace through numeric
+ computation
+
+---
+ sparse/blas/magma_zcuspaxpy.cpp | 93 ++++++++++++++-------------------
+ 1 file changed, 38 insertions(+), 55 deletions(-)
+
+diff --git a/sparse/blas/magma_zcuspaxpy.cpp b/sparse/blas/magma_zcuspaxpy.cpp
+index 72035ae..4b56106 100644
+--- a/sparse/blas/magma_zcuspaxpy.cpp
++++ b/sparse/blas/magma_zcuspaxpy.cpp
+@@ -14,47 +14,6 @@
+ #define RTOLERANCE     lapackf77_dlamch( "E" )
+ #define ATOLERANCE     lapackf77_dlamch( "E" )
+ 
+-// todo: alpha and beta passed, dvalA, dvalB, valC, colC; buf passed to next
+-#if CUDA_VERSION >= 11000
+-#define cusparseXcsrgeamNnz(handle, m, n, descrA, nnzA, drowA, dcolA,                           \
+-                            descrB, nnzB, drowB, dcolB, descrC, rowC, nnzTotal )                \
+-    {                                                                                           \
+-        size_t bufsize;                                                                         \
+-        void *buf;                                                                              \
+-        cuDoubleComplex alpha = MAGMA_Z_ONE, beta = MAGMA_Z_ZERO;                               \
+-        cusparseSetPointerMode(handle, CUSPARSE_POINTER_MODE_HOST);                             \
+-        cusparseZcsrgeam2_bufferSizeExt(handle, m, n, &alpha,                                   \
+-                                        descrA, nnzA, NULL, drowA, dcolA,                       \
+-                                        &beta,                                                  \
+-                                        descrB, nnzB, NULL, drowB, dcolB,                       \
+-                                        descrC, NULL, rowC, NULL, &bufsize);                    \
+-        if (bufsize > 0)                                                                        \
+-           magma_malloc(&buf, bufsize);                                                         \
+-        cusparseXcsrgeam2Nnz(handle, m, n,                                                      \
+-                             descrA, nnzA, drowA, dcolA,                                        \
+-                             descrB, nnzB, drowB, dcolB,                                        \
+-                             descrC, rowC, nnzTotal, buf);                                      \
+-        if (bufsize > 0)                                                                        \
+-           magma_free(buf);                                                                     \
+-    }
+-#endif
+-
+-// todo: buf is passed from above
+-#if CUDA_VERSION >= 11000
+-#define cusparseZcsrgeam(handle, m, n, alpha, descrA, nnzA, dvalA, drowA, dcolA, beta,          \
+-                         descrB, nnzB, dvalB, drowB, dcolB, descrC, dvalC, drowC, dcolC )       \
+-    {                                                                                           \
+-        void *buf;                                                                              \
+-        printf("cusparseZcsrgeam bufsize = %d\n", 0);\
+-        cusparseZcsrgeam2(handle, m, n, alpha,                                                  \
+-                          descrA, nnzA, dvalA, drowA, dcolA,                                    \
+-                          beta,                                                                 \
+-                          descrB, nnzB, dvalB, drowB, dcolB,                                    \
+-                          descrC, dvalC, drowC, dcolC,                                          \
+-                          buf);                                                                 \
+-    }
+-#endif
+-
+ /**
+     Purpose
+     -------
+@@ -107,8 +66,8 @@ magma_zcuspaxpy(
+     magma_z_matrix C={Magma_CSR};
+     C.num_rows = A.num_rows;
+     C.num_cols = A.num_cols;
+-    C.storage_type = A.storage_type;
+     C.memory_location = A.memory_location;
++    C.ownership = MagmaTrue;
+     C.val = NULL;
+     C.col = NULL;
+     C.row = NULL;
+@@ -123,6 +82,8 @@ magma_zcuspaxpy(
+    
+     magma_index_t base_t, nnz_t, baseC;
+     
++    void *workspace = NULL;
++    size_t workspace_size = 0;
+     cusparseHandle_t handle=NULL;
+     cusparseMatDescr_t descrA=NULL;
+     cusparseMatDescr_t descrB=NULL;
+@@ -153,10 +114,27 @@ magma_zcuspaxpy(
+         magma_index_t *nnzTotalDevHostPtr = (magma_index_t*) &C.nnz;
+         CHECK_CUSPARSE( cusparseSetPointerMode( handle, CUSPARSE_POINTER_MODE_HOST ));
+         CHECK( magma_index_malloc( &C.drow, (A.num_rows + 1) ));
+-        cusparseXcsrgeamNnz( handle, A.num_rows, A.num_cols,
+-                             descrA, A.nnz, A.drow, A.dcol,
+-                             descrB, B.nnz, B.drow, B.dcol,
+-                             descrC, C.row, nnzTotalDevHostPtr );
++        #if CUDA_VERSION >= 11000
++        CHECK_CUSPARSE( cusparseZcsrgeam2_bufferSizeExt(
++            handle, A.num_rows, A.num_cols, alpha,
++            descrA, A.nnz, A.dval, A.drow, A.dcol, beta,
++            descrB, B.nnz, B.dval, B.drow, B.dcol,
++            descrC, C.dval, C.drow, C.dcol, &workspace_size ));
++        if (workspace_size > 0) {
++            CHECK( magma_malloc( &workspace, workspace_size ));
++        }
++        CHECK_CUSPARSE( cusparseXcsrgeam2Nnz(
++            handle, A.num_rows, A.num_cols,
++            descrA, A.nnz, A.drow, A.dcol,
++            descrB, B.nnz, B.drow, B.dcol,
++            descrC, C.drow, nnzTotalDevHostPtr, workspace ));
++        #else
++        CHECK_CUSPARSE( cusparseXcsrgeamNnz(
++            handle, A.num_rows, A.num_cols,
++            descrA, A.nnz, A.drow, A.dcol,
++            descrB, B.nnz, B.drow, B.dcol,
++            descrC, C.drow, nnzTotalDevHostPtr ));
++        #endif
+ 
+         if (NULL != nnzTotalDevHostPtr) {
+             C.nnz = *nnzTotalDevHostPtr;
+@@ -180,16 +158,18 @@ magma_zcuspaxpy(
+                           (const hipDoubleComplex*)B.dval, B.drow, B.dcol,
+                           descrC,
+                           (hipDoubleComplex*)C.dval, C.drow, C.dcol );
++        #elif CUDA_VERSION >= 11000
++        CHECK_CUSPARSE( cusparseZcsrgeam2(
++            handle, A.num_rows, A.num_cols, alpha,
++            descrA, A.nnz, A.dval, A.drow, A.dcol, beta,
++            descrB, B.nnz, B.dval, B.drow, B.dcol,
++            descrC, C.dval, C.drow, C.dcol, workspace ));
+         #else
+-        cusparseZcsrgeam( handle, A.num_rows, A.num_cols,
+-                          alpha,
+-                          descrA, A.nnz,
+-                          A.dval, A.drow, A.dcol,
+-                          beta,
+-                          descrB, B.nnz,
+-                          B.dval, B.drow, B.dcol,
+-                          descrC,
+-                          C.dval, C.drow, C.dcol );
++        CHECK_CUSPARSE( cusparseZcsrgeam(
++            handle, A.num_rows, A.num_cols, alpha,
++            descrA, A.nnz, A.dval, A.drow, A.dcol, beta,
++            descrB, B.nnz, B.dval, B.drow, B.dcol,
++            descrC, C.dval, C.drow, C.dcol ));
+         #endif
+ 
+         // end CUSPARSE context //
+@@ -201,6 +181,9 @@ magma_zcuspaxpy(
+     }
+     
+ cleanup:
++    if (workspace != NULL) {
++        magma_free( workspace );
++    }
+     cusparseDestroyMatDescr( descrA );
+     cusparseDestroyMatDescr( descrB );
+     cusparseDestroyMatDescr( descrC );
diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index cda1b79d8562..82f6be6bbb7a 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -132,6 +132,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
+    ./sparse-free-status.patch
+    ./trsm-test-version.patch
     (fetchpatch {
       # [PATCH] Drop CMP0037 to fix cmake 4.0 build error
       name = "drop-cmp0037-old.patch";
@@ -142,6 +144,15 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals cudaSupport [
     # Export the public CUDA component interfaces, not build-only include paths.
     ./cuda-pkg-config.patch
+    # Reuse checked cuSPARSE workspace across symbolic and numeric addition.
+    ./csrgeam2-workspace.patch
+    ./spgemm-resources.patch
+    # Share checked workspace ownership for sparse conversion and transpose.
+    ./csr2csc-workspace.patch
+    # Release conversion scratch arrays and propagate cuSPARSE failures.
+    ./coo2csr-resources.patch
+    # Match dense descriptors to op(A) and release checked temporary resources.
+    ./spmv-spmm-workspace.patch
     # Fixes:
     # error: 'struct cudaDeviceProp' has no member named 'clockRate'
     # Context: https://github.com/icl-utk-edu/magma/issues/61
@@ -415,6 +426,10 @@ stdenv.mkDerivation (finalAttrs: {
     };
     tests =
       lib.optionalAttrs cudaSupport {
+        sparse = callPackage ./tests/sparse.nix {
+          inherit stdenv;
+          magma = finalAttrs.finalPackage;
+        };
         pkg-config = callPackage ./pkg-config-test.nix {
           inherit stdenv;
           magma = finalAttrs.finalPackage;
diff --git a/pkgs/by-name/ma/magma/sparse-free-status.patch b/pkgs/by-name/ma/magma/sparse-free-status.patch
new file mode 100644
index 000000000000..11ff6fc6d935
--- /dev/null
+++ b/pkgs/by-name/ma/magma/sparse-free-status.patch
@@ -0,0 +1,55 @@
+From d87e10949bd259eec56374af783d0459cef1cb5f Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:27:40 -0700
+Subject: [PATCH] sparse: release COO storage and report cleanup status
+
+---
+ sparse/control/magma_zfree.cpp | 13 ++++++++-----
+ 1 file changed, 8 insertions(+), 5 deletions(-)
+
+diff --git a/sparse/control/magma_zfree.cpp b/sparse/control/magma_zfree.cpp
+index 47a8c90..14cf211 100644
+--- a/sparse/control/magma_zfree.cpp
++++ b/sparse/control/magma_zfree.cpp
+@@ -132,11 +132,13 @@ magma_zmfree(
+             A->num_cols = 0;
+             A->nnz = 0; A->true_nnz = 0;
+         }
+-        if (  A->storage_type == Magma_CSRCOO ) {
++        if ( A->storage_type == Magma_CSRCOO || A->storage_type == Magma_COO ) {
+             if (A->ownership) {
+                 magma_free_cpu( A->val );
+                 magma_free_cpu( A->col );
+-                magma_free_cpu( A->row );
++                if (A->storage_type == Magma_CSRCOO) {
++                    magma_free_cpu( A->row );
++                }
+                 magma_free_cpu( A->rowidx );
+             }
+             A->num_rows = 0;
+@@ -188,7 +190,7 @@ magma_zmfree(
+         A->dcalibrator = NULL;
+     }
+ 
+-    if ( A->memory_location == Magma_DEV ) {
++    else if ( A->memory_location == Magma_DEV ) {
+ 	magma_queue_sync( queue );
+         if (A->storage_type == Magma_ELL || A->storage_type == Magma_ELLPACKT) {
+             if (A->ownership) {
+@@ -351,13 +353,14 @@ magma_zmfree(
+             A->num_cols = 0;
+             A->nnz = 0; A->true_nnz = 0;
+         }
+-        if (  A->storage_type == Magma_CSRCOO ) {
++        if ( A->storage_type == Magma_CSRCOO || A->storage_type == Magma_COO ) {
+             if (A->ownership) {
+                 if ( magma_free( A->dval ) != MAGMA_SUCCESS ) {
+                     printf("Memory Free Error.\n");
+                     return MAGMA_ERR_INVALID_PTR; 
+                 }
+-                if ( magma_free( A->drow ) != MAGMA_SUCCESS ) {
++                if ( A->storage_type == Magma_CSRCOO &&
++                     magma_free( A->drow ) != MAGMA_SUCCESS ) {
+                     printf("Memory Free Error.\n");
+                     return MAGMA_ERR_INVALID_PTR; 
+                 }
diff --git a/pkgs/by-name/ma/magma/spgemm-resources.patch b/pkgs/by-name/ma/magma/spgemm-resources.patch
new file mode 100644
index 000000000000..1310c6deb979
--- /dev/null
+++ b/pkgs/by-name/ma/magma/spgemm-resources.patch
@@ -0,0 +1,124 @@
+From a64f6804b1421c14ba2f67aebbe985e752618d02 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:27:41 -0700
+Subject: [PATCH] sparse: release SpGEMM descriptors and buffers on every exit
+
+---
+ sparse/blas/magma_zcuspmm.cpp | 51 ++++++++++++++++++++++-------------
+ 1 file changed, 33 insertions(+), 18 deletions(-)
+
+diff --git a/sparse/blas/magma_zcuspmm.cpp b/sparse/blas/magma_zcuspmm.cpp
+index 12158bc..ef8b445 100644
+--- a/sparse/blas/magma_zcuspmm.cpp
++++ b/sparse/blas/magma_zcuspmm.cpp
+@@ -108,8 +108,8 @@ magma_zcuspmm(
+     magma_z_matrix C={Magma_CSR};
+     C.num_rows = A.num_rows;
+     C.num_cols = B.num_cols;
+-    C.storage_type = A.storage_type;
+     C.memory_location = A.memory_location;
++    C.ownership = MagmaTrue;
+     C.fill_mode = MagmaFull;
+     
+     C.val = NULL;
+@@ -218,7 +218,8 @@ cleanup:
+     magma_index_t base_t, nnz_t, baseC;
+ 
+     cusparseHandle_t handle=NULL;
+-    cusparseSpMatDescr_t descrA, descrB, descrC;
++    cusparseSpMatDescr_t descrA=NULL, descrB=NULL, descrC=NULL;
++    cusparseSpGEMMDescr_t spgemmDesc=NULL;
+     void*  dBuffer1    = NULL, *dBuffer2   = NULL;
+     size_t bufferSize1 = 0,    bufferSize2 = 0;
+     
+@@ -250,33 +251,36 @@ cleanup:
+                                           CUSPARSE_INDEX_BASE_ZERO, CUDA_C_64F) );
+ 
+         // SpGEMM Computation
+-        cusparseSpGEMMDescr_t spgemmDesc;
+         CHECK_CUSPARSE( cusparseSpGEMM_createDescr(&spgemmDesc) );
+ 
+         // ask bufferSize1 bytes for external memory
+-        cuDoubleComplex alpha = MAGMA_Z_ONE, *beta = NULL; 
++        cuDoubleComplex alpha = MAGMA_Z_ONE, beta = MAGMA_Z_ZERO; 
+         CHECK_CUSPARSE( cusparseSpGEMM_workEstimation(handle, opA, opB,
+-                                                      &alpha, descrA, descrB, beta, descrC,
++                                                      &alpha, descrA, descrB, &beta, descrC,
+                                                       CUDA_C_64F, CUSPARSE_SPGEMM_DEFAULT,
+                                                       spgemmDesc, &bufferSize1, NULL) );
+-        CHECK( cudaMalloc((void**) &dBuffer1, bufferSize1) );
++        if (bufferSize1 > 0) {
++            CHECK( magma_malloc( &dBuffer1, bufferSize1 ));
++        }
+ 
+         // inspect the matrices A and B to understand the memory requirement for the next step
+         CHECK_CUSPARSE( cusparseSpGEMM_workEstimation(handle, opA, opB,
+-                                                      &alpha, descrA, descrB, beta, descrC,
++                                                      &alpha, descrA, descrB, &beta, descrC,
+                                                       CUDA_C_64F, CUSPARSE_SPGEMM_DEFAULT,
+                                                       spgemmDesc, &bufferSize1, dBuffer1) );
+ 
+         // ask bufferSize2 bytes for external memory
+         CHECK_CUSPARSE( cusparseSpGEMM_compute(handle, opA, opB,
+-                                               &alpha, descrA, descrB, beta, descrC,
++                                               &alpha, descrA, descrB, &beta, descrC,
+                                                CUDA_C_64F, CUSPARSE_SPGEMM_DEFAULT,
+                                                spgemmDesc, &bufferSize2, NULL) );
+-        CHECK( cudaMalloc((void**) &dBuffer2, bufferSize2) );
++        if (bufferSize2 > 0) {
++            CHECK( magma_malloc( &dBuffer2, bufferSize2 ));
++        }
+ 
+         // compute the intermediate product of A * B
+         CHECK_CUSPARSE( cusparseSpGEMM_compute(handle, opA, opB,
+-                                               &alpha, descrA, descrB, beta, descrC,
++                                               &alpha, descrA, descrB, &beta, descrC,
+                                                CUDA_C_64F, CUSPARSE_SPGEMM_DEFAULT,
+                                                spgemmDesc, &bufferSize2, dBuffer2) );
+ 
+@@ -297,26 +301,37 @@ cleanup:
+ 
+         // copy the final products to the matrix C
+         CHECK_CUSPARSE( cusparseSpGEMM_copy(handle, opA, opB,
+-                                            &alpha, descrA, descrB, beta, descrC,
++                                            &alpha, descrA, descrB, &beta, descrC,
+                                             CUDA_C_64F, CUSPARSE_SPGEMM_DEFAULT, spgemmDesc) );
+ 
+         // end CUSPARSE context
+         magma_queue_sync( queue );
+         CHECK( magma_zmtransfer( C, AB, Magma_DEV, Magma_DEV, queue ));
+ 
+-        // destroy matrix/vector descriptors
+-        CHECK_CUSPARSE( cusparseSpGEMM_destroyDescr(spgemmDesc) );
+     }
+     else {
+         info = MAGMA_ERR_NOT_SUPPORTED;
+     }
+ 
+ cleanup:
+-    CHECK_CUSPARSE( cusparseDestroySpMat(descrA) );
+-    CHECK_CUSPARSE( cusparseDestroySpMat(descrB) );
+-    CHECK_CUSPARSE( cusparseDestroySpMat(descrC) );
+-    cusparseDestroy( handle );
+-    magma_zmfree( &C, queue );
++    // Cleanup must run once, including after partial initialization, and
++    // preserve the first failure instead of jumping back to this label.
++    auto record_error = [&info](magma_int_t status) {
++        if (info == MAGMA_SUCCESS) info = status;
++    };
++    if (spgemmDesc != NULL)
++        record_error( cusparse2magma_error(cusparseSpGEMM_destroyDescr(spgemmDesc)) );
++    if (descrA != NULL)
++        record_error( cusparse2magma_error(cusparseDestroySpMat(descrA)) );
++    if (descrB != NULL)
++        record_error( cusparse2magma_error(cusparseDestroySpMat(descrB)) );
++    if (descrC != NULL)
++        record_error( cusparse2magma_error(cusparseDestroySpMat(descrC)) );
++    if (dBuffer1 != NULL) record_error( magma_free(dBuffer1) );
++    if (dBuffer2 != NULL) record_error( magma_free(dBuffer2) );
++    if (handle != NULL)
++        record_error( cusparse2magma_error(cusparseDestroy(handle)) );
++    record_error( magma_zmfree(&C, queue) );
+     return info;
+     //============================================================================
+ #endif
diff --git a/pkgs/by-name/ma/magma/spmv-spmm-workspace.patch b/pkgs/by-name/ma/magma/spmv-spmm-workspace.patch
new file mode 100644
index 000000000000..71988fb578cf
--- /dev/null
+++ b/pkgs/by-name/ma/magma/spmv-spmm-workspace.patch
@@ -0,0 +1,239 @@
+From d111ea0355ba7d6f9681f59f100a19c933ac5f17 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:27:41 -0700
+Subject: [PATCH] sparse: size dense descriptors for op(A) and own multiply
+ workspace
+
+---
+ sparse/blas/magma_z_blaswrapper.cpp | 191 +++++++++++++++-------------
+ 1 file changed, 102 insertions(+), 89 deletions(-)
+
+diff --git a/sparse/blas/magma_z_blaswrapper.cpp b/sparse/blas/magma_z_blaswrapper.cpp
+index 1e3d3d8..b1e6131 100644
+--- a/sparse/blas/magma_z_blaswrapper.cpp
++++ b/sparse/blas/magma_z_blaswrapper.cpp
+@@ -28,71 +28,99 @@
+   #define CUSPARSE_CSRMM_ALG1 CUSPARSE_SPMM_CSR_ALG1
+ #endif
+ 
+-#if CUDA_VERSION >= 11000 
+-// todo: destroy descriptor and see if the original code descriptors have to be changed 
+-#define cusparseZcsrmv(handle, op, rows, cols, nnz, alpha, descr, dval, drow, dcol, x, beta, y) \
+-    {                                                                                           \
+-        cusparseSpMatDescr_t descrA=NULL;                                                       \
+-        cusparseDnVecDescr_t descrX=NULL, descrY=NULL;                                          \
+-        cusparseCreateCsr(&descrA, rows, cols, nnz,                                             \
+-                          (void *)drow, (void *)dcol, (void *)dval,                             \
+-                          CUSPARSE_INDEX_32I, CUSPARSE_INDEX_32I,                               \
+-                          CUSPARSE_INDEX_BASE_ZERO, CUDA_C_64F);                                \
+-        cusparseCreateDnVec(&descrX, cols, x, CUDA_C_64F);                                      \
+-        cusparseCreateDnVec(&descrY, rows, y, CUDA_C_64F);                                      \
+-                                                                                                \
+-        size_t bufsize;                                                                         \
+-        void *buf;                                                                              \
+-        cusparseSpMV_bufferSize(handle, op,                                                     \
+-                                (void *)alpha, descrA, descrX, (void *)beta,                    \
+-                                descrY, CUDA_C_64F, CUSPARSE_CSRMV_ALG1, &bufsize);             \
+-        if (bufsize > 0)                                                                        \
+-           magma_malloc(&buf, bufsize);                                                         \
+-        cusparseSpMV( handle, op,                                                               \
+-                      (void *)alpha, descrA, descrX, (void *)beta,                              \
+-                      descrY, CUDA_C_64F, CUSPARSE_CSRMV_ALG1, buf);                            \
+-        if (bufsize > 0)                                                                        \
+-           magma_free(buf);                                                                     \
+-        cusparseDestroySpMat(descrA);                                                           \
+-        cusparseDestroyDnVec(descrX);                                                           \
+-        cusparseDestroyDnVec(descrY);                                                           \
++#if CUDA_VERSION >= 11000
++// Dense descriptor dimensions follow op(A), not the CSR storage dimensions.
++// Keep descriptors and temporary storage local so every failure releases them.
++static magma_int_t
++magma_zcsrmv_generic(
++    cusparseHandle_t handle, cusparseOperation_t op,
++    int rows, int cols, int nnz, const void *alpha,
++    void *dval, int *drow, int *dcol, void *x, const void *beta, void *y )
++{
++    magma_int_t info = MAGMA_SUCCESS;
++    cusparseSpMatDescr_t descrA = NULL;
++    cusparseDnVecDescr_t descrX = NULL, descrY = NULL;
++    size_t bufsize = 0;
++    void *buf = NULL;
++    int xrows = (op == CUSPARSE_OPERATION_NON_TRANSPOSE ? cols : rows);
++    int yrows = (op == CUSPARSE_OPERATION_NON_TRANSPOSE ? rows : cols);
++
++    CHECK_CUSPARSE( cusparseCreateCsr(
++        &descrA, rows, cols, nnz, drow, dcol, dval,
++        CUSPARSE_INDEX_32I, CUSPARSE_INDEX_32I,
++        CUSPARSE_INDEX_BASE_ZERO, CUDA_C_64F ));
++    CHECK_CUSPARSE( cusparseCreateDnVec( &descrX, xrows, x, CUDA_C_64F ));
++    CHECK_CUSPARSE( cusparseCreateDnVec( &descrY, yrows, y, CUDA_C_64F ));
++    CHECK_CUSPARSE( cusparseSpMV_bufferSize(
++        handle, op, alpha, descrA, descrX, beta, descrY,
++        CUDA_C_64F, CUSPARSE_CSRMV_ALG1, &bufsize ));
++    if (bufsize > 0) {
++        CHECK( magma_malloc( &buf, bufsize ));
+     }
++    CHECK_CUSPARSE( cusparseSpMV(
++        handle, op, alpha, descrA, descrX, beta, descrY,
++        CUDA_C_64F, CUSPARSE_CSRMV_ALG1, buf ));
++
++cleanup:
++    if (buf != NULL) magma_free( buf );
++    if (descrY != NULL) cusparseDestroyDnVec( descrY );
++    if (descrX != NULL) cusparseDestroyDnVec( descrX );
++    if (descrA != NULL) cusparseDestroySpMat( descrA );
++    return info;
++}
++
++static magma_int_t
++magma_zcsrmm_generic(
++    cusparseHandle_t handle, cusparseOperation_t op,
++    int rows, int num_vecs, int cols, int nnz, const void *alpha,
++    void *dval, int *drow, int *dcol, void *x, int ldx,
++    const void *beta, void *y, int ldy )
++{
++    magma_int_t info = MAGMA_SUCCESS;
++    cusparseSpMatDescr_t descrA = NULL;
++    cusparseDnMatDescr_t descrX = NULL, descrY = NULL;
++    size_t bufsize = 0;
++    void *buf = NULL;
++    int xrows = (op == CUSPARSE_OPERATION_NON_TRANSPOSE ? cols : rows);
++    int yrows = (op == CUSPARSE_OPERATION_NON_TRANSPOSE ? rows : cols);
++
++    CHECK_CUSPARSE( cusparseCreateCsr(
++        &descrA, rows, cols, nnz, drow, dcol, dval,
++        CUSPARSE_INDEX_32I, CUSPARSE_INDEX_32I,
++        CUSPARSE_INDEX_BASE_ZERO, CUDA_C_64F ));
++    CHECK_CUSPARSE( cusparseCreateDnMat(
++        &descrX, xrows, num_vecs, ldx, x, CUDA_C_64F, CUSPARSE_ORDER_COL ));
++    CHECK_CUSPARSE( cusparseCreateDnMat(
++        &descrY, yrows, num_vecs, ldy, y, CUDA_C_64F, CUSPARSE_ORDER_COL ));
++    CHECK_CUSPARSE( cusparseSpMM_bufferSize(
++        handle, op, CUSPARSE_OPERATION_NON_TRANSPOSE,
++        alpha, descrA, descrX, beta, descrY, CUDA_C_64F,
++        CUSPARSE_CSRMM_ALG1, &bufsize ));
++    if (bufsize > 0) {
++        CHECK( magma_malloc( &buf, bufsize ));
++    }
++    CHECK_CUSPARSE( cusparseSpMM(
++        handle, op, CUSPARSE_OPERATION_NON_TRANSPOSE,
++        alpha, descrA, descrX, beta, descrY, CUDA_C_64F,
++        CUSPARSE_CSRMM_ALG1, buf ));
++
++cleanup:
++    if (buf != NULL) magma_free( buf );
++    if (descrY != NULL) cusparseDestroyDnMat( descrY );
++    if (descrX != NULL) cusparseDestroyDnMat( descrX );
++    if (descrA != NULL) cusparseDestroySpMat( descrA );
++    return info;
++}
++
++#define cusparseZcsrmv(handle, op, rows, cols, nnz, alpha, descr, dval, drow, dcol, x, beta, y) \
++    CHECK( magma_zcsrmv_generic( handle, op, rows, cols, nnz, alpha, dval, drow, dcol, x, beta, y ))
++#define cusparseZcsrmm(handle, op, rows, num_vecs, cols, nnz, alpha, descr, dval, drow, dcol, x, ldx, beta, y, ldy) \
++    CHECK( magma_zcsrmm_generic( handle, op, rows, num_vecs, cols, nnz, alpha, dval, drow, dcol, x, ldx, beta, y, ldy ))
+ #else
+ #define cusparseZcsrmv(handle, op, rows, cols, nnz, alpha, descr, dval, drow, dcol, x, beta, y) \
+     CHECK_CUSPARSE(cusparseZcsrmv(handle,op,rows,cols,nnz,alpha,descr,dval,drow,dcol,x,beta,y))
+ #endif
+ 
+-#if CUDA_VERSION >= 11000
+-#define cusparseZcsrmm(handle, op, rows, num_vecs, cols, nnz, alpha, descr, dval, drow, dcol,   \
+-                       x, ldx, beta, y, ldy)                                                    \
+-    {                                                                                           \
+-        cusparseSpMatDescr_t descrA=NULL;                                                       \
+-        cusparseDnMatDescr_t descrX=NULL, descrY=NULL;                                          \
+-        cusparseCreateCsr(&descrA, rows, cols, nnz,                                             \
+-                          (void *)drow, (void *)dcol, (void *)dval,                             \
+-                          CUSPARSE_INDEX_32I, CUSPARSE_INDEX_32I,                               \
+-                          CUSPARSE_INDEX_BASE_ZERO, CUDA_C_64F);                                \
+-        cusparseCreateDnMat(&descrX, cols, num_vecs, ldx, x, CUDA_C_64F, CUSPARSE_ORDER_COL);   \
+-        cusparseCreateDnMat(&descrY, cols, num_vecs, ldy, y, CUDA_C_64F, CUSPARSE_ORDER_COL);   \
+-                                                                                                \
+-        size_t bufsize;                                                                         \
+-        void *buf;                                                                              \
+-        cusparseSpMM_bufferSize(handle, op, CUSPARSE_OPERATION_NON_TRANSPOSE,                   \
+-                                (void *)alpha, descrA, descrX, beta, descrY, CUDA_C_64F,        \
+-                                CUSPARSE_CSRMM_ALG1, &bufsize);                                 \
+-        if (bufsize > 0)                                                                        \
+-           magma_malloc(&buf, bufsize);                                                         \
+-        cusparseSpMM(handle, op, CUSPARSE_OPERATION_NON_TRANSPOSE,                              \
+-                     (void *)alpha, descrA, descrX, beta, descrY, CUDA_C_64F,                   \
+-                     CUSPARSE_CSRMM_ALG1, buf);                                                 \
+-        if (bufsize > 0)                                                                        \
+-           magma_free(buf);                                                                     \
+-        cusparseDestroySpMat(descrA);                                                           \
+-        cusparseDestroyDnMat(descrX);                                                           \
+-        cusparseDestroyDnMat(descrY);                                                           \
+-    }
+-#endif
+-
+ /**
+     Purpose
+     -------
+@@ -189,8 +217,8 @@ magma_z_spmv(
+                 CHECK_CUSPARSE( cusparseSetMatIndexBase( descr, CUSPARSE_INDEX_BASE_ZERO ));
+                 
+                 cusparseZcsrmv( cusparseHandle,CUSPARSE_OPERATION_TRANSPOSE,
+-                              A.num_rows, A.num_cols, A.nnz, (cuDoubleComplex*)&alpha, descr,
+-                              (cuDoubleComplex*)A.dval, A.drow, A.dcol, (cuDoubleComplex*)x.dval, (cuDoubleComplex*)&beta, (cuDoubleComplex*)y.dval );
++                              A.num_cols, A.num_rows, A.nnz, (cuDoubleComplex*)&alpha, descr,
++                              (cuDoubleComplex*)A.dval, A.dcol, A.drow, (cuDoubleComplex*)x.dval, (cuDoubleComplex*)&beta, (cuDoubleComplex*)y.dval );
+             }
+             else if ( A.storage_type == Magma_ELL ) {
+                 //printf("using ELLPACKT kernel for SpMV: ");
+@@ -266,41 +294,26 @@ magma_z_spmv(
+         }
+         else if ( A.num_cols < x.num_rows || x.num_cols > 1 ) {
+             magma_int_t num_vecs = x.num_rows / A.num_cols * x.num_cols;
+-            if ( A.storage_type == Magma_CSR ) {
++            if ( A.storage_type == Magma_CSR || A.storage_type == Magma_CSC ) {
+                 cusparseHandle = magma_queue_get_cusparse_handle( queue );
+                 CHECK_CUSPARSE( cusparseCreateMatDescr( &descr ));
+                 CHECK_CUSPARSE( cusparseSetMatType( descr, CUSPARSE_MATRIX_TYPE_GENERAL ));
+                 CHECK_CUSPARSE( cusparseSetMatIndexBase( descr, CUSPARSE_INDEX_BASE_ZERO ));
+ 
+-                if ( x.major == MagmaColMajor) {
+-                    cusparseZcsrmm(cusparseHandle,
+-                                   CUSPARSE_OPERATION_NON_TRANSPOSE,
+-                                   A.num_rows,   num_vecs, A.num_cols, A.nnz,
+-                                   (cuDoubleComplex*)&alpha, descr, (cuDoubleComplex*)A.dval, A.drow, A.dcol,
+-                                   (cuDoubleComplex*)x.dval, A.num_cols, (cuDoubleComplex*)&beta, (cuDoubleComplex*)y.dval, A.num_cols);
+-                } else if ( x.major == MagmaRowMajor) {
+-                    /*cusparseZcsrmm2(cusparseHandle,
+-                    CUSPARSE_OPERATION_NON_TRANSPOSE,
+-                    CUSPARSE_OPERATION_TRANSPOSE,
+-                    A.num_rows,   num_vecs, A.num_cols, A.nnz,
+-                    &alpha, descr, A.dval, A.drow, A.dcol,
+-                    x.dval, A.num_cols, &beta, y.dval, A.num_cols);
+-                    */
++                if ( x.major == MagmaColMajor ) {
++                    // CSC storage is CSR of the transposed matrix.
++                    bool csc = (A.storage_type == Magma_CSC);
++                    cusparseZcsrmm( cusparseHandle,
++                                   csc ? CUSPARSE_OPERATION_TRANSPOSE : CUSPARSE_OPERATION_NON_TRANSPOSE,
++                                   csc ? A.num_cols : A.num_rows, num_vecs,
++                                   csc ? A.num_rows : A.num_cols, A.nnz,
++                                   (cuDoubleComplex*)&alpha, descr, (cuDoubleComplex*)A.dval, csc ? A.dcol : A.drow, csc ? A.drow : A.dcol,
++                                   (cuDoubleComplex*)x.dval, A.num_cols,
++                                   (cuDoubleComplex*)&beta, (cuDoubleComplex*)y.dval, A.num_rows );
++                } else {
+                     printf("error: format not supported.\n");
+                     info = MAGMA_ERR_NOT_SUPPORTED;
+-                } else if ( A.storage_type == Magma_CSC )
+-                    {
+-                        cusparseHandle = magma_queue_get_cusparse_handle( queue );
+-                        CHECK_CUSPARSE( cusparseCreateMatDescr( &descr ));
+-                        
+-                        CHECK_CUSPARSE( cusparseSetMatType( descr, CUSPARSE_MATRIX_TYPE_GENERAL ));
+-                        CHECK_CUSPARSE( cusparseSetMatIndexBase( descr, CUSPARSE_INDEX_BASE_ZERO ));
+-                        
+-                        cusparseZcsrmm( cusparseHandle,CUSPARSE_OPERATION_TRANSPOSE,
+-                                        A.num_rows,   num_vecs, A.num_cols, A.nnz,
+-                                        (cuDoubleComplex*)&alpha, descr, (cuDoubleComplex*)A.dval, A.drow, A.dcol,
+-                                        (cuDoubleComplex*)x.dval, A.num_cols, (cuDoubleComplex*)&beta, (cuDoubleComplex*)y.dval, A.num_cols);
+-                    }
++                }
+             } else if ( A.storage_type == Magma_SELLP ) {
+                 if ( x.major == MagmaRowMajor) {
+                     CHECK( magma_zmgesellpmv( MagmaNoTrans, A.num_rows, A.num_cols,
diff --git a/pkgs/by-name/ma/magma/tests/README.md b/pkgs/by-name/ma/magma/tests/README.md
new file mode 100644
index 000000000000..bb272e040ce4
--- /dev/null
+++ b/pkgs/by-name/ma/magma/tests/README.md
@@ -0,0 +1,42 @@
+`magma.tests.sparse` builds four small consumers against the exact parent
+package's installed public headers and `libmagma_sparse`. It takes all include
+and library flags from `magma.pc`, after clearing stdenv dependency flags. The
+build is safe to cross-compile and does not need a GPU.
+
+Run `runtime.py --suite sparse` on the host with a real NVIDIA driver; its module
+docstring contains the command. The script verifies the producer recorded in the test
+output, checks each executable's ELF architecture, and records commands, binary
+hashes, numerical errors and status in a fresh evidence directory. Missing GPUs
+and missing cases are failures. Single- and double-precision, real and complex
+variants each execute these 65 checks:
+
+- Seven ownership/status cases: CPU/device empty and repeated free, invalid
+  location, owned/borrowed CPU storage, and owned CPU/device COO storage.
+- Thirty-two sparse additions: overlapping and different sparsity patterns,
+  CSR/CSRCOO input combinations, complex coefficients where applicable, and
+  either/both coefficients equal to zero.
+- Nine sparse products: repeated rectangular 3×5 by 5×2 multiplication with all
+  CSR/CSRCOO input combinations, and an invalid descriptor rejected through the
+  public API.
+- Nine conversions: nonempty/empty rectangular CSR↔CSC, ordinary and conjugate
+  transpose, and unsorted COO→CSR with values permuted alongside indices.
+- Eight sparse/dense products: CSR/CSC, one/three right-hand sides, and
+  nonempty/empty matrices, with nontrivial alpha and beta.
+
+Dense reference arithmetic uses `std::complex<double>` independently of MAGMA;
+real variants remove imaginary components when constructing their inputs.
+Shape, sparse pointer/index validity, finiteness and numerical errors are
+checked. CSC SpMV uses the output of the public conversion routine directly,
+so producer/consumer storage-layout disagreement cannot be hidden by a manually
+constructed descriptor.
+
+These are installed numerical and public ownership/status regressions. They do
+not measure every allocation or inject cuSPARSE failures; the separate focused
+source controls establish those cleanup/error-path contracts. They do not copy
+MAGMA private helper implementations into the installed test.
+
+The same runner's `--suite dense` executes six bounded upstream suites from
+`magma.test`: real and complex matrix products and solves, plus complex dot
+products with positive and negative strides. It requires all 82 numerical rows,
+their exact dimensions/strides, finite errors and upstream success markers.
+The runner uses only the Python standard library and can be copied by itself.
diff --git a/pkgs/by-name/ma/magma/tests/runtime.py b/pkgs/by-name/ma/magma/tests/runtime.py
new file mode 100644
index 000000000000..5c3a7bf8a9bb
--- /dev/null
+++ b/pkgs/by-name/ma/magma/tests/runtime.py
@@ -0,0 +1,155 @@
+"""Run installed MAGMA correctness suites on HOST with a real CUDA driver.
+
+Dense upstream tests:
+  python3 runtime.py --suite dense --test-output /nix/store/...-magma-...-test \
+    --machine aarch64 --evidence-dir ./dense-results
+Public sparse consumers built by magma.tests.sparse:
+  python3 runtime.py --suite sparse --test-output /nix/store/...-sparse-consumer \
+    --magma-output /nix/store/...-magma-... --machine aarch64 \
+    --evidence-dir ./sparse-results
+
+Run outside the Nix sandbox. Use --driver-library-path when the NVIDIA driver
+is not in /run/opengl-driver/lib. Neither suite replaces private MAGMA sources.
+"""
+import argparse
+import hashlib
+import json
+import os
+from pathlib import Path
+import re
+import subprocess
+
+
+COMMON = ["-N", "128", "-N", "256", "--lapack", "--niter", "1"]
+DENSE = {
+    "sgemm": ["testing_sgemm", *COMMON],
+    "sgesv-gpu": ["testing_sgesv_gpu", *COMMON, "--nrhs", "4"],
+    "zgemm-nn": ["testing_zgemm", *COMMON, "-NN"],
+    "zgemm-cn": ["testing_zgemm", *COMMON, "-CN"],
+    "zgesv-gpu": ["testing_zgesv_gpu", *COMMON, "--nrhs", "4"],
+    "complex-dot": ["testing_cblas_z", "-N", "17", "-N", "128", "--niter", "1"],
+}
+
+
+def validate_rows(name, rows):
+    assert len(rows) == (72 if name == "complex-dot" else 2), len(rows)
+    assert all(row.split()[-1] == "ok" for row in rows), "failed numerical row"
+    assert not any(re.search(r"\b(?:nan|inf)\b", row, re.I) for row in rows)
+    if name == "complex-dot":
+        expected = {
+            (size, size, size, x, y, operation)
+            for size in (17, 128)
+            for operation in ("zdotc", "zdotu")
+            for x in (-2, -1, 1, 2)
+            for y in (-2, -1, 1, 2)
+        } | {
+            (size, size, size, stride, stride, operation)
+            for size in (17, 128)
+            for operation in ("dzasum", "dznrm2")
+            for stride in (1, 2)
+        }
+        actual = set()
+        for row in rows:
+            columns = row.split()
+            actual.add((*map(int, columns[:5]), columns[5]))
+            # The CBLAS reference may be disabled, but Fortran and inline
+            # complex-return conventions must both actually be checked.
+            for value in columns[-3:-1]:
+                assert 0 <= float(value) < 1e-12, row
+        assert actual == expected, (actual - expected, expected - actual)
+    else:
+        prefix_length = 2 if "gesv" in name else 3
+        expected = [(size, 4) if prefix_length == 2 else (size,) * 3 for size in (128, 256)]
+        assert [tuple(map(int, row.split()[:prefix_length])) for row in rows] == expected
+        for row in rows:
+            errors = row.split()[-2:-1] if prefix_length == 2 else row.split()[-3:-1]
+            # Additional coarse bound on printed values; upstream applies
+            # its tighter precision-dependent tolerance before printing ok.
+            limit = 1e-5 if name.startswith("s") else 1e-12
+            assert all(0 <= float(error) < limit for error in errors), row
+
+
+GROUPS = {"memory": 7, "addition": 32, "product": 9, "conversion": 9, "spmv": 8}
+
+
+def validate_sparse(precision, group, text):
+    count = GROUPS[group]
+    rows = [line for line in text.splitlines() if line.startswith("PASS ")]
+    assert len(rows) == count, (len(rows), count)
+    expected = f"SUCCESS precision={precision} group={group} checks={count}"
+    assert expected in text.splitlines(), expected
+    errors = []
+    for line in rows:
+        match = re.fullmatch(r"PASS .* error=(\S+)", line)
+        assert match, line
+        errors.append(float(match[1]))
+    assert all(0 <= error < float("inf") for error in errors), errors
+    return dict(checks=count, max_absolute_error=max(errors))
+
+
+def main():
+    parser = argparse.ArgumentParser(description=__doc__)
+    parser.add_argument("--suite", choices=("dense", "sparse"), required=True)
+    parser.add_argument("--test-output", type=Path, required=True)
+    parser.add_argument("--magma-output", type=Path)
+    parser.add_argument("--evidence-dir", type=Path, required=True)
+    parser.add_argument("--machine", choices=("aarch64", "x86_64"), required=True)
+    parser.add_argument("--driver-library-path", default="/run/opengl-driver/lib")
+    args = parser.parse_args()
+    sparse = args.suite == "sparse"
+    extra = {}
+    if sparse:
+        if args.magma_output is None:
+            parser.error("--magma-output is required for the sparse suite")
+        producer = (args.test_output / "share/magma-sparse/producer").read_text().strip()
+        assert producer == str(args.magma_output), (producer, str(args.magma_output))
+        extra = dict(magma_output=producer,
+                     scope="Installed public s/d/c/z sparse APIs; numerical, shape, sparse-index, and basic ownership/status checks. Failure injection and exact resource accounting are separate source-level controls.")
+    # Sparse acceptance requires a fresh evidence directory.
+    args.evidence_dir.mkdir(parents=True, exist_ok=not sparse)
+    home = args.evidence_dir.resolve() / "home"
+    home.mkdir(exist_ok=not sparse)
+    env = {"HOME": str(home), "PATH": os.defpath,
+           "LD_LIBRARY_PATH": args.driver_library_path,
+           "OMP_NUM_THREADS": "2", "OPENBLAS_NUM_THREADS": "2"}
+    cases = (
+        [(f"{p}-{g}", [f"magma-sparse-{p}", g], dict(precision=p, group=g))
+         for p in "sdcz" for g in GROUPS]
+        if sparse else [(name, command, dict(case=name)) for name, command in DENSE.items()]
+    )
+    results = []
+    for name, command, fields in cases:
+        command = [str(args.test_output / "bin" / command[0]), *command[1:]]
+        result = dict(fields, command=command, validated=False)
+        try:
+            binary = Path(command[0]).read_bytes()
+            assert binary[:6] == b"\x7fELF\x02\x01", "expected ELF64 little-endian"
+            result["elf_machine"] = int.from_bytes(binary[18:20], "little")
+            assert result["elf_machine"] == {"aarch64": 183, "x86_64": 62}[args.machine]
+            result["binary_sha256"] = hashlib.sha256(binary).hexdigest()
+            log = args.evidence_dir / f"{name}.log"
+            with log.open("w") as output:
+                completed = subprocess.run(command, env=env, stdout=output,
+                                           stderr=subprocess.STDOUT, timeout=120)
+            result["status"] = completed.returncode
+            text = log.read_text()
+            assert completed.returncode == 0, completed.returncode
+            if sparse:
+                result.update(validate_sparse(fields["precision"], fields["group"], text))
+            else:
+                result["numerical_rows"] = [line for line in text.splitlines() if re.match(r"\s*\d", line)]
+                validate_rows(name, result["numerical_rows"])
+            result["validated"] = True
+        except (AssertionError, OSError, ValueError, subprocess.TimeoutExpired) as error:
+            result["error"] = f"{type(error).__name__}: {error}"
+        results.append(result)
+        print(json.dumps({key: value for key, value in result.items() if key != "numerical_rows"}), flush=True)
+    report = dict(extra, test_output=str(args.test_output), machine=args.machine,
+                  environment=env, passed=all(case["validated"] for case in results),
+                  script_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(), results=results)
+    (args.evidence_dir / "results.json").write_text(json.dumps(report, indent=2) + "\n")
+    raise SystemExit(not report["passed"])
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/ma/magma/tests/sparse-consumer.cpp b/pkgs/by-name/ma/magma/tests/sparse-consumer.cpp
new file mode 100644
index 000000000000..2464a6d77259
--- /dev/null
+++ b/pkgs/by-name/ma/magma/tests/sparse-consumer.cpp
@@ -0,0 +1,329 @@
+// Exercise the installed public MAGMA interface. No private headers or source
+// translation units may be included: conversion output feeds later consumers.
+#include <magma_v2.h>
+#include <magmasparse.h>
+
+#include <algorithm>
+#include <cmath>
+#include <complex>
+#include <cstdio>
+#include <stdexcept>
+#include <string>
+#include <vector>
+
+#define CAT_(a, b) a##b
+#define CAT(a, b) CAT_(a, b)
+#define FN(name) CAT(CAT(magma_, PRECISION), name)
+#define STRING_(x) #x
+#define STRING(x) STRING_(x)
+using Matrix = FN(_matrix);
+using Complex = std::complex<double>;
+using Dense = std::vector<Complex>;
+#if defined(REAL_SINGLE)
+using Scalar = float;
+static Scalar scalar(Complex x) { return x.real(); }
+static Complex complex(Scalar x) { return {x, 0}; }
+constexpr double tolerance = 2e-5;
+#elif defined(REAL_DOUBLE)
+using Scalar = double;
+static Scalar scalar(Complex x) { return x.real(); }
+static Complex complex(Scalar x) { return {x, 0}; }
+constexpr double tolerance = 2e-12;
+#elif defined(COMPLEX_SINGLE)
+using Scalar = magmaFloatComplex;
+static Scalar scalar(Complex x) { return MAGMA_C_MAKE(x.real(), x.imag()); }
+static Complex complex(Scalar x) { return {MAGMA_C_REAL(x), MAGMA_C_IMAG(x)}; }
+constexpr double tolerance = 2e-5;
+#else
+using Scalar = magmaDoubleComplex;
+static Scalar scalar(Complex x) { return MAGMA_Z_MAKE(x.real(), x.imag()); }
+static Complex complex(Scalar x) { return {MAGMA_Z_REAL(x), MAGMA_Z_IMAG(x)}; }
+constexpr double tolerance = 2e-12;
+#endif
+
+static void require(bool condition, const std::string &message) {
+  if (!condition) throw std::runtime_error(message);
+}
+#define CHECK(call) do { int status = (call); require(status == 0, \
+  std::string(#call) + ": status=" + std::to_string(status)); } while (0)
+
+static int checks = 0;
+static void pass(const std::string &name, double error = 0) {
+  ++checks;
+  std::printf("PASS %s error=%.17g\n", name.c_str(), error);
+}
+static Matrix empty(magma_storage_t storage = Magma_CSR,
+                    magma_location_t location = Magma_CPU) {
+  Matrix a{};
+  a.storage_type = storage;
+  a.memory_location = location;
+  a.ownership = MagmaTrue;
+  a.fill_mode = MagmaFull;
+  return a;
+}
+static void release(Matrix &a, magma_queue_t queue) { CHECK(FN(mfree)(&a, queue)); }
+static Matrix transfer(Matrix a, magma_location_t location, magma_queue_t queue) {
+  Matrix b = empty(a.storage_type, location);
+  CHECK(FN(mtransfer)(a, &b, a.memory_location, location, queue));
+  return b;
+}
+static Matrix convert(Matrix a, magma_storage_t storage, magma_queue_t queue) {
+  Matrix b = empty(storage, a.memory_location);
+  CHECK(FN(mconvert)(a, &b, a.storage_type, storage, queue));
+  return b;
+}
+
+struct CSR {
+  int rows, cols;
+  std::vector<magma_index_t> pointers, indices;
+  std::vector<Scalar> values;
+  Matrix view() {
+    Matrix a = empty();
+    a.ownership = MagmaFalse;
+    a.num_rows = rows; a.num_cols = cols;
+    a.nnz = a.true_nnz = values.size();
+    a.row = pointers.data(); a.col = indices.data(); a.val = values.data();
+    return a;
+  }
+};
+static CSR rectangular(bool zero = false) {
+  CSR a{3, 5, {0, 3, 6, 9}, {0, 2, 4, 1, 2, 4, 0, 3, 4}, {}};
+  for (int i = 1; i <= 9; ++i) a.values.push_back(scalar({double(i), -double(i)}));
+  if (zero) {
+    std::fill(a.pointers.begin(), a.pointers.end(), 0);
+    a.indices.clear(); a.values.clear();
+  }
+  return a;
+}
+// This oracle only reads documented CSR/CSC/dense storage; it never calls a
+// MAGMA conversion or arithmetic routine to calculate the expected values.
+static Dense dense(Matrix a) {
+  require(a.memory_location == Magma_CPU, "oracle requires CPU storage");
+  Dense result(a.num_rows * a.num_cols);
+  if (a.storage_type == Magma_DENSE) {
+    require(a.major == MagmaColMajor, "column-major dense result required");
+    for (int r = 0; r < a.num_rows; ++r)
+      for (int c = 0; c < a.num_cols; ++c)
+        result[r * a.num_cols + c] = complex(a.val[c * a.num_rows + r]);
+    return result;
+  }
+  require(a.storage_type == Magma_CSR || a.storage_type == Magma_CSC,
+          "unexpected sparse output format");
+  bool csc = a.storage_type == Magma_CSC;
+  int outer = csc ? a.num_cols : a.num_rows;
+  int inner = csc ? a.num_rows : a.num_cols;
+  auto *pointers = csc ? a.col : a.row;
+  auto *indices = csc ? a.row : a.col;
+  require(pointers && pointers[0] == 0 && pointers[outer] == a.nnz,
+          "invalid sparse pointer endpoints");
+  for (int i = 0; i < outer; ++i) {
+    require(0 <= pointers[i] && pointers[i] <= pointers[i + 1] &&
+            pointers[i + 1] <= a.nnz, "invalid sparse pointer interval");
+    for (int k = pointers[i]; k < pointers[i + 1]; ++k) {
+      require(indices[k] >= 0 && indices[k] < inner, "sparse index out of range");
+      int r = csc ? indices[k] : i, c = csc ? i : indices[k];
+      result[r * a.num_cols + c] += complex(a.val[k]);
+    }
+  }
+  return result;
+}
+static void expect(const std::string &name, Matrix a, int rows, int cols,
+                   const Dense &reference, magma_queue_t queue) {
+  require(a.num_rows == rows && a.num_cols == cols, name + ": wrong shape");
+  Matrix host = transfer(a, Magma_CPU, queue);
+  CHECK(cudaDeviceSynchronize());
+  Dense actual = dense(host);
+  release(host, queue);
+  double error = 0, scale = 1;
+  require(actual.size() == reference.size(), name + ": wrong element count");
+  for (size_t i = 0; i < actual.size(); ++i) {
+    require(std::isfinite(actual[i].real()) && std::isfinite(actual[i].imag()),
+            name + ": non-finite result");
+    error = std::max(error, std::abs(actual[i] - reference[i]));
+    scale = std::max(scale, std::abs(reference[i]));
+  }
+  require(error <= tolerance * scale, name + ": numerical error=" + std::to_string(error));
+  pass(name, error);
+}
+
+static void memory(magma_queue_t queue) {
+  for (auto location : {Magma_CPU, Magma_DEV}) {
+    Matrix a = empty(Magma_CSR, location);
+    release(a, location == Magma_CPU ? nullptr : queue);
+    release(a, location == Magma_CPU ? nullptr : queue);
+    pass(location == Magma_CPU ? "CPU-empty-repeated-free" : "DEV-empty-repeated-free");
+  }
+  Matrix invalid = empty();
+  invalid.memory_location = static_cast<magma_location_t>(-1);
+  require(FN(mfree)(&invalid, queue) == MAGMA_ERR_INVALID_PTR, "invalid-location free status");
+  pass("invalid-location-free");
+  CSR input = rectangular();
+  Matrix owned = transfer(input.view(), Magma_CPU, queue);
+  release(owned, nullptr);
+  require(!owned.val && !owned.row && !owned.col, "CPU free leaves data pointers");
+  release(owned, nullptr);
+  pass("CPU-owned-repeated-free");
+  Dense before = dense(input.view());
+  Matrix borrowed = input.view();
+  release(borrowed, nullptr);
+  require(dense(input.view()) == before, "borrowed CPU storage changed");
+  pass("CPU-borrowed-free");
+  std::vector<magma_index_t> rows{0, 2}, cols{1, 4};
+  std::vector<Scalar> values{scalar({2, -1}), scalar({3, .5})};
+  Matrix coo = empty(Magma_COO);
+  coo.ownership = MagmaFalse; coo.num_rows = 3; coo.num_cols = 5;
+  coo.nnz = coo.true_nnz = 2; coo.rowidx = rows.data(); coo.col = cols.data(); coo.val = values.data();
+  for (auto location : {Magma_CPU, Magma_DEV}) {
+    Matrix owned_coo = transfer(coo, location, queue);
+    release(owned_coo, location == Magma_CPU ? nullptr : queue);
+    require(!owned_coo.val && !owned_coo.rowidx && !owned_coo.col, "COO free leaves data pointers");
+    release(owned_coo, location == Magma_CPU ? nullptr : queue);
+    pass(location == Magma_CPU ? "CPU-owned-COO-free" : "DEV-owned-COO-free");
+  }
+}
+static void addition(magma_queue_t queue) {
+  CSR a{3, 3, {0, 2, 3, 4}, {0, 2, 1, 0},
+        {scalar({1, 1}), scalar({2, -1}), scalar({3, 2}), scalar({-1, .5})}};
+  CSR b{3, 3, {0, 1, 3, 5}, {1, 0, 2, 1, 2},
+        {scalar({4, -1}), scalar({5, .5}), scalar({6, 2}), scalar({7, -1}), scalar({8, .25})}};
+  for (bool same : {false, true}) {
+    Matrix av = a.view(), bv = same ? a.view() : b.view();
+    Dense ah = dense(av), bh = dense(bv);
+    Matrix da = transfer(av, Magma_DEV, queue), db = transfer(bv, Magma_DEV, queue);
+    Matrix ca = convert(da, Magma_CSRCOO, queue), cb = convert(db, Magma_CSRCOO, queue);
+    for (int formats = 0; formats < 4; ++formats) for (int zeros = 0; zeros < 4; ++zeros) {
+      Scalar alpha = scalar(zeros & 1 ? Complex{} : Complex{2, .25});
+      Scalar beta = scalar(zeros & 2 ? Complex{} : Complex{-.5, .75});
+      Dense reference(9);
+      for (int i = 0; i < 9; ++i) reference[i] = complex(alpha) * ah[i] + complex(beta) * bh[i];
+      Matrix c = empty(Magma_CSR, Magma_DEV);
+      CHECK(FN(cuspaxpy)(&alpha, formats & 1 ? ca : da, &beta, formats & 2 ? cb : db, &c, queue));
+      require(c.storage_type == Magma_CSR, "addition must return complete CSR storage");
+      expect("addition-same=" + std::to_string(same) + "-formats=" + std::to_string(formats) + "-zeros=" + std::to_string(zeros), c, 3, 3, reference, queue);
+      release(c, queue);
+    }
+    release(ca, queue); release(cb, queue); release(da, queue); release(db, queue);
+  }
+}
+static void product(magma_queue_t queue) {
+  CSR a = rectangular();
+  CSR b{5, 2, {0, 1, 2, 3, 4, 6}, {0, 1, 0, 1, 0, 1},
+        {scalar({1, .5}), scalar({2, -.5}), scalar({3, 1}), scalar({4, -1}), scalar({5, 2}), scalar({6, -2})}};
+  Dense ah = dense(a.view()), bh = dense(b.view()), reference(6);
+  for (int r = 0; r < 3; ++r)
+    for (int c = 0; c < 2; ++c)
+      for (int k = 0; k < 5; ++k) reference[r * 2 + c] += ah[r * 5 + k] * bh[k * 2 + c];
+  Matrix da = transfer(a.view(), Magma_DEV, queue), db = transfer(b.view(), Magma_DEV, queue);
+  Matrix ca = convert(da, Magma_CSRCOO, queue), cb = convert(db, Magma_CSRCOO, queue);
+  for (int repeat = 0; repeat < 8; ++repeat) {
+    Matrix c = empty(Magma_CSR, Magma_DEV);
+    CHECK(FN(cuspmm)(repeat & 1 ? ca : da, repeat & 2 ? cb : db, &c, queue));
+    require(c.storage_type == Magma_CSR, "product must return complete CSR storage");
+    expect("rectangular-product-" + std::to_string(repeat), c, 3, 2, reference, queue);
+    release(c, queue);
+  }
+  Matrix invalid = db, failed = empty(Magma_CSR, Magma_DEV);
+  invalid.num_rows = -1;
+  require(FN(cuspmm)(da, invalid, &failed, queue) != MAGMA_SUCCESS,
+          "invalid product descriptor accepted");
+  release(failed, queue);
+  pass("product-invalid-descriptor");
+  release(ca, queue); release(cb, queue); release(da, queue); release(db, queue);
+}
+static void conversion(magma_queue_t queue) {
+  for (bool zero : {false, true}) {
+    CSR input = rectangular(zero);
+    Dense reference = dense(input.view());
+    Matrix a = transfer(input.view(), Magma_DEV, queue), csc = empty(), back = empty();
+    CHECK(FN(mconvert)(a, &csc, Magma_CSR, Magma_CSC, queue));
+    expect("CSR-to-CSC-zero=" + std::to_string(zero), csc, 3, 5, reference, queue);
+    CHECK(FN(mconvert)(csc, &back, Magma_CSC, Magma_CSR, queue));
+    expect("CSC-to-CSR-zero=" + std::to_string(zero), back, 3, 5, reference, queue);
+    release(back, queue); release(csc, queue);
+    for (bool conjugate : {false, true}) {
+      Matrix transposed = empty();
+      CHECK(conjugate ? FN(mtransposeconjugate)(a, &transposed, queue)
+                      : FN(mtranspose)(a, &transposed, queue));
+      Dense expected(15);
+      for (int r = 0; r < 3; ++r)
+        for (int c = 0; c < 5; ++c)
+          expected[c * 3 + r] = conjugate ? std::conj(reference[r * 5 + c]) : reference[r * 5 + c];
+      expect("transpose-conjugate=" + std::to_string(conjugate) + "-zero=" + std::to_string(zero),
+             transposed, 5, 3, expected, queue);
+      release(transposed, queue);
+    }
+    release(a, queue);
+  }
+  // Deliberately unsorted COO: sorting must permute values along with indices.
+  std::vector<magma_index_t> rows{2, 0, 1, 0, 2}, cols{4, 2, 1, 0, 3};
+  std::vector<Scalar> values;
+  Dense reference(15);
+  for (int i = 0; i < 5; ++i) {
+    values.push_back(scalar({double(i + 1), double(2 - i)}));
+    reference[rows[i] * 5 + cols[i]] = complex(values.back());
+  }
+  Matrix coo = empty(Magma_COO);
+  coo.ownership = MagmaFalse; coo.num_rows = 3; coo.num_cols = 5;
+  coo.nnz = coo.true_nnz = 5; coo.rowidx = rows.data(); coo.col = cols.data(); coo.val = values.data();
+  Matrix device = transfer(coo, Magma_DEV, queue), csr = empty();
+  CHECK(FN(mconvert)(device, &csr, Magma_COO, Magma_CSR, queue));
+  require(csr.drowidx == nullptr, "COO conversion leaves a dangling scratch pointer");
+  expect("unsorted-COO-to-CSR", csr, 3, 5, reference, queue);
+  release(csr, queue); release(device, queue);
+}
+static void spmv(magma_queue_t queue) {
+  for (bool zero : {false, true}) {
+    CSR input = rectangular(zero);
+    Dense reference = dense(input.view());
+    Matrix csr = transfer(input.view(), Magma_DEV, queue), csc = empty();
+    CHECK(FN(mconvert)(csr, &csc, Magma_CSR, Magma_CSC, queue));
+    for (bool column_storage : {false, true}) for (int rhs : {1, 3}) {
+      std::vector<Scalar> xv(5 * rhs), yv(3 * rhs);
+      Dense expected(3 * rhs);
+      Scalar alpha = scalar({1.25, .5}), beta = scalar({-.75, .25});
+      for (int j = 0; j < rhs; ++j) {
+        for (int k = 0; k < 5; ++k) xv[j * 5 + k] = scalar({.3 + k + .7 * j, .2 - .1 * k});
+        for (int r = 0; r < 3; ++r) {
+          yv[j * 3 + r] = scalar({.4 + r + .3 * j, -.2 + r * .1});
+          Complex sum{};
+          for (int k = 0; k < 5; ++k) sum += reference[r * 5 + k] * complex(xv[j * 5 + k]);
+          expected[r * rhs + j] = complex(alpha) * sum + complex(beta) * complex(yv[j * 3 + r]);
+        }
+      }
+      Matrix x = empty(Magma_DENSE), y = empty(Magma_DENSE);
+      x.ownership = y.ownership = MagmaFalse;
+      x.major = y.major = MagmaColMajor;
+      x.num_rows = x.ld = 5; y.num_rows = y.ld = 3; x.num_cols = y.num_cols = rhs;
+      x.nnz = 5 * rhs; y.nnz = 3 * rhs; x.val = xv.data(); y.val = yv.data();
+      Matrix dx = transfer(x, Magma_DEV, queue), dy = transfer(y, Magma_DEV, queue);
+      CHECK(FN(_spmv)(alpha, column_storage ? csc : csr, dx, beta, dy, queue));
+      expect("spmv-CSC=" + std::to_string(column_storage) + "-rhs=" + std::to_string(rhs) + "-zero=" + std::to_string(zero),
+             dy, 3, rhs, expected, queue);
+      release(dx, queue); release(dy, queue);
+    }
+    release(csc, queue); release(csr, queue);
+  }
+}
+int main(int argc, char **argv) {
+  try {
+    require(argc == 2, "usage: magma-sparse-PRECISION memory|addition|product|conversion|spmv");
+    CHECK(magma_init());
+    int devices = 0; CHECK(cudaGetDeviceCount(&devices));
+    require(devices > 0, "a real CUDA device is required");
+    magma_queue_t queue = nullptr; magma_queue_create(0, &queue);
+    std::string group = argv[1];
+    if (group == "memory") memory(queue);
+    else if (group == "addition") addition(queue);
+    else if (group == "product") product(queue);
+    else if (group == "conversion") conversion(queue);
+    else if (group == "spmv") spmv(queue);
+    else throw std::runtime_error("unknown group: " + group);
+    CHECK(cudaDeviceSynchronize());
+    magma_queue_destroy(queue); CHECK(magma_finalize());
+    std::printf("SUCCESS precision=%s group=%s checks=%d\n", STRING(PRECISION), group.c_str(), checks);
+    return 0;
+  } catch (const std::exception &error) {
+    std::fprintf(stderr, "FAIL: %s\n", error.what());
+    return 1;
+  }
+}
diff --git a/pkgs/by-name/ma/magma/tests/sparse.nix b/pkgs/by-name/ma/magma/tests/sparse.nix
new file mode 100644
index 000000000000..d5dde6b8ff97
--- /dev/null
+++ b/pkgs/by-name/ma/magma/tests/sparse.nix
@@ -0,0 +1,44 @@
+{
+  magma,
+  pkg-config,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  name = "${magma.name}-sparse-consumer";
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ magma ];
+  dontUnpack = true;
+
+  buildPhase = ''
+    runHook preBuild
+    # Use only the installed public metadata, including split CUDA headers.
+    for role in "" _FOR_BUILD _FOR_HOST _FOR_TARGET; do
+      unset "NIX_CFLAGS_COMPILE$role" "NIX_LDFLAGS$role"
+    done
+    local -a cflags libs
+    $PKG_CONFIG --cflags magma > cflags.txt
+    $PKG_CONFIG --libs magma > libs.txt
+    read -r -a cflags < cflags.txt
+    read -r -a libs < libs.txt
+    for variant in s:REAL_SINGLE d:REAL_DOUBLE c:COMPLEX_SINGLE z:COMPLEX_DOUBLE; do
+      local precision="''${variant%%:*}" scalar="''${variant#*:}"
+      "$CXX" "''${cflags[@]}" -std=c++17 -O2 \
+        -DPRECISION="$precision" -D"$scalar" \
+        ${./sparse-consumer.cpp} "''${libs[@]}" -o "magma-sparse-$precision"
+    done
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin" "$out/share/magma-sparse"
+    cp magma-sparse-{s,d,c,z} "$out/bin/"
+    cp cflags.txt libs.txt "$out/share/magma-sparse/"
+    printf '%s\n' '${magma}' > "$out/share/magma-sparse/producer"
+    runHook postInstall
+  '';
+
+  # Execution needs HOST's GPU and driver; the build itself is cross-safe.
+  passthru = { inherit magma; };
+}
diff --git a/pkgs/by-name/ma/magma/trsm-test-version.patch b/pkgs/by-name/ma/magma/trsm-test-version.patch
new file mode 100644
index 000000000000..5bc0bdf7020c
--- /dev/null
+++ b/pkgs/by-name/ma/magma/trsm-test-version.patch
@@ -0,0 +1,39 @@
+From 19d89a2a94c2da748bec4e3aff2f997ce247d41c Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:27:40 -0700
+Subject: [PATCH] testing: initialize TRSM workspace only for its allocating
+ algorithm
+
+---
+ testing/testing_ztrsm_batched.cpp | 8 +++++++-
+ 1 file changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/testing/testing_ztrsm_batched.cpp b/testing/testing_ztrsm_batched.cpp
+index c2b6d0d..26ece0c 100644
+--- a/testing/testing_ztrsm_batched.cpp
++++ b/testing/testing_ztrsm_batched.cpp
+@@ -74,6 +74,12 @@ int main( int argc, char** argv)
+ 
+     magma_opts opts( MagmaOptsBatched );
+     opts.parse_opts( argc, argv );
++    if (opts.version != 1 && opts.version != 2) {
++        fprintf(stderr, "--version must be 1 or 2 for trsm_batched\n");
++        opts.cleanup();
++        magma_finalize();
++        return EXIT_FAILURE;
++    }
+     batchCount = opts.batchcount;
+ 
+     double tol = opts.tolerance * lapackf77_dlamch("E");
+@@ -141,10 +147,10 @@ int main( int argc, char** argv)
+ 
+                 magma_zset_pointer( dwork_array, dwork, lddb, 0, 0, dwork_batchSize, batchCount, opts.queue );
+                 magma_zset_pointer( dinvA_array, dinvA, magma_roundup( Ak, TRI_NB ), 0, 0, dinvA_batchSize, batchCount, opts.queue );
++                magmablas_zlaset( MagmaFull, lddb, N*batchCount, c_zero, c_zero, dwork, lddb, opts.queue );
+             }
+ 
+             memset( h_Bmagma, 0, batchCount*ldb*N*sizeof(magmaDoubleComplex) );
+-            magmablas_zlaset( MagmaFull, lddb, N*batchCount, c_zero, c_zero, dwork, lddb, opts.queue );
+ 
+             /* Initialize the matrices */
+             /* Factor A into LU to get well-conditioned triangular matrix.
