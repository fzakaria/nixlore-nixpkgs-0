From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] snd: add patch for updated gsl
Date: Fri, 04 Dec 2026 20:27:12 +0000
Message-ID: <597635.patch.c67ba9023345@nixpkgs.nixlore.dev>
In-Reply-To: <597635@nixpkgs.nixlore.dev>
References: <597635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597635/commits/c67ba902334536c5c9dfe0eae7444d4b4dd1a743
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snd/gsl-update-fix.patch | 68 ++++++++++++++++++++++++
 pkgs/by-name/sn/snd/package.nix          |  4 ++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/sn/snd/gsl-update-fix.patch

diff --git a/pkgs/by-name/sn/snd/gsl-update-fix.patch b/pkgs/by-name/sn/snd/gsl-update-fix.patch
new file mode 100644
index 000000000000..ad422aeb7338
--- /dev/null
+++ b/pkgs/by-name/sn/snd/gsl-update-fix.patch
@@ -0,0 +1,68 @@
+diff --git a/clm.c b/clm.c
+index 67bf785..5ac8fec 100644
+--- a/clm.c
++++ b/clm.c
+@@ -14970,8 +14970,10 @@ mus_float_t *mus_make_fft_window_with_window(mus_fft_window_t type, mus_long_t s
+ 	  gsl_eigen_nonsymmv_sort(eval, evec, GSL_EIGEN_SORT_ABS_DESC);
+ 	  evec_i = gsl_matrix_complex_column(evec, 0);
+ 
+-	  for (j = 0; j < size; j++)
+-	    window[j] = GSL_REAL(gsl_vector_complex_get(&evec_i.vector, j));
++	  for (j = 0; j < size; j++) {
++		gsl_complex z = gsl_vector_complex_get(&evec_i.vector, j);
++	    window[j] = GSL_REAL(z);
++	  }
+ 
+ 	  gsl_vector_complex_free(eval);
+ 	  gsl_matrix_complex_free(evec);
+@@ -15073,11 +15075,11 @@ mus_float_t *mus_make_fft_window_with_window(mus_fft_window_t type, mus_long_t s
+ 
+ 	freq = M_PI / (mus_float_t)size;
+ 	if (beta < 0.2) beta = 0.2;
+-	alpha = GSL_REAL(gsl_complex_cosh(
+-			   gsl_complex_mul_real(
+-			     gsl_complex_arccosh_real(pow(10.0, beta)),
+-			     (mus_float_t)(1.0 / (mus_float_t)size))));
+-
++	gsl_complex za = gsl_complex_cosh(
++			          gsl_complex_mul_real(
++			            gsl_complex_arccosh_real(pow(10.0, beta)),
++			            (mus_float_t)(1.0 / (mus_float_t)size)));
++	alpha = GSL_REAL(za);
+ 	rl = (mus_float_t *)malloc(size * sizeof(mus_float_t));
+ 	im = (mus_float_t *)calloc(size, sizeof(mus_float_t));
+ 
+@@ -15086,20 +15088,22 @@ mus_float_t *mus_make_fft_window_with_window(mus_fft_window_t type, mus_long_t s
+ 	    switch (type)
+ 	      {
+ 	      case MUS_DOLPH_CHEBYSHEV_WINDOW:
+-		rl[i] = GSL_REAL(gsl_complex_cos(
+-			           gsl_complex_mul_real(
+-			             gsl_complex_arccos_real(alpha * cos(angle)),
+-				     (mus_float_t)size)));
++		gsl_complex z = gsl_complex_cos(
++			    			  gsl_complex_mul_real(
++			    			    gsl_complex_arccos_real(alpha * cos(angle)),
++			    			(mus_float_t)size));
++		rl[i] = GSL_REAL(z);
+ 		break;
+ 
+ 	      case MUS_SAMARAKI_WINDOW:
+-		rl[i] = GSL_REAL(gsl_complex_div(
+-		                   gsl_complex_sin(
+-			             gsl_complex_mul_real(
+-			               gsl_complex_arccos_real(alpha * cos(angle)),
+-				       (mus_float_t)(size + 1.0))),
+-				   gsl_complex_sin(
+-				     gsl_complex_arccos_real(alpha * cos(angle)))));
++		gsl_complex z = gsl_complex_div(
++		               		    gsl_complex_sin(
++			           		  gsl_complex_mul_real(
++			           		    gsl_complex_arccos_real(alpha * cos(angle)),
++				       		(mus_float_t)(size + 1.0))),
++				   		gsl_complex_sin(
++				   		  gsl_complex_arccos_real(alpha * cos(angle))));
++		rl[i] = GSL_REAL(z);
+ 		break;
+ 
+ 	      case MUS_ULTRASPHERICAL_WINDOW:
diff --git a/pkgs/by-name/sn/snd/package.nix b/pkgs/by-name/sn/snd/package.nix
index 053c3e55a2e6..1cba97fe5fa6 100644
--- a/pkgs/by-name/sn/snd/package.nix
+++ b/pkgs/by-name/sn/snd/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KTc3QGcrWWNlKmy4HSfiWq6wiu082xpyABITPeu3iEc=";
   };
 
+  patches = [
+    ./gsl-update-fix.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ];
