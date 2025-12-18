From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xsimd: make gamma test patch minimal
Date: Thu, 18 Dec 2025 17:17:25 +0000
Message-ID: <472110.patch.59bf4794ba01@nixpkgs.nixlore.dev>
In-Reply-To: <472110@nixpkgs.nixlore.dev>
References: <472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472110/commits/59bf4794ba011b6331356e6da74c12d4c15332a2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xs/xsimd/disable-test_error_gamma.patch   | 27 ++++---------------
 1 file changed, 5 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/xs/xsimd/disable-test_error_gamma.patch b/pkgs/by-name/xs/xsimd/disable-test_error_gamma.patch
index 49957ea62ed7..5967c1efd8c0 100644
--- a/pkgs/by-name/xs/xsimd/disable-test_error_gamma.patch
+++ b/pkgs/by-name/xs/xsimd/disable-test_error_gamma.patch
@@ -1,30 +1,13 @@
 diff --git i/test/test_error_gamma.cpp w/test/test_error_gamma.cpp
-index 214cbb5..299e5b8 100644
+index 214cbb5..6c30605 100644
 --- i/test/test_error_gamma.cpp
 +++ w/test/test_error_gamma.cpp
-@@ -131,25 +131,6 @@ struct error_gamma_test
+@@ -131,7 +131,7 @@ struct error_gamma_test
              INFO("lgamma");
              CHECK_EQ(diff, 0);
          }
 -#if !(XSIMD_WITH_AVX && !XSIMD_WITH_AVX2)
--
--        // tgamma (negative input)
--        {
--            std::transform(gamma_neg_input.cbegin(), gamma_neg_input.cend(), expected.begin(),
--                           [](const value_type& v)
--                           { return std::lgamma(v); });
--            batch_type in, out;
--            for (size_t i = 0; i < nb_input; i += size)
--            {
--                detail::load_batch(in, gamma_neg_input, i);
--                out = lgamma(in);
--                detail::store_batch(out, res, i);
--            }
--            size_t diff = detail::get_nb_diff(res, expected);
--            INFO("lgamma (negative input)");
--            CHECK_EQ(diff, 0);
--        }
--#endif
-     }
- };
++#if 0 && !(XSIMD_WITH_AVX && !XSIMD_WITH_AVX2)
  
+         // tgamma (negative input)
+         {
