From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio.unwrapped: fix a broken test with merged upstream patches
Date: Tue, 06 Oct 2026 14:55:24 +0000
Message-ID: <570915.patch.74ba545742aa@nixpkgs.nixlore.dev>
In-Reply-To: <570915@nixpkgs.nixlore.dev>
References: <570915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570915/commits/74ba545742aa91c7d9a769aea9fa116f1fc0cc3e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following:

```
======================================================================
FAIL: test_001_real_laplacian_moments (__main__.test_fastnoise_source.test_001_real_laplacian_moments)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/gr-analog/python/analog/qa_fastnoise.py", line 75, in test_001_real_laplacian_moments
    self.assertAlmostEqual(data.var(), 2, places=2)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: np.float64(1.9929326449590088) != 2 within 2 places (np.float64(0.007067355040991208) difference)
```
---
 pkgs/applications/radio/gnuradio/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index f08bca6a1e64..fee07f5d325e 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -318,6 +318,17 @@ stdenv.mkDerivation (
           url = "https://github.com/gnuradio/gnuradio/commit/d8814e0c3ef68372e5a1093603ef602e2119cd8a.patch";
           hash = "sha256-TQxqsce1AhSjdwaG2IP11QTeOgdJHN6cAAnznBl8eM8=";
         })
+        # Needed for the patch below to be able to apply
+        (fetchpatch {
+          url = "https://github.com/gnuradio/gnuradio/commit/56d230fd33fa2e8d6dc3685c9545589f21a6a1fd.patch";
+          hash = "sha256-N6Y7B1EJKQxWlpu3E7sjNgivva8+x0V2DlBQMXYLXbA=";
+        })
+        # Fixes a test failing due to precision. See:
+        # https://github.com/gnuradio/gnuradio/pull/8181
+        (fetchpatch {
+          url = "https://github.com/gnuradio/gnuradio/commit/aee9fd3f79389c4282a98e8d62c8405c73fd91df.patch";
+          hash = "sha256-UtYAJqqmydGs2EP4JOTGrQ6OgvL/jwGVwlhG4xxj8SU=";
+        })
       ];
       passthru = shared.passthru // {
         # Deps that are potentially overridden and are used inside GR plugins - the same version must
