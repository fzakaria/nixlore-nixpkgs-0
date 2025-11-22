From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 14:36:16 +0000
Message-ID: <463804.c3566763202@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566763202
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valgrind does not complain anymore if I compile with the patch below. Perhaps it's an old workaround that can be removed? It seems a bit dangerous to assume `vector<T>` can be initialized by just zeroing out memory.
```diff
--- a/src/vecteur.cc	2025-06-23 13:43:42.000000000 -0300
+++ b/src/vecteur.cc	2025-11-22 11:27:32.197716685 -0300
@@ -3453,7 +3453,7 @@
     int c=c2>c1?c2-c1:it->size(); // ncols of a = rows of res
     res.resize(c);
     // find begin of each row
-#if defined( VISUALC ) || defined( BESTA_OS ) || defined(EMCC) || defined EMCC2 || defined(__clang__)
+#if defined( VISUALC ) || defined( BESTA_OS ) || defined(EMCC) || defined EMCC2
     vector<int>::const_iterator * itr=(vector<int>::const_iterator *)malloc(ncolres*sizeof(vector<int>::const_iterator));
 #else
     vector<int>::const_iterator itr[ncolres];
@@ -3473,7 +3473,7 @@
 	++(*itrcur);
       }
     }
-#if defined( VISUALC ) || defined( BESTA_OS ) || defined(EMCC) || defined EMCC2 || defined(__clang__)
+#if defined( VISUALC ) || defined( BESTA_OS ) || defined(EMCC) || defined EMCC2
     free(itr);
 #endif
   }
@@ -4607,13 +4607,7 @@
     int nthreads=threads_allowed?threads:1;
     if (nthreads>1){
       pthread_t tab[nthreads-1];
-#ifdef __clang__
-      vector< vector<int> > *tabai = (vector< vector<int> > *)alloca(nthreads*sizeof(vector< vector<int> >)),
-	*tabbtrani = (vector< vector<int> > *)alloca(nthreads*sizeof(vector< vector<int> >)),
-	*tabci = (vector< vector<int> > *)alloca(nthreads*sizeof(vector< vector<int> >));
-#else
       vector< vector<int> > tabai[nthreads],tabbtrani[nthreads],tabci[nthreads];
-#endif
       thread_mmult_mod_t multmodparam[nthreads];
       for (int k=0;k<nthreads;++k){
 	thread_mmult_mod_t tmp={0,&a,&btran,&tabai[k],&tabbtrani[k],&tabci[k]};
@@ -6740,31 +6734,17 @@
     // initialize/alloc nthreads-1 copies of N, res, pivots
     int nthreads=threads_allowed?threads:1;
     pthread_t tab[nthreads-1];
-#ifdef __clang__
-    vector< vector<int> > *Nptr = (vector< vector<int> > *)alloca((nthreads-1)*sizeof(vector< vector<int> >));
-    matrice *resptr = (matrice *)alloca((nthreads-1)*sizeof(matrice));
-    vecteur *pivotsptr = (vecteur *)alloca((nthreads-1)*sizeof(vecteur));
-    smallmodrref_temp_t *work = (smallmodrref_temp_t *)alloca(nthreads*sizeof(smallmodrref_temp_t));
-#else
     vector< vector<int> > Nptr[nthreads-1];
     matrice resptr[nthreads-1];
     vecteur pivotsptr[nthreads-1];
     smallmodrref_temp_t work[nthreads];
-#endif
     for (int i=0;i<nthreads;++i){
-#ifdef __clang__
-      new (&work[i]) smallmodrref_temp_t();
-#endif
       work[i].Ainv=vector< vector<int> >(mmult_int_blocksize,vector<int>(2*mmult_int_blocksize));
       work[i].Ainvtran=vector< vector<int> >(mmult_int_blocksize,vector<int>(mmult_int_blocksize));
       work[i].CAinv=vector< vector<int> >(mmult_int_blocksize,vector<int>(mmult_int_blocksize));
       work[i].pivblock.reserve(mmult_int_blocksize+1);
     }
-#ifdef __clang__
-    thread_modrref_t *modrrefparam = (thread_modrref_t *)alloca((nthreads-1)*sizeof(thread_modrref_t));
-#else
     thread_modrref_t modrrefparam[nthreads-1];
-#endif
     for (int i=0;i<nthreads-1;++i){
       Nptr[i]=vector< vector<int> >(a.size(),vector<int>(cmax));
       resptr[i]=matrice(a.size());
```
