From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jabref: 6.0-aplha.4 -> 6.0-aplha.6
Date: Fri, 18 Sep 2026 19:20:40 +0000
Message-ID: <564693.patch.e56d38da0f2e@nixpkgs.nixlore.dev>
In-Reply-To: <564693@nixpkgs.nixlore.dev>
References: <564693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564693/commits/e56d38da0f2e941f01b0a42f945077f4f546bad8
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jabref/deps.json   | 2101 +++++++++++++---------------
 pkgs/by-name/ja/jabref/package.nix |   87 +-
 2 files changed, 1018 insertions(+), 1170 deletions(-)

diff --git a/pkgs/by-name/ja/jabref/deps.json b/pkgs/by-name/ja/jabref/deps.json
index d8e82ec148f5..10cadd0f7bbe 100644
--- a/pkgs/by-name/ja/jabref/deps.json
+++ b/pkgs/by-name/ja/jabref/deps.json
@@ -1,19 +1,11 @@
 {
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
- "https://jitpack.io/com/github": {
-  "koppor#jbang-gradle-plugin/8a85836163": {
-   "jar": "sha256-lCG/tJqgorl3a7E7I0tU2uJ54twh5GW26r/l4SgUzwQ=",
-   "pom": "sha256-wy8tTwK/IzXbLQH9Gwz/teUyhGO0lDZmvqwaH/ijpRs="
-  },
-  "koppor/jbang-gradle-plugin#build/8a85836163": {
-   "jar": "sha256-EV18C7JMsORCV1SsIU0OAN0RGXwNSxVqHvUUagoFibM=",
-   "pom": "sha256-/UAMODCKxj6CvtciTIXCQDvzZlYH4L3iPe+aI2csWMg="
-  },
-  "sialcasa/mvvmFX#mvvmfx-parent/f195849ca9": {
+ "https://jitpack.io/com/github/sialcasa": {
+  "mvvmFX#mvvmfx-parent/f195849ca9": {
    "pom": "sha256-5nTE66pGjgRswUpwK3guGpZb5iI4/2kmYy+wtGIsSz0="
   },
-  "sialcasa/mvvmFX#mvvmfx-validation/f195849ca9": {
+  "mvvmFX#mvvmfx-validation/f195849ca9": {
    "jar": "sha256-Q3dcLohYshPQP3jWb0/Wh6IENg4CGn9Tl8tVvRHVhO0=",
    "pom": "sha256-MplYnkdrZQ8ptd0PuUqUcWe6SwKaoM4VdOOV1KMAPvs="
   }
@@ -38,25 +30,25 @@
    "module": "sha256-49Y3GBZP75e4crP94UvWCedF5nN3CRI5B2dD71Umino=",
    "pom": "sha256-/+1G4g7Y+U21B6Am4PcD3GYEiA9bDhwmq7flVq7mFSM="
   },
-  "com/autonomousapps#dependency-analysis-gradle-plugin/3.5.1": {
-   "jar": "sha256-jlXMuCOCKMkeeSCCYjmrjsI38llXokViln2oeyQetFo=",
-   "module": "sha256-fQoho8g9jqe9+07AT77Dm4fZvEQgkY0oLcgfXvBU85k=",
-   "pom": "sha256-FTlnlpXM5EdIs9U1FumQktMkui9Zs/cFmWYzEBZ5oC8="
+  "com/autonomousapps#dependency-analysis-gradle-plugin/3.11.0": {
+   "jar": "sha256-0iNXjBTAwKNWCGbgWxSxBjeFP5pIT+GRfw4qX618eKk=",
+   "module": "sha256-DEm9LJ2WramWzBdoIhV1X/JwGN7nk6xRVegneAL+9+c=",
+   "pom": "sha256-x2A1ufXYKsaFkaWp+xj27rg1NwMwt+gbXSXQAyg7daY="
   },
-  "com/autonomousapps#graph-support/0.9.0": {
-   "jar": "sha256-1ec9azC/6AT3g1FWOusgRFBPGYTe+0lAE6d8kbxGkwA=",
-   "module": "sha256-rXM/bX5SD3CwDYicH0r/o9gkSayzYsruX4deUA8rKf4=",
-   "pom": "sha256-XrTG3A4tiU28wWAZuqLJGNh0UJngQQvSjcByJgssLvk="
+  "com/autonomousapps#graph-support/0.12.0": {
+   "jar": "sha256-PGrai78hgWbRYCZVwzN+axdKXfticysEsnFm11np8OY=",
+   "module": "sha256-tMeXDO/AvUVMOJF3EmrUiuYjs0vAIuHKDR2liouKCSU=",
+   "pom": "sha256-ULp0fYgK+9P9cNTWmWWARyv382IYJ/DTEBEUgIIpx4Y="
   },
-  "com/autonomousapps#kotlin-editor-relocated/0.18.0": {
-   "jar": "sha256-wVP+AUmTBGpj98PFiNWRvtk3IUG+LyltNfXbvNBXxoQ=",
-   "module": "sha256-/v+Cd07D4jlcppD0w7kptTGRpWLovTWcAI6hi9+Bw0A=",
-   "pom": "sha256-lnZ7WcXFtgE1DFRhrbA3B+rmD+hFThppqFwAifxamf8="
+  "com/autonomousapps#kotlin-editor-relocated/0.20.0": {
+   "jar": "sha256-yIFeJL5DzqvvJJzsRQ1lG8yrpYRckCURiKos6FMsZzk=",
+   "module": "sha256-4cAZz0Q0wOijqn6RAlBRkRRLB047ANx2KzIsK55llKs=",
+   "pom": "sha256-okqByj2e4rcbTJIUBS0UIjPHUgejdI9Z1BH6gGhULBY="
   },
-  "com/autonomousapps#variant-artifacts/0.3.3": {
-   "jar": "sha256-I1ldOttK0IvZ7Q/YzuSoHsgVljjD2ukogXF4mDOSlZM=",
-   "module": "sha256-1o/fAjfbypGvVzYYCJeMS4UaqkPiLvdRW/v0nFS8tZo=",
-   "pom": "sha256-lGpocou8619zbQJurZmQJ7Py6qjt0RnEWnJT5qlK24s="
+  "com/autonomousapps#variant-artifacts/0.6.0": {
+   "jar": "sha256-4ztmA4Xxi5vqNoFr7ct1R+KY9MTAvlkCqg2Q/1S+hwA=",
+   "module": "sha256-QcAO9uKd78wZTEhFDFDnsU3JgKOrx+UfshVlfGJbQEo=",
+   "pom": "sha256-Lw+QfD7q2sKB3KgLzQ2Obpa/e3yRYm1inj7DOIRFGJA="
   },
   "com/ethlo/time#itu/1.14.0": {
    "jar": "sha256-XPQKsMx3goqyuHWx8+zXHIKV13IZM0dqvC4I/dzqFko=",
@@ -74,8 +66,11 @@
   "com/fasterxml#oss-parent/70": {
    "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
   },
-  "com/fasterxml#oss-parent/73": {
-   "pom": "sha256-SG2NomL0LJwA8+fP/xRxRzNHz8ae3X8GT8lxlN4p1m4="
+  "com/fasterxml#oss-parent/75": {
+   "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
+  },
+  "com/fasterxml#oss-parent/79": {
+   "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
   "com/fasterxml/jackson#jackson-base/2.18.3": {
    "pom": "sha256-1bv9PIRFIw5Ji2CS3oCa/WXPUE0BOTLat7Pf1unzpP0="
@@ -86,20 +81,34 @@
   "com/fasterxml/jackson#jackson-bom/2.18.3": {
    "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
   },
+  "com/fasterxml/jackson#jackson-bom/2.19.1": {
+   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
+  },
   "com/fasterxml/jackson#jackson-bom/2.20.1": {
    "pom": "sha256-DGRn7UyMc5JSTOcDymzj7YhZbuw5DxOwwmTy+WEwilQ="
   },
   "com/fasterxml/jackson#jackson-parent/2.18.1": {
    "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
   },
+  "com/fasterxml/jackson#jackson-parent/2.19.2": {
+   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
+  },
   "com/fasterxml/jackson#jackson-parent/2.20": {
    "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
   },
+  "com/fasterxml/jackson#jackson-parent/2.21": {
+   "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
+  },
   "com/fasterxml/jackson/core#jackson-annotations/2.20": {
    "jar": "sha256-lZov+y1ZFDb1Hxg8alIfyJNHkS9xG/DK4AjN8EXZUxk=",
    "module": "sha256-wHDxTsg1jQlcAurootZcsAzLoOXFqnOwASlDM/5GiXE=",
    "pom": "sha256-TXQMRHjdCNCJ7NxtBjIopVoRp+jkl9pDOPhy+BFXlKQ="
   },
+  "com/fasterxml/jackson/core#jackson-annotations/2.21": {
+   "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
+   "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
+   "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
+  },
   "com/fasterxml/jackson/core#jackson-core/2.20.1": {
    "jar": "sha256-/6tNlX2qJ5bPJMtm0LeKcJDxvL4Xw6RXjwmv+q8TcIk=",
    "module": "sha256-GalAQ0Ic2ahuFUkSnDjBjgs1exQUWuT3Ns2gL4Bch8k=",
@@ -134,16 +143,23 @@
    "jar": "sha256-ArnQIunUdwT/inqFmg2/07KIKoMR63/x4YD3YMzaJxI=",
    "pom": "sha256-r7XLRdQcH542dZCd5P7yQr3BzqRHagY0riD016VEM/8="
   },
-  "com/github/andygoossens#gradle-modernizer-plugin/1.12.0": {
-   "jar": "sha256-JqmsTALI7xFsBfePh8tjOdHrFB1VtyWcimfPztHjNJk=",
-   "module": "sha256-HJZopxNuP0KJnDB4Gj/BlEwmOt+JxD/9Wjq4CyLJWys=",
-   "pom": "sha256-BWin12bwYR/dbcGzCa+cFTQdt60LwDDeymXm7OTeWQo="
+  "com/github/andygoossens#gradle-modernizer-plugin/1.13.0": {
+   "jar": "sha256-8gL2maLVKLgDPx/WZi0WB72m4r62Z1ctL/zG4UW9uIA=",
+   "module": "sha256-h38H6yxuL4XKQX8pGTo6Kn3wtsVGr0qHZ+SHdqMc74o=",
+   "pom": "sha256-buRvUv1Ss0GVIiyjoCw+GK2M8hMhC14qjy5K6xBxwQ0="
   },
   "com/github/ben-manes/caffeine#caffeine/3.2.3": {
    "jar": "sha256-ynDJCl0c4VEYgM6ck9StIhCPYREdPa+R61J2K1cb0Xk=",
    "module": "sha256-jZo7mA6b1wQS7jObJFYxNhezuK4uhon5s8vwZAzVjzw=",
    "pom": "sha256-n3BPkIN5e099DB1chV00zSaNVEzwa0KD1c5CiKz8nuA="
   },
+  "com/github/javaparser#javaparser-core/3.28.0": {
+   "jar": "sha256-04UteEYcAmAuub/BXp/CGtfHZeYBOhttWAml0OfbUwk=",
+   "pom": "sha256-AT3fG+ys6FufJLgMmS7rbxAh+3V7cL/DTR7DfXhMLXc="
+  },
+  "com/github/javaparser#javaparser-parent/3.28.0": {
+   "pom": "sha256-+VPXzvj60JpPGaC/ZedxYZK0gm9yV8E5NDpolMyadaI="
+  },
   "com/github/package-url#packageurl-java/1.5.0": {
    "jar": "sha256-5FVRcncHrMDFasYtVpZDMuoPE41sw2VtmIuTaRUPUkc=",
    "pom": "sha256-Qv30bFNVvLmqCyQNUqydie5yj4yxOG5DEnWIr5FrPgY="
@@ -188,17 +204,9 @@
   "com/google/guava#guava-parent/33.4.0-android": {
    "pom": "sha256-ciDt5hAmWW+8cg7kuTJG+i0U8ygFhTK1nvBT3jl8fYM="
   },
-  "com/google/guava#guava-parent/33.4.8-jre": {
-   "pom": "sha256-oDxRmaG+FEQ99/1AuoZzscaq4E3u9miM59Vz6kieOiA="
-  },
   "com/google/guava#guava-parent/33.5.0-jre": {
    "pom": "sha256-aHGeaHxuTJ/z4P7L73vSCJbw9PezFHQ+0zxy+WJWghU="
   },
-  "com/google/guava#guava/33.4.8-jre": {
-   "jar": "sha256-89f1f2f9Yi9NRo391pKzpeOQkkbCgBesMmNAXw/mF+0=",
-   "module": "sha256-WKM1cwMGmiGTDnuf6bhk3ov7i9RgdDPb5IJjRZYgz/w=",
-   "pom": "sha256-BDZdS27yLIz5NJ/mKAafw+gaLIODUUAu9OlfnnV77rw="
-  },
   "com/google/guava#guava/33.5.0-jre": {
    "jar": "sha256-HjAfDFKsJIsLFP3D0SKDx3JS1Nb0hSHVcufYxMLMSsc=",
    "module": "sha256-d+1CyMiyzru5OsngdUP/ZBiqJL24UXWAz1Mk6aZRCVY=",
@@ -221,6 +229,11 @@
    "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
    "pom": "sha256-FFcIOFAANPwbR8ggXOHJ1rJVwczdLRr9zcv3XomySjM="
   },
+  "com/gradleup/shadow#shadow-gradle-plugin/9.4.1": {
+   "jar": "sha256-QiPAjWXkx+HxILSpbnMZ34/j36ZV3fJmH2C7VtrPkaw=",
+   "module": "sha256-HqvAJjuZ/SRTCqADRTyLH7AoZt4QzYni8VLwAsOrBXg=",
+   "pom": "sha256-W15e5HPddlrSOzAbdIhbRzsrI32zHkFu6/VXSpU6JNQ="
+  },
   "com/h2database#h2/2.4.240": {
    "jar": "sha256-KbcOQnzBxAzcN2KDrbsMxihTBzeXu1/ldh+B/nPVfOA=",
    "pom": "sha256-J69LeAWFazFw1YfgoCyqyT1CH4dc/JSX2/X/1/Mkeko="
@@ -253,17 +266,24 @@
    "module": "sha256-2VLG3ZGntCbD8KUe3D986zSQrAH/GDAVJ63+x6eDfdk=",
    "pom": "sha256-MXodP7cFQDG/6QzKibECSQH9m5/MqZFmws54U7X8e9k="
   },
-  "com/squareup/okhttp3#okhttp/3.14.9": {
-   "jar": "sha256-JXD6tVUVy/iB16TO70n8UVSQvAJwV+Zmd2ooMkZa7KA=",
-   "pom": "sha256-Ye3zxHZOqV8SEsot+8bqXUEzxxxOjEC9JH7IPnxrfOc="
+  "com/squareup/okhttp3#okhttp-jvm/5.1.0": {
+   "jar": "sha256-pqrH8V08LDy9Kvfs9W+XQHFkpgSy24eVKZUOMc6mmbI=",
+   "module": "sha256-sulz7WEYTDMNpU5+YuW6STQLZkh1x8PiLfjvSWB8TXA=",
+   "pom": "sha256-aNCp1oSYz/jQM+gJUKihDamZiE6Y07RMiNDpsAUd4nA="
   },
-  "com/squareup/okhttp3#parent/3.14.9": {
-   "pom": "sha256-tfEB3PLMfzLsPXtovcB4536sGXm7hmTo+H92IojD3OU="
+  "com/squareup/okhttp3#okhttp/5.1.0": {
+   "module": "sha256-9Lg+E7Rr8Q9cccDL82M54X4ttXZwDaNElfulX063g24=",
+   "pom": "sha256-hwO2W8qKgsj6H3DHt4FTtAx5FrKQUS/PmA5/IaZQpzc="
   },
   "com/squareup/okio#okio-bom/3.16.4": {
    "module": "sha256-dJ52meyyZXzaGsemojjaSsTbCBXPJL38gOXMnxB/jos=",
    "pom": "sha256-Z1oFMqkhyPOLkw2SMOYhLFqtaNiDUED2ouLluudzbyE="
   },
+  "com/squareup/okio#okio-jvm/3.15.0": {
+   "jar": "sha256-SD3Dg7EEnSIIkjIqDWpDCEJfCbsFtIxD1Oqp/4KxzRY=",
+   "module": "sha256-mJRUqUrvvClwMoiPE1rNoUqf+0aWDn2EYDkl0mkkHuc=",
+   "pom": "sha256-B45C9oykYT/yWX+8VUHFzleM3MSIOdqJ2nynYFGL+3k="
+  },
   "com/squareup/okio#okio-jvm/3.16.4": {
    "jar": "sha256-IZa5k800272Rnn4B9XpHgbWL7oD4YQYWPih8IDQ6lqc=",
    "module": "sha256-kAjVopVKBoxoSCdPbuvf9IsUpw28aT0zAuCMVwzKAy8=",
@@ -274,6 +294,10 @@
    "module": "sha256-b64CAbCuSKGWBt4Ab/6YQtjQ/CoeQ04Hhc7Ni3Wr5HQ=",
    "pom": "sha256-d07LnSsHlLT7J+eeCHYMpWC39U+qlRm5GDxn/rRfLJc="
   },
+  "com/squareup/okio#okio/3.15.0": {
+   "module": "sha256-EWgmBmzrTTM2p05xcqM3UWF+w0S8UKNPmbDSSVmko50=",
+   "pom": "sha256-LXN4VBFATurDLwRzouB6sVFrmFCpKAzGGgi0eXkMzPg="
+  },
   "com/squareup/okio#okio/3.16.4": {
    "module": "sha256-yEQahybbGk+dTzngaOu0LfalnWR+MqnGHBW1OQ7VklI=",
    "pom": "sha256-CPvpfh4ugVoUyvFv9ayHCFEb713ec51gwHE5UYdtomM="
@@ -282,40 +306,33 @@
    "module": "sha256-88rgCfC2yEL7vFLOd1QsGdGdVu6ZpeVVZH8Lr8nVDPo=",
    "pom": "sha256-H2KMRSg726uM4DwHps+3akeLjdrhgL2PNKusJz5Id24="
   },
-  "com/squareup/retrofit2#converter-moshi/2.12.0": {
-   "jar": "sha256-GbejX6FkCTYH+aY+2BC0scH76cfUXjGWJ3wea+Exfy4=",
-   "module": "sha256-1FNRun8nTshOXqsvdrPOfGPduLpL+KzTHiix0D3Jmu0=",
-   "pom": "sha256-FHYD65pzlqUrotJq/brZw8i0kR9B1MKMV782mtDwYYU="
+  "com/squareup/retrofit2#converter-moshi/3.0.0": {
+   "jar": "sha256-ZGvu0DvXflHa0N9r0FwqOcvIVi2OG5uM+RJkgXgWEaY=",
+   "module": "sha256-6q95+rrp5+RoX5c4jCsBpT45OxD22f+XaCd3pbehA1o=",
+   "pom": "sha256-M1Z1NIxZWjxU06krIS02bpb5ZNHw2yy+DrO0J/dCdPQ="
   },
-  "com/squareup/retrofit2#converter-scalars/2.12.0": {
-   "jar": "sha256-EV60l+rtabOFSyeico6fDzAB/xU0DxXEackw/1lhDHM=",
-   "module": "sha256-vXPboF8M9vxG6Tbq205zOKpgDNs8UDW6k6NypSrk3Hs=",
-   "pom": "sha256-P0n83lXvfTADVn2UYOZ8yjtm3TlSdCbBuUROq4dQJOI="
+  "com/squareup/retrofit2#converter-scalars/3.0.0": {
+   "jar": "sha256-uXzwaSmoDUm8Yy5E8hnPCnGF/Ezuhh7JCtHQ5IIIQCM=",
+   "module": "sha256-gECNEiZVQbMCRDuw++YUb0BqglP+fDdudWulhAujnKQ=",
+   "pom": "sha256-B42x+Kgsb48K0vzzn7ia4bfUf1XQIlGEksToSN1QL8c="
   },
-  "com/squareup/retrofit2#retrofit/2.12.0": {
-   "jar": "sha256-Oy37gruZzTPfldkq1vzXi6fxesgeZ5BOuZH+QEAV0dg=",
-   "module": "sha256-Og+cjvwUlYqFoThkgj+UBCc41gF72euPvGH3EXTM2B8=",
-   "pom": "sha256-pPj7y8g4IBNWfzPnDLCJ7wxl7TJ+DV4EIx99hDTQ8wA="
-  },
-  "com/vanniktech#central-portal/0.35.0": {
-   "jar": "sha256-mJ3cc+/lNAB+Be/yx8MU3ru9OLEgfTOwdBoNmMrcoFA=",
-   "module": "sha256-3ICG1mWG0LrcSgP85vv0IMyZJnz0QZ/Wwwe++UIEvXM=",
-   "pom": "sha256-YVVZa2TixqHcpFMfJMBrqCzsrfF/HNG/iIg9DOYqYYw="
-  },
-  "com/vanniktech#gradle-maven-publish-plugin/0.35.0": {
-   "jar": "sha256-9TrJP++0RWm06G+XlW5ggFj9VSIrCuXUS82tFHThF+A=",
-   "module": "sha256-R6IkODDchPwQ9/ZWbb3+7zqpvDWgMIBGpBEFs/5sdp0=",
-   "pom": "sha256-Bqupfg8WGjoZN2P78jvEb/MYQ0ejYKtMqlcUPbyeFIM="
+  "com/squareup/retrofit2#retrofit/3.0.0": {
+   "jar": "sha256-acai00UbbflUmpP6t0QJTr8HpLDOT0U9bI9XXvD+yaE=",
+   "module": "sha256-PeUoKbiYIVU06G7aJo2kSf/L+VsYcD2lKdmYgyd0hPc=",
+   "pom": "sha256-/BaPqJcZiIc331OurA9JgLP07z5hIeMww2YGHJlrBoA="
   },
-  "com/vanniktech/maven/publish#com.vanniktech.maven.publish.gradle.plugin/0.35.0": {
-   "pom": "sha256-iAGpAS3B+PqnKUcEDWYVpQFg6ftXoHwA9JspwjQ1gZ4="
+  "com/vanniktech#central-portal/0.36.0": {
+   "jar": "sha256-cNofh00Z8B5YtwU09UOd5foXGOK3FpRKgdv9zVGilug=",
+   "module": "sha256-RC1Dhx+ci130DeTZC15WTVa21SlW2K94i3RHfd0+2eE=",
+   "pom": "sha256-LcKW61aJ089lgF3fIWr9+exYZogPSAP25aU9jneZ7w4="
   },
-  "commons-codec#commons-codec/1.16.0": {
-   "pom": "sha256-bLWVeBnfOTlW/TEaOgw/XuwevEm6Wy0J8/ROYWf6PnQ="
+  "com/vanniktech#gradle-maven-publish-plugin/0.36.0": {
+   "jar": "sha256-pa1FlEUDO6ppgKXXK6+wGhs+5/mM+VOXoGvA3QzUk3Q=",
+   "module": "sha256-bcNdxXp3tCkMN1q9LkAucNKrhGkUDYuGwxMfvhKbKzU=",
+   "pom": "sha256-lDiqPyVVlncW11It0orX0aMrdzrpi1szPm1YibRcmWo="
   },
-  "commons-codec#commons-codec/1.17.1": {
-   "jar": "sha256-+fbLED8t3DyZqdgK2irnvwaFER/Wv/zLcgM9HaTm/yM=",
-   "pom": "sha256-f6DbTYFQ2vkylYuK6onuJKu00Y4jFqXeU1J4/BMVEqA="
+  "com/vanniktech/maven/publish#com.vanniktech.maven.publish.gradle.plugin/0.36.0": {
+   "pom": "sha256-FZ4gZXzVQCzC6P1dPpjE4HWpx/eY/zrp7eHLhVPlKj0="
   },
   "commons-codec#commons-codec/1.19.0": {
    "jar": "sha256-XDiB5PVWhV6cUykn7gyd/elMxmdg1YBcAxpZiHBwr18=",
@@ -325,9 +342,9 @@
    "jar": "sha256-avZllfn2p7tYzmZRjWiI1AtUfDZtImLwZnbu4ZUo/2Y=",
    "pom": "sha256-r/ZFxYzUGsUYTZds6O443laU2Zq4dk1u5/FPcOrV+Ys="
   },
-  "commons-io#commons-io/2.19.0": {
-   "jar": "sha256-gkJokZtLYvn0DwjFQ4HeWZOwePWGZ+My0XNIrgGdcrk=",
-   "pom": "sha256-VCt6UC7WGVDRuDEStRsWF9NAfjpN9atWqY12Dg+MWVA="
+  "commons-codec#commons-codec/1.21.0": {
+   "jar": "sha256-TahRy2q/uYv+nrd8Xl/Ef1QU+ii5TiG3/ZpkZwXcFn8=",
+   "pom": "sha256-sjBBa6b1v534/Lbn9KbCa4+w/oXONx0T1YRu03aDCbc="
   },
   "commons-io#commons-io/2.20.0": {
    "jar": "sha256-35C7oP48tYa38WTnj+j49No/LdXCf6ZF+IgQDMwl3XI=",
@@ -337,6 +354,21 @@
    "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
    "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
   },
+  "de/undercouch#gradle-download-task/5.7.0": {
+   "jar": "sha256-+8mtrLZlJ6OeM43t5/tKtxwEfQf2yGuDbpXXiI+Ll4c=",
+   "module": "sha256-E2VOE42mFhYRwkOhaN4wEb1i3R8sEP7Fs8bgG6x02J0=",
+   "pom": "sha256-GueknyaugyKYiuehSxnHB6P/UlDOc6kY98qQADF79zo="
+  },
+  "de/undercouch/download#de.undercouch.download.gradle.plugin/5.7.0": {
+   "pom": "sha256-jWHIbLAezW8Txd9FLrq78rENH10MEICHlR0YR4cOCVs="
+  },
+  "dev/jbang#dev.jbang.gradle.plugin/0.4.0": {
+   "pom": "sha256-mymTU6pUKk1bkSbqVzUxhOYRui6BqSew0LZ/0DwEXu8="
+  },
+  "dev/jbang#jbang-gradle-plugin/0.4.0": {
+   "jar": "sha256-EKBGVq2aC9OGb5BtByKuitliOPqlYBLzVC3jCRcC26I=",
+   "pom": "sha256-pd2vQSYZj4qfcmnke4uA02ONtrsdBZ6+ECSUmjuM+0U="
+  },
   "dev/zacsweers/moshix#moshi-sealed-reflect/0.30.0": {
    "jar": "sha256-vP2qMkmcYojqi201i2ZknAXaif9mHENj1D0z1n5gp7k=",
    "module": "sha256-aZsM1QFQTeLsZSbovXgSLNXUf7K6Zj8h8QEnmoIQ3+A=",
@@ -351,6 +383,12 @@
    "jar": "sha256-h2dZheY30jG1eD0f6gvZR+cSZ79VetyTzj2uyKUZvSI=",
    "pom": "sha256-dgQpbIuuApGPJvekSKGwnzjluw2W1XhuTi3yF2B+9No="
   },
+  "jakarta/platform#jakarta.jakartaee-bom/9.1.0": {
+   "pom": "sha256-35jgJmIZ/buCVigm15o6IHdqi6Aqp4fw8HZaU4ZUyKQ="
+  },
+  "jakarta/platform#jakartaee-api-parent/9.1.0": {
+   "pom": "sha256-p3AsSHAmgCeEtXl7YjMKi41lkr8PRzeyXGel6sgmWcA="
+  },
   "javax/inject#javax.inject/1": {
    "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
@@ -367,21 +405,21 @@
    "jar": "sha256-vlgFOSBgxxR0v2yaZ6CZRxJ00wuD7vhL/E4IiaTx3MA=",
    "pom": "sha256-XBnmhIzFUKlWZPsIIwS8X5/Pe2cvrwOvFjXw6TwmgXc="
   },
-  "net/ltgt/errorprone#net.ltgt.errorprone.gradle.plugin/4.3.0": {
-   "pom": "sha256-M3DiDvMhP/zkf3/aMSZsM+nMo7G39NVBabSCJ3BCZUs="
+  "net/ltgt/errorprone#net.ltgt.errorprone.gradle.plugin/5.1.0": {
+   "pom": "sha256-rKZVdilMFOSuxBJ96eFSRs2sVcYdosWZb/r4SByEosE="
   },
-  "net/ltgt/gradle#gradle-errorprone-plugin/4.3.0": {
-   "jar": "sha256-QvicH1guzQlFlYbT0ZwPqSozIDXkpwtWmajsaoGuwyw=",
-   "module": "sha256-bSsKeAn/3iJ+wVpM8o5okpviKhoSoPVq1eeV1QWPL24=",
-   "pom": "sha256-EAfXkcLmT1vzKAxZKtNZDhrkt23G/cArPZ7VLXEr9Us="
+  "net/ltgt/gradle#gradle-errorprone-plugin/5.1.0": {
+   "jar": "sha256-mFJMxRZwzVHesAdFNb9eo3O3KY6ghmne+VK8PSy7eyo=",
+   "module": "sha256-HYwRUTYlZI2yeHUOYBGJKUnlR2C641ahRc8tz1tSpqc=",
+   "pom": "sha256-tLkH2LgEDm6YXjNOhVUwu13l7iQ+PinXYgjyc0REYQo="
   },
-  "net/ltgt/gradle#gradle-nullaway-plugin/2.3.0": {
-   "jar": "sha256-YN7TaZF/0QYufhQufbQeeA/UPZHIqSG/mJsxEWA+IMk=",
-   "module": "sha256-KrMNKHeFpMJeinsDDDgKYFw+ImxsWNTOqT01ZIEiBUQ=",
-   "pom": "sha256-1zxAoJfOzwxThy4sb7wk9xoyKiRNndHZyOLV+Clsp1g="
+  "net/ltgt/gradle#gradle-nullaway-plugin/3.0.0": {
+   "jar": "sha256-5oSt/pa+LM5ebHdaQJGGhkuph/H0OOLVhyTt21kYPgk=",
+   "module": "sha256-yxvubtbJqkaf8A3d9dSrOv7UD0yFfko3cpl116WwyC8=",
+   "pom": "sha256-m466f0yq9Dyi70cwvGlH2Tl/QXJzm2QAUbZnoIMv4P0="
   },
-  "net/ltgt/nullaway#net.ltgt.nullaway.gradle.plugin/2.3.0": {
-   "pom": "sha256-ZWPgugpVaO1iVoujxFA4kwA5MJjtQuaA3PGNtUaleag="
+  "net/ltgt/nullaway#net.ltgt.nullaway.gradle.plugin/3.0.0": {
+   "pom": "sha256-pIRW4ugaTOlqJw9RFOikXKTGQBw926j18X6Qi5wwJls="
   },
   "net/sf/jopt-simple#jopt-simple/5.0.4": {
    "jar": "sha256-3ybMWPI19HfbB/dTulo6skPr5Xidn4ns9o3WLqmmbCg=",
@@ -397,36 +435,44 @@
   "org/apache#apache/16": {
    "pom": "sha256-n4X/L9fWyzCXqkf7QZ7n8OvoaRCfmKup9Oyj9J50pA4="
   },
-  "org/apache#apache/25": {
-   "pom": "sha256-5o/BmkjOxYKmcy/QsQ2/6f7KJQYJY974nlR/ijdZ03k="
-  },
   "org/apache#apache/29": {
    "pom": "sha256-PkkDcXSCC70N9jQgqXclWIY5iVTCoGKR+mH3J6w1s3c="
   },
-  "org/apache#apache/32": {
-   "pom": "sha256-z9hywOwn9Trmj0PbwP7N7YrddzB5pTr705DkB7Qs5y8="
-  },
   "org/apache#apache/33": {
    "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
   },
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
+  "org/apache#apache/37": {
+   "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
+  },
+  "org/apache/ant#ant-launcher/1.10.15": {
+   "jar": "sha256-XIVRmQMHoDIzbZjdrtVJo5ponwfU1Ma5UGAb8is9ahs=",
+   "pom": "sha256-ea+EKil53F/gAivAc8SYgQ7q2DvGKD7t803E3+MNrJU="
+  },
+  "org/apache/ant#ant-parent/1.10.15": {
+   "pom": "sha256-SYhPGHPFEHzCN/QoXER3R5uwgEvwc3OUgBsI114rvrA="
+  },
+  "org/apache/ant#ant/1.10.15": {
+   "jar": "sha256-djrNpKaViMnqiBepUoUf8ML8S/+h0IHCVl3EB/KdV5Q=",
+   "pom": "sha256-R4DmHoeBbu4fIdGE7Jl7Zfk9tfS5BCwXitsp4j50JdY="
+  },
   "org/apache/commons#commons-collections4/4.5.0": {
    "jar": "sha256-APkyY8JnviAbiuUhtEpxNycbFmiENTQL9inbG6wKWEU=",
    "pom": "sha256-xwD5mOHXpqXArvHUzutrrH0XAt1tbtpzoX1n9dbyRn0="
   },
-  "org/apache/commons#commons-compress/1.27.1": {
-   "jar": "sha256-KT2A9UtTa3QJXc1+o88KKbv8NAJRkoEzJJX0Qg03DRY=",
-   "pom": "sha256-34zBqDh9TOhCNjtyCf3G0135djg5/T/KtVig+D+dhBw="
+  "org/apache/commons#commons-compress/1.28.0": {
+   "jar": "sha256-4VIpRSGEVvNkmjm8Sv1wzkvUZiIVGdun03jyFBpGQso=",
+   "pom": "sha256-Az9MeNYy2ojQ646tl0/BSiZDks6/EqtsaNbOp63wxko="
   },
   "org/apache/commons#commons-csv/1.14.1": {
    "jar": "sha256-Mr4OHnZnMJL10Sy3kL0qy2wqsExOpu/GnqXuF5EcJP4=",
    "pom": "sha256-ld9zUwLAq5LOwForUeInB1jhXwpkGG3mVmLrFI69l/0="
   },
-  "org/apache/commons#commons-lang3/3.16.0": {
-   "jar": "sha256-CHCd101gK3Bc5AF9JlRCEAVqS6WD1bIMCTc0Bv56APg=",
-   "pom": "sha256-4oA4OVbC5ywd6zowezt18F7kNkm31D8CFfe2x7Fe6iw="
+  "org/apache/commons#commons-lang3/3.18.0": {
+   "jar": "sha256-Tu6ujSDAeKu2SwFewVit04OsWBVxzdxFxo8MmuAjByA=",
+   "pom": "sha256-qiVLNztvbUa8ncqGMxsHKoq4brJeqZIf1Dlhg5LpihY="
   },
   "org/apache/commons#commons-lang3/3.19.0": {
    "jar": "sha256-MnM6tLyQtFtj63JnfYhpYQA/1O0RPgexAo+Yd8sqxzU=",
@@ -439,15 +485,6 @@
   "org/apache/commons#commons-parent/39": {
    "pom": "sha256-h80n4aAqXD622FBZzphpa7G0TCuLZQ8FZ8ht9g+mHac="
   },
-  "org/apache/commons#commons-parent/58": {
-   "pom": "sha256-LUsS4YiZBjq9fHUni1+pejcp2Ah4zuy2pA2UbpwNVZA="
-  },
-  "org/apache/commons#commons-parent/71": {
-   "pom": "sha256-lbe+cPMWrkyiL2+90I3iGC6HzYdKZQ3nw9M4anR6gqM="
-  },
-  "org/apache/commons#commons-parent/72": {
-   "pom": "sha256-Q0Xev8dnsa6saKvdcvxn0YtSHUs5A3KhG2P/DFhrIyA="
-  },
   "org/apache/commons#commons-parent/81": {
    "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
   },
@@ -460,44 +497,62 @@
   "org/apache/commons#commons-parent/91": {
    "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
   },
-  "org/apache/maven#maven-artifact/3.8.8": {
-   "jar": "sha256-gTIzqEhcuvl7H5osF873I7Bo9yYKQxnPSVjyIdBLmTc=",
-   "pom": "sha256-PGKRS2E++Q+BwFaN7kCNIlVrTZmoHnqk1yqlxO4r96U="
+  "org/apache/commons#commons-parent/96": {
+   "pom": "sha256-LNMom0TvpTBS2c2vPwVUSDOlIKaC+cf/1AOgC7sVf5o="
+  },
+  "org/apache/groovy#groovy-bom/4.0.27": {
+   "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
+   "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
+  },
+  "org/apache/logging/log4j#log4j-api/2.25.3": {
+   "jar": "sha256-6IZoKSD6D7nW62OV3LTeCIRD+GRsicXlhG4WjjJ/QG8=",
+   "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
+   "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
+  },
+  "org/apache/logging/log4j#log4j-bom/2.25.3": {
+   "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
+  },
+  "org/apache/logging/log4j#log4j-core/2.25.3": {
+   "jar": "sha256-Nit/y2W3OqRsxLxTq/TrIW9ESoO10aA3y2/f/wrp8Pk=",
+   "module": "sha256-ChRnoKtPxLJSc7VVHGCL15UguZ/SgRGgM9M4jwJVYwA=",
+   "pom": "sha256-ysGDRqDJErAmrVF/SE78POgyZ/LPambKhGmRL/GYaw0="
   },
-  "org/apache/maven#maven-artifact/3.9.11": {
-   "jar": "sha256-C/0cEh+QdkI0QxHYHk39k+umwk3HEswK6uJz6yKDMCI=",
-   "pom": "sha256-y+zglxWuimfL5xL4Zn4owZQADFxPO4aGTCorQXjhtTg="
+  "org/apache/logging/log4j#log4j/2.25.3": {
+   "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
   },
-  "org/apache/maven#maven-builder-support/3.8.8": {
-   "jar": "sha256-xCXKFp1nIXJWqNGZEURpH88jNR4JQxiQryQL/u0zuQI=",
-   "pom": "sha256-5yV1kZJC/vDOa4r3vKjVCbySqR74GB/henR7ALSsJLg="
+  "org/apache/maven#maven-api-annotations/4.0.0-rc-5": {
+   "jar": "sha256-H3MlwBoKxaUgbK/wn6OIUgxlBdq4UBePRS0saq09PIM=",
+   "pom": "sha256-KUsXWzHbZT0YahLB+cEqvDDOJNhP0I7Y7nrNP/z/c1I="
   },
-  "org/apache/maven#maven-builder-support/3.9.11": {
-   "jar": "sha256-Wx3hVg7BnExpplX5hkVYiPOgvMPBYMrB8e24feOCX3c=",
-   "pom": "sha256-UON2V0ZTQRRml71/XLz/LOH365mwtWFD0dme2wGWDms="
+  "org/apache/maven#maven-api-xml/4.0.0-rc-5": {
+   "jar": "sha256-NYhRqH7dDd1WakN0cOoCG6hRoEh+xNFIJf8E2wP/WHc=",
+   "pom": "sha256-ipJVq+4mRj+acwxara70LVkUk1mAUJvRZ3f4hfJzLRs="
   },
-  "org/apache/maven#maven-core/3.9.11": {
-   "jar": "sha256-k9PAUj3abIbGYg2eaS59850OLk5M2GAGGowNJ0wq0YU=",
-   "pom": "sha256-3/3uaFH8n5YUk6mCr1pikC3dffxFDiliYxdft6DMXoU="
+  "org/apache/maven#maven-api/4.0.0-rc-5": {
+   "pom": "sha256-YQwETwFZpuFcV57QV5QDJw+/ngDoPtsnaSaxz3f1rKk="
   },
-  "org/apache/maven#maven-model-builder/3.8.8": {
-   "jar": "sha256-KIwprNodJhOMilP/8ybuebvOhwxjyayHbn/owpRARNM=",
-   "pom": "sha256-TZejrh20z6o6m7JYeKm/EwWChhPT6p7PG5EZUu83K4U="
+  "org/apache/maven#maven-artifact/3.9.14": {
+   "jar": "sha256-Hv+nDqy/CqTZStnHsiW+AxzkMX+gfaWeI7ArPk4SMaM=",
+   "pom": "sha256-5mjJNtIv0sEe3/UurHLG5/wTulfJSQlgSL6N6/D5/9I="
   },
-  "org/apache/maven#maven-model-builder/3.9.11": {
-   "jar": "sha256-xMcqzNzYSDMsGjeZVhCmo2nUn9qrxD6F8AIqW3feO6c=",
-   "pom": "sha256-eZJUvq1LRzRvPeMRcjjyNmCEDe5rFUjGJJIsPf4dv10="
+  "org/apache/maven#maven-builder-support/3.9.14": {
+   "jar": "sha256-IQn/gIBG5PizVrEGQGCj8iSwsKrQfszq92lsO9wLIpY=",
+   "pom": "sha256-btGrKiOcWVSwdN2LdecNu6VYZoQOc8U66LH5mjWvt7U="
   },
-  "org/apache/maven#maven-model/3.8.8": {
-   "jar": "sha256-w5JUi8Gj8MahgPiIvSNJYC3lseMAWf4OxG+B7UzhQSk=",
-   "pom": "sha256-jnOB7w/mmO2OAoKuvfL7LoZOSQTDBMJn5vBrfvlBhpA="
+  "org/apache/maven#maven-core/3.9.14": {
+   "jar": "sha256-2wCdV7kKcU7+hsgcelGP67J20Buj2vLzAeOC9lYOilg=",
+   "pom": "sha256-p5Z/s5IZfl+nPHt8P7co93/FD0rX8DZ5wLur7lwBMrM="
   },
-  "org/apache/maven#maven-model/3.9.11": {
-   "jar": "sha256-Fjqllvl2JkOE7+tQtMuKgGCG/WSpt1WtH2kZX+05mK0=",
-   "pom": "sha256-1DNgJiOz9CLlyS6wVg0Q8YcqSXbUUAoKjVdwLCSIWqY="
+  "org/apache/maven#maven-impl-modules/4.0.0-rc-5": {
+   "pom": "sha256-lzSkwzOHhsbmqv59tDdsrQufTt6mPZ78yOnybyBiXzU="
   },
-  "org/apache/maven#maven-parent/35": {
-   "pom": "sha256-0u3UB3wKvJzIICiDxFlQMYBCRjbLOagwMewREjlLJXY="
+  "org/apache/maven#maven-model-builder/3.9.14": {
+   "jar": "sha256-mm9N6xG9b+P4sRA27UbzTN7TsA/GOPJCMnU3v7U8nT8=",
+   "pom": "sha256-dUiFbEE7PvXz01wugSvq6EfdIYCfjl02IdXaLXvc/m8="
+  },
+  "org/apache/maven#maven-model/3.9.14": {
+   "jar": "sha256-aE9XOxs3kzxdYsHCHV2kM1sEn7iz2XVCgVl6ONu8QEQ=",
+   "pom": "sha256-6ZnErg8Sv/dYW//K9bDmy2kibyfSHVQh+krk52d5FSo="
   },
   "org/apache/maven#maven-parent/39": {
    "pom": "sha256-z+SCCqHZauUdHcWw4qncWCxCR4wkyVyoI49UfmC+9yE="
@@ -505,54 +560,61 @@
   "org/apache/maven#maven-parent/45": {
    "pom": "sha256-lP6Gnrm0zp/OOZXQXqhrFoyF2Sf50XvrgUoZYMdtfm8="
   },
-  "org/apache/maven#maven-plugin-api/3.9.11": {
-   "jar": "sha256-jphaVkElZM9ocEDv7YvNOmPqwiAqgkuwHh1eziuHRY8=",
-   "pom": "sha256-mCslMmXQugoXXlaI9ohpUPaSBAClqjjblYcR3yyrtyo="
+  "org/apache/maven#maven-parent/47": {
+   "pom": "sha256-gtARK6GQf/X9E6JIWCnJffZsaoHgdTWaVhpCL30VgtM="
+  },
+  "org/apache/maven#maven-plugin-api/3.9.14": {
+   "jar": "sha256-BiRF7zrpiOJFzKaMzskV3mRwPsYVut8tnWHanubxokU=",
+   "pom": "sha256-dU2FXf5MYFQAYgsMfvhwjJpBPvYpsH8hR2frsVq3+Zo="
+  },
+  "org/apache/maven#maven-repository-metadata/3.9.14": {
+   "jar": "sha256-MH5JILF6j912S1VqdWnem904TWtfP2pj37LvGG8C2io=",
+   "pom": "sha256-nDmdwKdBxQI6KKKjjUpJqABZB4Qxvpmz1FcYMcORX9w="
   },
-  "org/apache/maven#maven-repository-metadata/3.9.11": {
-   "jar": "sha256-+GVfXwBg4AMpRPKiNojRhuFA0hhHSbz6GSf4PNaosaI=",
-   "pom": "sha256-x+WuD38D7GXvXYn40423aPXrdrmSRZ1S6gNZeedrgp4="
+  "org/apache/maven#maven-resolver-provider/3.9.14": {
+   "jar": "sha256-pbw0D/41MlxVoBdi/u43SrsqnisUGR6jnB72RsJ1T2U=",
+   "pom": "sha256-NV2w6j81WhxXVSOhPjH4uf2s5zJHTHSvrmrZD85yLjM="
   },
-  "org/apache/maven#maven-resolver-provider/3.9.11": {
-   "jar": "sha256-tdblKuHs8cti7eIjQjS6MJMUlSQGZIjoRBUYfOR4xYI=",
-   "pom": "sha256-cn6qo/06r4vhp+HyavMyqGOotZy/zvd1M7+tgWM82rk="
+  "org/apache/maven#maven-settings-builder/3.9.14": {
+   "jar": "sha256-HTz1n53Gr3f3oQUq6lmFNbT1mSap/pLOzOPs+1uR/x8=",
+   "pom": "sha256-jKAFMoYKsTx7U5jfCV/DggwiOVXDKXTF1ba8bkU1fGE="
   },
-  "org/apache/maven#maven-settings-builder/3.9.11": {
-   "jar": "sha256-M8luTKWhW3yTGA9rL43rFfUR38Fd2g0rZxyWiyIQiXI=",
-   "pom": "sha256-A4NdGsWrvo8bTZXSr6MJLMVV51ztmclczLxmWpP2Ojs="
+  "org/apache/maven#maven-settings/3.9.14": {
+   "jar": "sha256-DlSS4HE2Vlse9yqYHpl5eZkYPlT1ieAKpgjLrcTLm9o=",
+   "pom": "sha256-pJ1vZDS0DB74tj3M+GFaqVBdI20On+YEXl+VE6Qqrb4="
   },
-  "org/apache/maven#maven-settings/3.9.11": {
-   "jar": "sha256-AmcY1H0Z42DZeIV7xj09wGWIT8LIAVY9iip3tat0zPg=",
-   "pom": "sha256-MG2QRN7t0zMYxjJXzHSfrr+7lkNQaZf8X0vZuw8ChQo="
+  "org/apache/maven#maven-xml/4.0.0-rc-5": {
+   "jar": "sha256-pLetPjQQ4P62Q467YjHI4CRJzQL89kUbrtggAIoQNWQ=",
+   "pom": "sha256-pQMKSVjqpDsGfONgwpcxkL14uknuzOXq828ZaFPvyS8="
   },
-  "org/apache/maven#maven/3.8.8": {
-   "pom": "sha256-6eaacQwJjVAXAdPwqqWnGJ/mfkb2yaeoVyGPpzHScyw="
+  "org/apache/maven#maven/3.9.14": {
+   "pom": "sha256-b0u5VBmGeKUo38iyiHqEzD9UrkoLi3XBkfoosElj5gc="
   },
-  "org/apache/maven#maven/3.9.11": {
-   "pom": "sha256-LL2ZfK9x/nnIAQxEDQ3PcuxdeqNGuJogFxt/G6KJr0I="
+  "org/apache/maven#maven/4.0.0-rc-5": {
+   "pom": "sha256-hRSh6zmY8SItJFgJCcRXbVzw31PUBp27tMptNDE4AvU="
   },
-  "org/apache/maven/resolver#maven-resolver-api/1.9.24": {
-   "jar": "sha256-wM4UhJKYcg3POwn+niY7PFdtLWzUPGH4qp1hF+BOXkc=",
-   "pom": "sha256-l8SXIIr+AH4RaWyd6qLjAi633lup8gFn5Fmut31izOc="
+  "org/apache/maven/resolver#maven-resolver-api/1.9.27": {
+   "jar": "sha256-qJXSIig2ZqcyDdx2YV4uk6Qfq9k86aa/nd7jknK7h7Q=",
+   "pom": "sha256-mNwDH3Xyybfv7vNE4cdLs9AJxYTjboKg7D0mPSv+83M="
   },
-  "org/apache/maven/resolver#maven-resolver-impl/1.9.24": {
-   "jar": "sha256-PNiO3aAMRiQs2+V677R3A1GdF22eilADM94V+vQbDh0=",
-   "pom": "sha256-y8obSJX+EOzxzESJZ9Ipmc57LcQ+X5JITmhHmqX3Gsg="
+  "org/apache/maven/resolver#maven-resolver-impl/1.9.27": {
+   "jar": "sha256-KV1I6iqLs671GIiWfxBftiUZl9ER8Twy0okZ/ZsclR4=",
+   "pom": "sha256-zptH6K61jkbf0F64/Q/j6/4VKgb/DyO7QhJ9FXbNaRQ="
   },
-  "org/apache/maven/resolver#maven-resolver-named-locks/1.9.24": {
-   "jar": "sha256-oiKwpcpMFF6OD0UgeiO8zhi9vh8cmA5On7MyWR7oyRo=",
-   "pom": "sha256-8iwbqLfBWBbICF8SxkAksDy6yyqQhYjCZ2R90GfuVBo="
+  "org/apache/maven/resolver#maven-resolver-named-locks/1.9.27": {
+   "jar": "sha256-s57NTamP2sUGjm9dFpEKcfTk1I6V4X0Qf2YD4Y8rP98=",
+   "pom": "sha256-Qe8scXDrBnLLe8l8qnZbrVOG1J2Tu+iuQwiHI4yOZpo="
   },
-  "org/apache/maven/resolver#maven-resolver-spi/1.9.24": {
-   "jar": "sha256-4xU5BukzM8EG7hi6u3K6eYTMsV6RFuoI+IxxuNk4fgE=",
-   "pom": "sha256-9vaT+F3z+UaVsrehzg/4nKm0sfGGHY9UvdUr/AU9ekk="
+  "org/apache/maven/resolver#maven-resolver-spi/1.9.27": {
+   "jar": "sha256-HKsC9FvFjV9NjghOrwMvE+oaX8kCHYvXT4Ng67ZZPlo=",
+   "pom": "sha256-xjEONgu1tUOqDHpokrGOlkrdb+rzkXrIjIUmTtN3xnY="
   },
-  "org/apache/maven/resolver#maven-resolver-util/1.9.24": {
-   "jar": "sha256-rrfndqjEexwxeiWB8pniUlsETLir3jEWTpcLu++rErE=",
-   "pom": "sha256-cvuSA2Vsn88Ye1mWj2x2o1MgCf6PJA1K0Rdk9Lo+nfM="
+  "org/apache/maven/resolver#maven-resolver-util/1.9.27": {
+   "jar": "sha256-dKElSPDWqtE8coZmKIwegSAcJL0Fu05OyMFVhRezeac=",
+   "pom": "sha256-srPHd0zcYYh9qBS0IzjJQhururmx6Hw+ZJOIX/2lMjE="
   },
-  "org/apache/maven/resolver#maven-resolver/1.9.24": {
-   "pom": "sha256-atIVirfqkR1OC2a6ODj45bHWtasxchdw2RTQ6HcdKRc="
+  "org/apache/maven/resolver#maven-resolver/1.9.27": {
+   "pom": "sha256-iSS0FxHM4Fj4PEbXmtg9bgTtzxPtVjHsERNWVuC4f1Y="
   },
   "org/apache/maven/shared#maven-shared-components/39": {
    "pom": "sha256-F+gTiNiLphxAVUUOyQoy7jCs0H9G3G4x4Ja45Tc19LI="
@@ -576,26 +638,26 @@
   "org/codehaus/plexus#plexus-containers/2.2.0": {
    "pom": "sha256-dD9C2WfQKCbuefBgEQji3usR3T5q3ST8XydYsbaGNOw="
   },
-  "org/codehaus/plexus#plexus-interpolation/1.26": {
-   "jar": "sha256-s7VBLOF4iRA+pWS838+fs9+lQDRP/qxrU4pzydcYJmI=",
-   "pom": "sha256-4cELOmM1ZB63SmaNqp7oauSrBmEBdOWboHyMaAQjJ/c="
-  },
-  "org/codehaus/plexus#plexus-interpolation/1.28": {
-   "jar": "sha256-qyqHFVcEOKLkFk2FrT6NSJ6rw46lCTwuuKt/WEA1NbU=",
-   "pom": "sha256-D0ZlyUPfJpLXXii2skkjqxj/ADabjH9eukvt7wfk7NQ="
+  "org/codehaus/plexus#plexus-interpolation/1.29": {
+   "jar": "sha256-CI1ETbzt+zhGMNhoZpfs48QB1vM8j4s6pyWeocaZaHg=",
+   "pom": "sha256-zg1WNCl7seBl3d/ciipWdXF8COj0eD7c9YFUNxFRaTg="
   },
   "org/codehaus/plexus#plexus-sec-dispatcher/2.0": {
    "jar": "sha256-hzE5lgxMeAF23aWAsAOixL+CGIvc5buZI04iTves/Os=",
    "pom": "sha256-myi7MHAXk4qU0GyFsrCZvEaRK4WdCE+yk+Vp9DLq23w="
   },
-  "org/codehaus/plexus#plexus-utils/3.3.1": {
-   "jar": "sha256-S1cPzb5aiU8knS65uSk1ipyIw+VI0ieoABBGGTAiLyo=",
-   "pom": "sha256-Xlg4eN+QW18zojDvaQpSuPGdq5zIkr7e4Gnz2K9Olgo="
-  },
   "org/codehaus/plexus#plexus-utils/3.6.0": {
    "jar": "sha256-J+8TDjLCNgkOQI+1SY2Uy56ibRQHD7HImF1ge2LQmNE=",
    "pom": "sha256-YTgwBIFHHH/mrrEV+RKWH4huGkbunCvShBtlGEgk2ig="
   },
+  "org/codehaus/plexus#plexus-utils/4.0.2": {
+   "jar": "sha256-iVcnTnX+LCeLFCjdFqDa7uHdOBUstu/4Fhd6wo/Mtpc=",
+   "pom": "sha256-UVHBO918w6VWlYOn9CZzkvAT/9MRXquNtfht5CCjZq8="
+  },
+  "org/codehaus/plexus#plexus-xml/4.1.1": {
+   "jar": "sha256-4JsfzEbadEoOTavnA/KHzhM7Yx6pXG4aioLrrSsaKBU=",
+   "pom": "sha256-z4hxHMW/kIkzRxDnJ2FglUB88EuWg3Vnfg3aqYqlfg0="
+  },
   "org/codehaus/plexus#plexus/16": {
    "pom": "sha256-aNTu1lo9u8NC7YDdE4++nGfLf7TCq8T1IBzbW59kWGg="
   },
@@ -605,8 +667,11 @@
   "org/codehaus/plexus#plexus/20": {
    "pom": "sha256-p7WUsAL8eRczyOlEcNCQRfT9aak61cN1dS8gV/hGM7Q="
   },
-  "org/codehaus/plexus#plexus/5.1": {
-   "pom": "sha256-o0PkT/V5au0OpgvhFFTJNc4gqxxfFkrMjaV0SC3Lx+k="
+  "org/codehaus/plexus#plexus/24": {
+   "pom": "sha256-iaG8eeRsNasQi34hW7LFwhX/jzrxrjz++C2aKzOwbFE="
+  },
+  "org/codehaus/plexus#plexus/25": {
+   "pom": "sha256-+qeUfCAglnrQySslnun6Nh0F6QzQNtF8NwmLse2uo6M="
   },
   "org/codehaus/plexus#plexus/8": {
    "pom": "sha256-/6NJ2wTnq/ZYhb3FogYvQZfA/50/H04qpXILdyM/dCw="
@@ -619,31 +684,27 @@
    "jar": "sha256-mJNIzG04VimjzLc11FCw8PAiFny3AsL8sObyvdmJ3ec=",
    "pom": "sha256-7CoPqkYkAWvfNEvI4fItXgv793Q8DxWnUhMUBhLQw7E="
   },
-  "org/cyclonedx#cyclonedx-gradle-plugin/3.1.0": {
-   "jar": "sha256-OTJUHCikD2bqsO/zc0GFVsn1+cSeUx/FPq3p1omxUzs=",
-   "module": "sha256-cwK7mMFmJIdyH2JUWThMsSwY9sQlg2Lr+G+XqNTfcpI=",
-   "pom": "sha256-JxJ5LudnqlkYFEuKnzuZCig3v5h9oAZj1tmi8yWApns="
-  },
-  "org/cyclonedx/bom#org.cyclonedx.bom.gradle.plugin/3.1.0": {
-   "pom": "sha256-gS6ychNdCtFa6/ehS3ydwMYD+kxnLR+C62Mq/olOcvk="
+  "org/cyclonedx#cyclonedx-gradle-plugin/3.2.4": {
+   "jar": "sha256-d33+l2+IIUlHzTKldz0id5SIzdX5KXdIjFP4wKOGUrs=",
+   "module": "sha256-7+NzS8W145C33dXMfoalrKGgN3U040IJYvCTEyfIjRA=",
+   "pom": "sha256-KrMr9TQT+XCkZcsCw7/oAAW7ZbelMHbatxWD6FYb+Uw="
   },
-  "org/eclipse/sisu#org.eclipse.sisu.inject/0.3.5": {
-   "jar": "sha256-xZlAELzc4dK9YDpNUMRxkd29eHXRFXsjqqJtM8gv2hM=",
-   "pom": "sha256-wpdpcrQkL/2GBHFthHX1Z1XaD6KGGDROxOUyeBBpbXE="
+  "org/cyclonedx/bom#org.cyclonedx.bom.gradle.plugin/3.2.4": {
+   "pom": "sha256-mo44HSNpKItsMZizBi6AmSKavdr9Ckm+tjH9mZ6ge5o="
   },
-  "org/eclipse/sisu#org.eclipse.sisu.inject/0.9.0.M4": {
-   "jar": "sha256-HL16llpeKp6oI7qzEZYqTlqlwkBwW9utWlK0D/36EAQ=",
-   "pom": "sha256-M5ZrOr0SkIABtwdojft8CZCLHoZVbcP6wehRIqaG8Fk="
+  "org/eclipse/ee4j#project/1.0.7": {
+   "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
-  "org/eclipse/sisu#org.eclipse.sisu.plexus/0.9.0.M4": {
-   "jar": "sha256-uQV5vGUurHMxQ24KJVM/zhQTC5xuAV8t06PUuwfpQrc=",
-   "pom": "sha256-kLS+enHJedDE3qIMIKKOuedqKd9oq5AYzwEQGaPk9WI="
+  "org/eclipse/sisu#org.eclipse.sisu.inject/1.0.0": {
+   "jar": "sha256-OrjXv+aPO27JXBoKR+Yo7byddukGNMsKC6Eh+7EbjkI=",
+   "pom": "sha256-6g+5Pa/sit3iGM4qEfD4Tr7CuCLB2b6LLtnNYe1lTPM="
   },
-  "org/eclipse/sisu#sisu-inject/0.3.5": {
-   "pom": "sha256-XzLsq5yPbf8fnkG4U+QNjyOiUIIZFU72fMANRVb19d0="
+  "org/eclipse/sisu#org.eclipse.sisu.plexus/1.0.0": {
+   "jar": "sha256-hltTAANPwIx5AhXX2X8UGRTJMhkb75M4p9zvWJ91Nuk=",
+   "pom": "sha256-+b0zi+cNS8TY8/EM36t7rsCJ/Ts+8QE9TKZMTn8hY9U="
   },
-  "org/eclipse/sisu#sisu-inject/0.9.0.M4": {
-   "pom": "sha256-DIKclkHMrIcNfX/wEsu62ER+kS65om0NcoPwnLpEwNk="
+  "org/eclipse/sisu#sisu-inject/1.0.0": {
+   "pom": "sha256-mGVqqaSEEHisfv3irn/aqHckwfUEr+p6QVGs0+0Gb8I="
   },
   "org/fusesource#fusesource-pom/1.12": {
    "pom": "sha256-xA2WDarc73sBwbHGZXr7rE//teUxaPj8sLKLhOb9zKE="
@@ -665,98 +726,105 @@
    "module": "sha256-YZDPDkLmZMEeGsCnhWmasCtUnOo0OSxnnzbYosVQ/Lk=",
    "pom": "sha256-m8SLSeQi2e2rw5asGNiwQd/CIhLX+ujjVmfShdSBApo="
   },
-  "org/gradlex#extra-java-module-info/1.13.1": {
-   "jar": "sha256-u7wZoNvtKQxcMt17/vhxh+Qn/yGBqKfkcA3XtXrOQbM=",
-   "module": "sha256-lQeTGglcI3ZzTFxnOo/zK7qBerkAQAivjFdihR1/YaY=",
-   "pom": "sha256-i4Q6pFeUxi2dsJOBdGrchkKKphFx++KSAqld7WzYN6A="
+  "org/gradle/toolchains/foojay-resolver-convention#org.gradle.toolchains.foojay-resolver-convention.gradle.plugin/1.0.0": {
+   "pom": "sha256-8TMkmhh1Suah0nAdANhJsa+6ewaD3bX8GxinAHHOwvo="
+  },
+  "org/gradlex#extra-java-module-info/1.14": {
+   "jar": "sha256-emjD5kKWPAo2cMnpJnRQb9WBlIeGaU3klacyr1Dvrfo=",
+   "module": "sha256-yVvdMIOk/I/E0Uzd1Td+QisH2DLPjphqmWD4tHXlt+8=",
+   "pom": "sha256-gTWpYg5njgE+wBXUVUtnZ/t0QPg91KOwNYszyYoGc04="
   },
-  "org/gradlex#java-module-dependencies/1.11": {
-   "jar": "sha256-X8Xms6XNhFnmfO4hm6M5qq8cZvtAV/PCuxGgnZGZDeU=",
-   "module": "sha256-fhNlSHgJgj3QsW1doKyZf9PmtrTephg58fHm8x/4D7A=",
-   "pom": "sha256-N/yzpQhcQ/1cjVNvUU1LPju4WQtv0HNKcUL4i4NpWOA="
+  "org/gradlex#java-module-dependencies/1.12.1": {
+   "jar": "sha256-ObevFGd6Rs1utOVSygEOgpXJpwCjQJKsxWpblKEtmtc=",
+   "module": "sha256-nTafWvjyzV3+fq9MGjEVyCvQJGWmrB9NzZvc8W7hnAk=",
+   "pom": "sha256-R+45zY24FxnltR+8fKS4XB5By4t7/nFweWkDpD1Y6uk="
   },
-  "org/gradlex#java-module-packaging/1.2": {
-   "jar": "sha256-OYhi3QQLcnd1LnptEgug8mHIG2gQ352+wiSQLsyJABs=",
-   "module": "sha256-shcObdBLh6Jc2FPHPbMUPknQWsTxsNwXj/AIc+1qfyo=",
-   "pom": "sha256-oIxyBX9Jmj68iOVJaCcC430yJZpcuQM8EbTrLebfr00="
+  "org/gradlex#java-module-packaging/1.2.1": {
+   "jar": "sha256-ycCnzPjsWKRhgVNNuD3I8IqlKCYeGciteyANxhvlPZg=",
+   "module": "sha256-QpGd4o07gZRS+o504PPBCFzBeYBBuHEuRWb9sH5ZOXQ=",
+   "pom": "sha256-qjgwcMiqZWHtFG3zgDNpfd6F2Ol7BNmHq6PZhTl5jVA="
   },
-  "org/gradlex#java-module-testing/1.8": {
-   "jar": "sha256-VGnTdoQTLIykKPjhCa0cyuKFqRe+7VtIBqO7zyQxHh8=",
-   "module": "sha256-YzjMz5Q6yRPtywfwD6LBCmb/0dTjBFI9TK52iA3sUO4=",
-   "pom": "sha256-oQB1HIxCz13s7vaVQ/rNEY7eC3O/zf1kydIvPuJoPMA="
+  "org/gradlex#java-module-testing/1.8.1": {
+   "jar": "sha256-USrQKl1VmySHYq6VAqLpHp7pYwHE5DSSqZu72KJqFEU=",
+   "module": "sha256-iU/C4bcpuY52RSuwcQnkD378cl5OVnR/2RiqieUHuJU=",
+   "pom": "sha256-1KpFRuz1yghKKrSdUdUX7uXBH9QxDbFIYI89zRlq+AA="
   },
   "org/gradlex#jvm-dependency-conflict-resolution/2.5": {
    "jar": "sha256-ZTyhRdbI9h4nbrIw3yr3htxWZaCqyXOi3tdd4gw6170=",
    "module": "sha256-wbliVk8tJ7IJc4FOQbiw8FT9nJ02tDZRaEHjLGYQuog=",
    "pom": "sha256-x/+x9Yt+AWImYiG5T75j1jb1NciBIO8QnjOMgWJ/0uA="
   },
-  "org/itsallcode#openfasttrace-gradle/3.1.0": {
-   "jar": "sha256-+HhFKm0fhNF7qz+Kw7tlqTcsICHWIqvFneXWLdSgtYM=",
-   "module": "sha256-d0ZoU6p1UmoOgfNd/L+ajNirN1VtECjp2ynTTxqNiYA=",
-   "pom": "sha256-XShXv9jMoup108QDpDZ8MFdk4+g1d2xkPbod/55VOgo="
+  "org/itsallcode#openfasttrace-gradle/3.1.1": {
+   "jar": "sha256-ljEkNkGvAC6y1i2TCQiVNl+OPUCQ7M1INj4iDSPh6L8=",
+   "module": "sha256-BVhQHwHaQ1mdFrOdvKC55s0J1/3lynLYuQEceawnDyE=",
+   "pom": "sha256-6xLE9Jq3hTMM6xcUXCb4DtJjFg6UasiuVWBY2pi7REc="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-api/4.2.0": {
-   "jar": "sha256-MzW4gHL21KRSs1iYtxfQnvseCY8gnvx1UEFKiQQbnP8=",
-   "pom": "sha256-WQkxMg5ocUXabU6u5NX8mJJzYKVh/IuW4SFsBOZfDSc="
+  "org/itsallcode/openfasttrace#openfasttrace-api/4.2.1": {
+   "jar": "sha256-x5ZEBZXekM8/NDB8ztn5GXnSKiLIv1OCpABhhTM+HZQ=",
+   "pom": "sha256-dKoR7Hm/ySVGtJd5BDpgxfEeq9OirI2CTxkHElV3KOU="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-core/4.2.0": {
-   "jar": "sha256-WixoOlEA/WpcNks4EgeP7aij6JZvqEgtVKeojjbP4qI=",
-   "pom": "sha256-viYGcz/No2w/q5oY8l6hcPSyA8M3fLZCYTtRTdycZJk="
+  "org/itsallcode/openfasttrace#openfasttrace-core/4.2.1": {
+   "jar": "sha256-tixrFkcJBAlF78o2JJNQ8KE16y2D8et12T6IROah5E4=",
+   "pom": "sha256-dG+eLeuIuj0TobS6y99RoQcUDSaYYgfxCXG35VrXDXA="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-exporter-common/4.2.0": {
-   "jar": "sha256-VH6USIvgBqFwkS6EGPqSRcRSVGHCxEzexoWsyxv43VE=",
-   "pom": "sha256-Wk8gUIBgv9sMW8iDC0d5/3mtn/ey3kAe01BxKsYPJAY="
+  "org/itsallcode/openfasttrace#openfasttrace-exporter-common/4.2.1": {
+   "jar": "sha256-OYtTVHFG/GNuBR+9exJnrtFGip3U42lKUfIvZIqWkjI=",
+   "pom": "sha256-uXreEsZ7LRxxQdkjk2s/AjlLUbNQWXr1zvVpiwm3j3s="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-exporter-specobject/4.2.0": {
-   "jar": "sha256-+NBqC4Xj5a4TC8qtpnYAhvM66WedZCVlq/hy8o4QKtA=",
-   "pom": "sha256-a7ltij9RXDFlJazmsvW8VyoFuxMj0jVaGDTwCYJf4qo="
+  "org/itsallcode/openfasttrace#openfasttrace-exporter-specobject/4.2.1": {
+   "jar": "sha256-WwbQDP/rHlRvCjxjHnj6MtuyegxWX5jwBDdmneacT/s=",
+   "pom": "sha256-sSstZqK1Py1sHc/T2lt3ctxkked9I0A8w0Djbo4SSlk="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-importer-lightweightmarkup/4.2.0": {
-   "jar": "sha256-AlH+WaVei9L8jRsuDGr6JAfETfn/0olGI7kQNDLZCY0=",
-   "pom": "sha256-mQ6S55kd5CM2dyI3CJ/7FaF3hTKl7sKJ6aDrXhktOtw="
+  "org/itsallcode/openfasttrace#openfasttrace-importer-lightweightmarkup/4.2.1": {
+   "jar": "sha256-578fGf+YvwMLnDFRrdGIRIvUj62A+skT67F7bd4haqc=",
+   "pom": "sha256-UxlAVJnJeAWMc6r3aGmEoGkaC84X2sowIxqo2P7WVyQ="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-importer-markdown/4.2.0": {
-   "jar": "sha256-5wTq138hAjB4sb2XuRuvY9d6RijLb8GWm91HsZWbf1s=",
-   "pom": "sha256-RYJiQXej+PBYJ1MjbVYVmj/z7W5J+aWf6zjE72CL4j4="
+  "org/itsallcode/openfasttrace#openfasttrace-importer-markdown/4.2.1": {
+   "jar": "sha256-m1K57JneBvlKfrfQgv07Mhmnr9Td7V9w7gKS3fKrMYg=",
+   "pom": "sha256-+6eKqYOMc6t6i6HR+usAtbaIUVKvCVuULgmsqCOQido="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-importer-restructuredtext/4.2.0": {
-   "jar": "sha256-K12/bY+am+W7e+W7E7OfWQIjTZ5cB0pqRLIzo9r8beY=",
-   "pom": "sha256-l5JPGsKAXqN7aZMCOZRFQZr30Me6ZRdc0YZe16Jd/3U="
+  "org/itsallcode/openfasttrace#openfasttrace-importer-restructuredtext/4.2.1": {
+   "jar": "sha256-p2XosDFIhltGD1i17H81wH4GSqEC1aD5azyaQYmjku8=",
+   "pom": "sha256-oP00ipQrJoU9wCKy2Muvp0JIj10nmCqJLbGiSThPEhY="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-importer-specobject/4.2.0": {
-   "jar": "sha256-iQaM3Rj+wfIpY02Qo+v1Vvd0aYz+qlXnA8WY9xtHGrY=",
-   "pom": "sha256-kjFtykJIz5z6sA4bMSZOnVPuTQXGK5p1VjdRBq6hCgM="
+  "org/itsallcode/openfasttrace#openfasttrace-importer-specobject/4.2.1": {
+   "jar": "sha256-DYCb1s9GbbZfu+UpgdcViDwCjaom3ldePoagc5YUA2A=",
+   "pom": "sha256-nwzySq+hY3dZz6bvsqVyZljlv/hlIB5RnjeGjSH2LvA="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-importer-tag/4.2.0": {
-   "jar": "sha256-0Yx816EkW5lDHyVlNbnGuBVISoipun2ogPSAXQL18rM=",
-   "pom": "sha256-npeaEFmugMP5KnpLEHL4sWWJkaXcl5X/hNqU1UU0hBw="
+  "org/itsallcode/openfasttrace#openfasttrace-importer-tag/4.2.1": {
+   "jar": "sha256-bG+b+rDOItiW7PbRSvclQY4Nx9auR3AFD4D7I4rw7sk=",
+   "pom": "sha256-sBkmT0EKo06gOuEEWdslMACdv0gJ5YC4ltgV+YW9q0c="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-importer-xmlparser/4.2.0": {
-   "jar": "sha256-opZJ3Sr5wVsnTZVXL9xjy5aHBk05PI/kSdRXeQL+mHQ=",
-   "pom": "sha256-ot+m03GU19iu04SEr+hEh7fgeJMAUw75gnRwuTjuVx4="
+  "org/itsallcode/openfasttrace#openfasttrace-importer-xmlparser/4.2.1": {
+   "jar": "sha256-vzGIEDoPfuxxh/382ICUhs8haQ4RLD8CdZcLOMsZPNQ=",
+   "pom": "sha256-3tOcL6Gr469kRaZb45N0z+dCpQh4EtSC32P9T1RwnKk="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-importer-zip/4.2.0": {
-   "jar": "sha256-vpKIMzkmhWZ0Tj6CyUZWugplwJZMooZoUya5K8FoS2Y=",
-   "pom": "sha256-uydHSx5qXd6Pp3dVlExlsmxrr02KLpDN90iiNqOvNPg="
+  "org/itsallcode/openfasttrace#openfasttrace-importer-zip/4.2.1": {
+   "jar": "sha256-Hhjq4hnv1Vo5YAW7AI49quzdqXgkroYupKgkl7C86Zw=",
+   "pom": "sha256-C4Bp8y+oQ2JFpLiyJA8lkGCWAEN4m6h9N5WaBPs8J08="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-reporter-aspec/4.2.0": {
-   "jar": "sha256-bW1zBKiwOELgN/Ijheim8KchPSn1RMcNvkhCfMspf4o=",
-   "pom": "sha256-7rjNxD7bbGfdVciL6JoPgoxIoHfU0BlTtPHJVEoXM24="
+  "org/itsallcode/openfasttrace#openfasttrace-reporter-aspec/4.2.1": {
+   "jar": "sha256-pW4DmpXcYWiGnJrtM/fOpZF54HdbM59p5JwnsqEfHhU=",
+   "pom": "sha256-sxAHMhzummztfT6ivpIWmzeOhoUgGFXu0D0PJksSsYk="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-reporter-html/4.2.0": {
-   "jar": "sha256-FseEOTac+r6zsZiVt/xr8+3i3NpT8m1QGQgtnBH5l0Q=",
-   "pom": "sha256-HwVM+Djr7OP2qf8MetqCsltDn1ZYNyHn0LovekXLG0g="
+  "org/itsallcode/openfasttrace#openfasttrace-reporter-html/4.2.1": {
+   "jar": "sha256-DFIS9qghO4F58M58G7fcMaXbrRneytGQ480I98cCwOs=",
+   "pom": "sha256-oz3ljII0mPoZBFbBVsUUQOTmqkPMjOrzDpnhoPnWROw="
   },
-  "org/itsallcode/openfasttrace#openfasttrace-reporter-plaintext/4.2.0": {
-   "jar": "sha256-wY0d/ne4MVNNiXlMllybS8nC5avPwa7q/0Xa55Qn1X4=",
-   "pom": "sha256-Pui7RooS1CdtsMqNyf3PyUxmpjiyqJkcU7iN53KwtU4="
+  "org/itsallcode/openfasttrace#openfasttrace-reporter-plaintext/4.2.1": {
+   "jar": "sha256-WQU2YBsw3qhLAgfLH82JMNy1HckuJkNH5f7UAfxgjIs=",
+   "pom": "sha256-tyUWyI5qNqtoS+akkVIcW2gJTg8C+BIGYwnZhbaW4LE="
   },
-  "org/itsallcode/openfasttrace#openfasttrace/4.2.0": {
-   "jar": "sha256-YF6lMDAQa3i/ZmnGYLCEUygbdm/gVXnIv5WKkWb7uT8=",
-   "pom": "sha256-7MoUraq4v25ugOZn/RZZXsFBlsYcRo23zwQrqkfoLPE="
+  "org/itsallcode/openfasttrace#openfasttrace/4.2.1": {
+   "jar": "sha256-K0iH+M8lmK8zkgyrANVUBmg9cC6H7K7pp+Uqo3siT18=",
+   "pom": "sha256-B/fb1bBoP/J+7fRfLI7FdZl8/O5f1F/pt8D2E6OhEcA="
   },
-  "org/itsallcode/openfasttrace#org.itsallcode.openfasttrace.gradle.plugin/3.1.0": {
-   "pom": "sha256-Ef/Blu/sloiaL31795aJvhbZ/A2YHApaZVFSX27ofTg="
+  "org/itsallcode/openfasttrace#org.itsallcode.openfasttrace.gradle.plugin/3.1.1": {
+   "pom": "sha256-Jr2e3CjJoJGft4UWWPYhiOcoOyit1Ph/avcy+R9Gji0="
+  },
+  "org/jdom#jdom2/2.0.6.1": {
+   "jar": "sha256-CyD0XjoP2PDRLNxTFrBndukCsTZdsAEYh2+RdcYPMCw=",
+   "pom": "sha256-VXleEBi4rmR7k3lnz4EKmbCFgsI3TnhzwShzTIyRS/M="
   },
   "org/jetbrains#annotations/13.0": {
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
@@ -780,8 +848,8 @@
   "org/jetbrains/kotlin#kotlin-assignment/2.4.0/gradle813": {
    "jar": "sha256-pdKcP1fiG5Apq5e+lRsDxZmCkuccJnXEMHv+KkM3MQc="
   },
-  "org/jetbrains/kotlin#kotlin-bom/2.0.21": {
-   "pom": "sha256-1Ufg3iVCLZY+IsepRPO13pQ8akmClbUtv/49KJXNm+g="
+  "org/jetbrains/kotlin#kotlin-bom/2.2.21": {
+   "pom": "sha256-qtACdiJ5Q3MlciPxPZHFon2pizGcArlFut4FVG4W/zI="
   },
   "org/jetbrains/kotlin#kotlin-build-statistics/2.4.0": {
    "jar": "sha256-zZacykIuFEd04opr5Rsjae5F33ZTh358B0mDXCvW7yA=",
@@ -854,9 +922,12 @@
    "jar": "sha256-7FKjYD8cfNo+CPkF2immI9YkQSL+bPMj2+2FBNkwJwk=",
    "pom": "sha256-e7NAqXtcsOLoczpca2/MiEcU01GzFidXGdViwujIY2M="
   },
-  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.2.20": {
-   "jar": "sha256-hSTqyQ9+jg8TZog/LGyCDJO/ph3z12hXyNPoA89nMV0=",
-   "pom": "sha256-e2qAtqLSZ2oEIvaWg4EyMVQlUfYbMgxochz7nh9ZCdA="
+  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.2.21": {
+   "pom": "sha256-TLa9Xeiu1yk6i++uepAMPDasknxAlMxwJ/SrWM1rPJ0="
+  },
+  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.3.20": {
+   "jar": "sha256-FyZLlpD+7TSqi459VW+y55UfaABGLxFyQ/upYgEBT30=",
+   "pom": "sha256-DF/7/5dG1Ca56GasBWviiSizGKJc3FaDkIHsRJspzZc="
   },
   "org/jetbrains/kotlin#kotlin-native-utils/2.4.0": {
    "jar": "sha256-gko899QY/E1cFNSUmvVN1hmp060eFkeg3dv2HYvNS0A=",
@@ -905,17 +976,17 @@
    "jar": "sha256-M9FI2w4R3r0NkGd9KCQrztkH+cd3MAAP1ZeGcIkDnYY=",
    "pom": "sha256-m7EH1dXjkwvFl38AekPNILfSTZGxweUo6m7g8kjxTTY="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.0.21": {
-   "jar": "sha256-cS9IB2Dt7uSKhDaea+ifarUjdUCLsso74U72Y/cr7jE=",
-   "pom": "sha256-TXE+dTi5Kh15cX6nHPHQI1eoThFFDEbLkuMgee40224="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.2.21": {
+   "jar": "sha256-t4WSLxHm2Rpt0ddcsK7xzje4P43g46ITkTnfuCO7iiw=",
+   "pom": "sha256-I3xPNRZpV77Mwm7J8WxNjdTJtSNZ98cdAdznfYqwdmI="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
    "jar": "sha256-PbdSowB08G7mxXmEqm8n2kT00rvH9UQmUfaYjxyyt9c=",
    "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.0.21": {
-   "jar": "sha256-FcjArLMRSDwGjRaXUBllR0tw39gKx5WA7KOgPPUeSh0=",
-   "pom": "sha256-MQ1tXGVBPjEQuUAr2AdfyuP0vlGdH9kHMTahj+cnvFc="
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.2.21": {
+   "jar": "sha256-xiJ1xQ7lkcovgse6QmlreRYAwlhE9H6EvZRgMCoNUjg=",
+   "pom": "sha256-RN6GQYDP52PPB8EmjPJ5uYqVVaQjuyyBHe3bVawsyFk="
   },
   "org/jetbrains/kotlin#kotlin-stdlib/2.4.0": {
    "jar": "sha256-zLFP+D+ryxFFi3mNvJgkdIzN/+7HnJq6eJ5u0c2oaxw=",
@@ -963,10 +1034,6 @@
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
    "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
   },
-  "org/junit#junit-bom/5.11.0-M2": {
-   "module": "sha256-hkd6vPSQ1soFmqmXPLEI0ipQb0nRpVabsyzGy/Q8LM4=",
-   "pom": "sha256-Sj/8Sk7c/sLLXWGZInBqlAcWF5hXGTn4VN/ac+ThfMg="
-  },
   "org/junit#junit-bom/5.11.1": {
    "module": "sha256-42L7gWcgLW8NSlsWcHxTJFEP0pA9U2SYiMRJasgcM34=",
    "pom": "sha256-xyEkqcmnmRDBhYdmtyw1Dho5JEy/tLB2NI+/4HgoGWU="
@@ -983,17 +1050,31 @@
    "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
    "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
   },
+  "org/junit#junit-bom/5.13.2": {
+   "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
+   "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
+  },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
   },
-  "org/junit#junit-bom/5.9.3": {
-   "module": "sha256-tAH9JZAeWCpSSqU0PEs54ovFbiSWHBBpvytLv87ka5M=",
-   "pom": "sha256-TQMpzZ5y8kIOXKFXJMv+b/puX9KIg2FRYnEZD9w0Ltc="
+  "org/junit#junit-bom/5.14.1": {
+   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
+   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
+  },
+  "org/junit#junit-bom/5.14.2": {
+   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
+   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
+  },
+  "org/junit#junit-bom/6.0.3": {
+   "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
+   "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
   },
-  "org/kordamp/gradle#base-gradle-plugin/0.54.0": {
-   "jar": "sha256-SCFLx76slwYm4a+VnnZCyA0zEzAd0x3rqw3u6yQy9NI=",
-   "pom": "sha256-tVgkHgGDdmPW0giWX871SYmadZSJJAk/wrHrqsoMZKI="
+  "org/mockito#mockito-bom/4.11.0": {
+   "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
+  },
+  "org/mockito#mockito-bom/5.20.0": {
+   "pom": "sha256-YmvA9584nSxBVD0W2NnbC1OtCEjMN6bgtM53Gk/gvEk="
   },
   "org/openjdk/jmh#jmh-core/1.37": {
    "jar": "sha256-3A6vK78ANqcLYHmMeF1uA6na8GtouO2w8bqes0IbrrM=",
@@ -1009,27 +1090,23 @@
   "org/openjfx#javafx/25": {
    "pom": "sha256-55IzCPyt1/LGiwcgQfR9jnNVIj2EZVnutceA3EuivxM="
   },
-  "org/openrewrite#plugin/7.23.0": {
-   "jar": "sha256-FVTJaML4Qf/TyPQSYzueRB3hsIcUt1lKr7O6VsK3y8o=",
-   "module": "sha256-zMwRRR/4rKPfwRVYPfbUtN6n7hrOkMKL1BC/Uw18GRk=",
-   "pom": "sha256-1iJirMbYonNt/uYcEsdLRophOntSLZC1KZDT7INDCq8="
+  "org/openrewrite#plugin/7.32.2": {
+   "jar": "sha256-FQzvzcf0v0041LcH/W4stXLbixENtZk607DY4VxEBZ4=",
+   "module": "sha256-uZwKbtrtyZhyngrqlU/I82vFxF4+lP7zk6nKls8ONXU=",
+   "pom": "sha256-lxEplWjv98vBd7IdTzDeVDdY7Xbf/B85OOVxmV3XLF0="
   },
-  "org/openrewrite#rewrite-bom/8.69.0": {
-   "pom": "sha256-qB0qP51WQTq/xDVb7rWgmX0HbsCiwktZqWNy6ZG1/YM="
+  "org/openrewrite#rewrite-bom/8.81.6": {
+   "pom": "sha256-TvJDYuygE/mwH4NrDf6muPoPH6me3Uax5zvOYUZqvf8="
   },
-  "org/openrewrite/rewrite#org.openrewrite.rewrite.gradle.plugin/7.23.0": {
-   "pom": "sha256-DPyIx0N8YHljfQckzwRhwEorLJ2ouhBsbXBnvN4y2Z8="
+  "org/openrewrite/rewrite#org.openrewrite.rewrite.gradle.plugin/7.32.2": {
+   "pom": "sha256-Hv7oemImUDYKkDQRDpaRQhyHRIBvZpsi9RLzxoi9kOw="
   },
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm/9.8": {
-   "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
-   "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
-  },
-  "org/ow2/asm#asm/9.9": {
-   "jar": "sha256-A9madK0e5ccTNO9nQ39O9P40iMqnyW2GRavHPI4gF9Q=",
-   "pom": "sha256-z4Ye8edF1XFUr3muFN80DtU0Hl3NAVfO/NLrfxqgXFc="
+  "org/ow2/asm#asm/9.9.1": {
+   "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
+   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
   },
   "org/slf4j#slf4j-api/1.7.36": {
    "jar": "sha256-0+9XXj5JeWeNwBvx3M5RAhSTtNEft/G+itmCh3wWocA=",
@@ -1039,18 +1116,28 @@
    "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
    "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
   },
+  "org/slf4j#slf4j-api/2.0.18": {
+   "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
+   "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
+  },
   "org/slf4j#slf4j-bom/2.0.17": {
    "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
   },
+  "org/slf4j#slf4j-bom/2.0.18": {
+   "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
+  },
   "org/slf4j#slf4j-parent/1.7.36": {
    "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
   },
   "org/slf4j#slf4j-parent/2.0.17": {
    "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
   },
-  "org/slf4j#slf4j-simple/2.0.17": {
-   "jar": "sha256-3f6lmsB0xtPiSsLDhiLS2WOJXhf3CzjtS9rk14C+aWQ=",
-   "pom": "sha256-+zDo4vauotKYQnmGd+1FQbmyJVcVwVg1DKLF9ce4ZLA="
+  "org/slf4j#slf4j-parent/2.0.18": {
+   "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
+  },
+  "org/slf4j#slf4j-simple/2.0.18": {
+   "jar": "sha256-gmi9AYpXCbByCeDYymIho3WEuhvBK6mFuDNagsZIvdA=",
+   "pom": "sha256-Pujj8RjAy41D7iyW2Q2CXGnYSSP0muShTVM6AHAkuZk="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
@@ -1058,6 +1145,14 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
+  "org/springframework#spring-framework-bom/5.3.39": {
+   "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
+   "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
+  },
+  "org/vafer#jdependency/2.15": {
+   "jar": "sha256-8oND1aDWjpYYeI42bfWgRDgGGVU5Fy7R0yBcYr5OQZM=",
+   "pom": "sha256-27DNFL99Z65IZrkSTINMWVCZ8aT8k7f0YRp/64yLlaM="
+  },
   "org/yaml#snakeyaml/2.4": {
    "jar": "sha256-73ea9dKand6MxwzgNB9cb3c14j7f+Whc6qnTU1m3u38=",
    "pom": "sha256-4VSjIxzWzeaKq/J0/RiWTUmpwaX16e079HHprnvfCOY="
@@ -1066,73 +1161,70 @@
    "jar": "sha256-9ROvOZj9QCT5k+iyWe/TazSgzxx5PpO0olrcNJjQEf0=",
    "pom": "sha256-aYxGAAk6FF9lEYVGJfSVKPBOFqLESAiFKP2Oi0JsTFQ="
   },
-  "tools/jackson#jackson-base/3.0.3": {
-   "pom": "sha256-kvfF8WaH7WtSwOgm76sON5s3rkkYFc8tQ3ySPUJodbQ="
+  "tools/jackson#jackson-base/3.1.3": {
+   "pom": "sha256-M4J2vKjCLBfdyIhDyV1YQnTHvFIR0m1aLo0yzV+D+PI="
   },
-  "tools/jackson#jackson-bom/3.0.3": {
-   "pom": "sha256-hOPOTqXFbXvqiGH+HEOayaGd1UqaPem4oIhL8LvHUPI="
+  "tools/jackson#jackson-bom/3.1.3": {
+   "pom": "sha256-9aDcUnRCPNLH+McXoAG6ttstsNhAFT42JevJ3pWM804="
   },
-  "tools/jackson/core#jackson-core/3.0.3": {
-   "jar": "sha256-QUm7Kzu/+1M5CJF04m9FQIHmoBoQTSSyL3iha5SHmes=",
-   "module": "sha256-tJO1FTrvaKzJwyEsOa3fbYi7yDO4h1LhVjLgwoEAdjU=",
-   "pom": "sha256-Z4lSP9lndVN7lriKwAyQ5CQ+lkYVXLE1/OjzE6GiH9g="
+  "tools/jackson/core#jackson-core/3.1.3": {
+   "jar": "sha256-6F3tJfddjavveqCfwVXvYW8Kl+lr72YV96eADCp2xu8=",
+   "module": "sha256-wLkCEBQsEYaXC2kYu5CaNYBgdj90eizpfp0q3hPYBnQ=",
+   "pom": "sha256-jHa/0hRqfSDDjZfj3DhlgR0aVeKY7AdXJEcWo0lBQls="
   },
-  "tools/jackson/core#jackson-databind/3.0.3": {
-   "jar": "sha256-37t5EwkQ3s8GMSXB5pOjnF7I+4tHjX85ZxkB1Hzn9qI=",
-   "module": "sha256-tpz6mbeuIssVcLSJ7RUprnUluaGrP57zXR9PPT5HGHs=",
-   "pom": "sha256-9EpMrUeqwuQkLk31NoJ7WP7fKCkFbJUX9E51raYHF2g="
+  "tools/jackson/core#jackson-databind/3.1.3": {
+   "jar": "sha256-rt3yRi1Hg6Gxb2/x4kJYKnbt2czWm2tjhpBcZaTsYHc=",
+   "module": "sha256-gIsco9hZZK4LF2cd2oLRA4nisIw0VihOjQuew5+Sl3E=",
+   "pom": "sha256-lHy/Pv9RkmVG1EqgddXxtM8uL5o4UkqJLZWpJPU4W+8="
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "ai/djl#api/0.35.1": {
-   "jar": "sha256-EpXJunxbDil0pjiVPtEjFUvMCsoNvEEGkR3GyaXYzPU=",
-   "pom": "sha256-vuzCtZfq/v79VQOau6bjrKEhxvO6+kpO79hLn8DqrJc="
+  "ai/djl#api/0.36.0": {
+   "jar": "sha256-PXINrXmBFPgkqe+jLeTMFee+vw6PKgzGj94QHUkNDAo=",
+   "pom": "sha256-VXxGDH90uxD3SxXS5kT6evpKavdWdkD9oDSkfi/YcF4="
   },
-  "ai/djl#bom/0.35.1": {
-   "pom": "sha256-T8VC15hK8PPvGwIPd9+v3ZCYWDzGN7BVz8fznimOQHs="
+  "ai/djl#bom/0.36.0": {
+   "pom": "sha256-Mp/Olb3oARKOf6Zh2X8FaFw8a+fXEOtlO3847SR5t8g="
   },
-  "ai/djl/huggingface#tokenizers/0.35.1": {
-   "jar": "sha256-7R2M9g8BhuQpO2wKVR6R+DSxjfeyNmoWuA6sJFWutUI=",
-   "pom": "sha256-ZA0rZaYZFnbWHvbk5WDojA583fl3sGsRNN5lGx9tVHA="
+  "ai/djl/huggingface#tokenizers/0.36.0": {
+   "jar": "sha256-eHZNGXYGR9PFPIGb4E/NL9nR6AXdYKLtg19T77P6+t4=",
+   "pom": "sha256-nNs0wHIdMTDdgztBWXb19kEz1QLGReOwNxPQscFGBL4="
   },
-  "ai/djl/pytorch#pytorch-engine/0.35.1": {
-   "jar": "sha256-n4s4o4IPrLve8JtOaRkA2lhgu3178uBo2b4gXEca4C8=",
-   "pom": "sha256-KNmLmRj+KFMUVNstmg6x6gcFI5eVeWJokNWYGctykjc="
+  "ai/djl/pytorch#pytorch-engine/0.36.0": {
+   "jar": "sha256-5XLi0i21QJPXqoM51FVHCIREdI58tg10pKK2C3Mqi3s=",
+   "pom": "sha256-xpJQ8B4Ecu71AxW2UwZIV7t6xKG0ph96LGZ2rhS1frk="
   },
-  "ai/djl/pytorch#pytorch-model-zoo/0.35.1": {
-   "jar": "sha256-xF+2zouU+bT5gn80EkEe1oPWg3emv2KJEcd1SmMGato=",
-   "pom": "sha256-m6bKSOEbokXqHCGVrK1NlBjjCm+XjW3tfnusVo2PCn8="
+  "ai/djl/pytorch#pytorch-model-zoo/0.36.0": {
+   "jar": "sha256-2cydgZM4ifUkIPBE/b9IkDsSCvAqTvxzJt6j3P3rgek=",
+   "pom": "sha256-DpMFbCFforxFaf4V2S1cVLSJklRjJgX7pOgFhwTv6kU="
   },
   "at/favre/lib#hkdf/1.1.0": {
    "jar": "sha256-gexMVudA1EC8lCb6YAyu5Ku26fTO/1dunOznw4F8WgY=",
    "pom": "sha256-HCRX381QzRlXEdO38sd7YLFf+8YukrOvxTujzKawfHg="
   },
-  "cc/jilt#jilt/1.9": {
-   "module": "sha256-gGgkCvNxRtdHYhuiKcHpl1Ac6+t5UrK58KMj1oglvKc=",
-   "pom": "sha256-bfLSAjd4+Rljn71PVxUEPFc9oiyzh6Wmf/jg49BZwDk="
+  "cc/jilt#jilt/1.9.1": {
+   "module": "sha256-6dayzW91dh2f+UNY1DofqMnipxqp5Zoi6EcheZJ3qaw=",
+   "pom": "sha256-OGLPvIoayMIr3OZGqRGaU3L0ObW7/KDDzxypeiLXvI4="
   },
   "com/dlsc#dlsc-maven-parent/1.0.0": {
    "pom": "sha256-6aQJT1Kt8lihN2bcHAh0Xk3D0hkL60SvIMalCLeg28w="
   },
-  "com/dlsc#dlsc-maven-parent/1.2.0": {
-   "pom": "sha256-p8CBi7FQmIk6zmfeQXEziZyrn6ANUKNxDMQFmdaoQyA="
-  },
   "com/dlsc#dlsc-maven-parent/1.6.0": {
    "pom": "sha256-4ZbQC5GiVEwBEy/ZZXg5MWci0OzPYKn7tqFQbBxr4lE="
   },
-  "com/dlsc/gemsfx#gemsfx/3.6.2": {
-   "jar": "sha256-1U/XOBMiFpDnyDiaAV5cpk45QAJzFxwyMmDQwA0GuxM=",
-   "pom": "sha256-unp6nKC/WVT/J8qtR2kUtwGEWr615SfKXweAFOL4DQk="
+  "com/dlsc/gemsfx#gemsfx/4.0.5": {
+   "jar": "sha256-FMHcGyegtMa/aQiJ0KDnEkzZNcddYYwa5JGKvuaFLbQ=",
+   "pom": "sha256-1Ur+SXhNU3K+kHGHndbYcndtP+8G436aqFoDIuBfDCc="
   },
-  "com/dlsc/gemsfx#parent/3.6.2": {
-   "pom": "sha256-cqDCKTd0AXAiLe4KquYeC0ZIzzeR3mMZHekt94KZR1Y="
+  "com/dlsc/gemsfx#parent/4.0.5": {
+   "pom": "sha256-PcYriNfqttrDW4U0p9BzMLnCr1oI4tSDekc0zuWllEc="
   },
-  "com/dlsc/pdfviewfx#parent/3.4.1": {
-   "pom": "sha256-x2WzdVKrEG81YjepLD+gldo/wPD4+casNMsBtFwgqHA="
+  "com/dlsc/pdfviewfx#parent/3.4.2": {
+   "pom": "sha256-Ka5zFhf+MVH82/5113MUBnR5UO1C+ZE4GRe7AZjd82U="
   },
-  "com/dlsc/pdfviewfx#pdfviewfx/3.4.1": {
-   "jar": "sha256-0K6aX7Ej1rvwQR9nWJN28aaqBoPB9dJB5uX+4ouRE1g=",
-   "pom": "sha256-StvaJfplK4cTwkMRqKQVP7UvC1pf6SiJOSrefdcCshs="
+  "com/dlsc/pdfviewfx#pdfviewfx/3.4.2": {
+   "jar": "sha256-ChUm7c3/ZL0geCyNJ6YhqVOkalGiKYk3QhyZT6rO1M8=",
+   "pom": "sha256-Ak+fqOqQEhVokPETqpO+4zP1GuHP8aXPeoucaCZo9zc="
   },
   "com/dlsc/pickerfx#parent/1.3.1": {
    "pom": "sha256-aUrDFyy6O9PUh4XN3UBHsi++Qk9Kd3G+bK9RwP2/3Wc="
@@ -1141,21 +1233,17 @@
    "jar": "sha256-k78SQolR/hr/wtnM9HMYih+XJ6uAmOYYKGI0dsoyEbU=",
    "pom": "sha256-HBcpDgSuzWPNIcjIs7YRN/90+i/e2A6wLFiXr9JjsGo="
   },
-  "com/dlsc/unitfx#unitfx-parent/1.0.10": {
-   "pom": "sha256-z1bPD/5QLEIs94RW+7gVoiZHEnArhkw4YuLNaubj5wo="
+  "com/dlsc/unitfx#unitfx-parent/1.0.9": {
+   "pom": "sha256-HYxwSkImBab1XQx9h28OYhcKNxfH4Tk8DW1kZemY3Zw="
   },
-  "com/dlsc/unitfx#unitfx/1.0.10": {
-   "jar": "sha256-Sxhrmeu47j3uesKeevLS+/dkeQQ8cj+q1Zaad+WhnBg=",
-   "pom": "sha256-6v50YYv2uOH3NAVfC75ayZ7hfLkWxfW8AJppE0uCOb8="
+  "com/dlsc/unitfx#unitfx/1.0.9": {
+   "jar": "sha256-HIDMUHXceXF7jXqvoKqVKpXRwxA9AHZz4PxEC4OpkiA=",
+   "pom": "sha256-z7GHt+X5DYz0rZG343ShrgbTOeHQ0AxmWYQz8YJsXCk="
   },
   "com/fasterxml#aalto-xml/1.3.4": {
    "jar": "sha256-9Kxo2RGEootCBM72sSS4qvQ5sj0/E/WCG1znpnVPXyA=",
    "pom": "sha256-klKG9TV8CCLMl5lWME+Ly8pvvTE7V3j+4m38BBmIL9c="
   },
-  "com/fasterxml#classmate/1.7.1": {
-   "jar": "sha256-zDKZ5d9PwkGA5pR3yJDQfTjbed0t7MDvIOdKmGiXwKE=",
-   "pom": "sha256-z4m9p/hn2IUOK5Ma8VEcCXX2obhVB6oL/0F5ZQHHpkI="
-  },
   "com/fasterxml#oss-parent/55": {
    "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
   },
@@ -1168,85 +1256,70 @@
   "com/fasterxml#oss-parent/69": {
    "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
   },
-  "com/fasterxml#oss-parent/70": {
-   "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
+  "com/fasterxml#oss-parent/75": {
+   "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
-  "com/fasterxml#oss-parent/73": {
-   "pom": "sha256-SG2NomL0LJwA8+fP/xRxRzNHz8ae3X8GT8lxlN4p1m4="
+  "com/fasterxml#oss-parent/79": {
+   "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
   "com/fasterxml/jackson#jackson-base/2.17.2": {
    "pom": "sha256-fPnFn70UyQVnRxN7kNcKleh3YN/huCRWufAjF9W1b68="
   },
-  "com/fasterxml/jackson#jackson-base/2.19.2": {
-   "pom": "sha256-/779Z5U5lKd12QJsscFvkrqB0cHBMX7oorma4AnSYUM="
+  "com/fasterxml/jackson#jackson-base/2.21.1": {
+   "pom": "sha256-YNTrZqAAoz+jfny1HiVQ2r50Z6C4rGCAbX07qXKMzWQ="
   },
   "com/fasterxml/jackson#jackson-bom/2.17.2": {
    "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.1": {
-   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
-  },
   "com/fasterxml/jackson#jackson-bom/2.19.2": {
    "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
   },
+  "com/fasterxml/jackson#jackson-bom/2.21.1": {
+   "pom": "sha256-jXx43eEPTQjnKWzvCEzzC3etzqejbiPRUgeT/exj/yg="
+  },
   "com/fasterxml/jackson#jackson-parent/2.17": {
    "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
   },
-  "com/fasterxml/jackson#jackson-parent/2.19.2": {
-   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
-  },
   "com/fasterxml/jackson#jackson-parent/2.19.3": {
    "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
   },
-  "com/fasterxml/jackson#jackson-parent/2.20": {
-   "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
-  },
-  "com/fasterxml/jackson/core#jackson-annotations/2.17.2": {
-   "module": "sha256-KMxD6Y54gYA+HoKFIeOKt67S+XejbCVR3ReQ9DDz688=",
-   "pom": "sha256-Q3gYTWCK3Nu7BKd4vGRmhj8HpFUqcgREZckQQD+ewLs="
+  "com/fasterxml/jackson#jackson-parent/2.21": {
+   "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.20": {
-   "jar": "sha256-lZov+y1ZFDb1Hxg8alIfyJNHkS9xG/DK4AjN8EXZUxk=",
-   "module": "sha256-wHDxTsg1jQlcAurootZcsAzLoOXFqnOwASlDM/5GiXE=",
-   "pom": "sha256-TXQMRHjdCNCJ7NxtBjIopVoRp+jkl9pDOPhy+BFXlKQ="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.17.2": {
-   "module": "sha256-OCgvt1xzPSOV3TTcC1nsy7Q6p8wxohomFrqqivy38jY=",
-   "pom": "sha256-F4IeGYjoMnB6tHGvGjBvSl7lATTyLY0nF7WNqFnrNbs="
+  "com/fasterxml/jackson/core#jackson-annotations/2.21": {
+   "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
+   "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
+   "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.19.2": {
-   "jar": "sha256-qnfq8pKTqGjEc3IZT3xSh9d9k3CwTqJdP//B5JBLWIA=",
-   "module": "sha256-Ua8uZ3g6XXJETeajB8jj7ZMAklbNJ+ghkVVZohZcCUI=",
-   "pom": "sha256-gfatIwlG88U9gYwZ/l7hEcH6MxuRXEvajQGC5rT/1lA="
+  "com/fasterxml/jackson/core#jackson-core/2.21.1": {
+   "jar": "sha256-Ht1fLkncpfjkUZlXwkt7MFC9HH7og5INozz/Ax/x98A=",
+   "module": "sha256-hP6s5gpMeONzf505lQh56H3rfrhw7P6UmjJFC5V3gv0=",
+   "pom": "sha256-Dz+1656JcESawMuY4vjntRPS1OxbGk8C4id45Pe6uNc="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.17.2": {
-   "module": "sha256-9HC96JRNV9axUMqov1O7mCqZ6x1lkecxr8uXKrPddx8=",
-   "pom": "sha256-0kUGmLrpC+M48rmfrtppTNRQrbUhJCE+elO0Ehm1QGI="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.19.2": {
-   "jar": "sha256-ChvU6bDWcOYy1A7oxiWtN2IzUC8DwvWIm66pXQJbR6c=",
-   "module": "sha256-xgFVg0SRj0CDS7bVg4EepsiDvwaigXmkx04voYswbGg=",
-   "pom": "sha256-2KebdQK2m/JQaEwZCpiCOJImaG1dlikGdW2BzVskO4I="
+  "com/fasterxml/jackson/core#jackson-databind/2.21.1": {
+   "jar": "sha256-sBHrUgLZ7IieJ/HcvfbGPwanbnoWwKGzDGBI1VbJoo4=",
+   "module": "sha256-N6LHDjuXdNyGqlnQamQn5d51nuOA5m2VK+NLIse5tbM=",
+   "pom": "sha256-vUgX0LkXlK/29LEWtXa/7ckne+LWxlHJVm9VIiLGpVA="
   },
   "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.17.2": {
    "module": "sha256-eG+CJvp0Tkyw3/M7pt+MLv8kd2PixpwhkP1SesSrrmw=",
    "pom": "sha256-3fwpGHlF2jpkLCK4cP1keg30smJYIK/DXLeldGkWjsQ="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.19.2": {
-   "jar": "sha256-YFX+8QdW6L0bDogHqh2IEzjGPKldWSceHaSSK5oXWB4=",
-   "module": "sha256-cJMXXvltnjxoFL59n5uQeZzGsd/JDqi8ZUVP9byleEo=",
-   "pom": "sha256-u2kaYgtZPgNo7zrOifnc1dY3VtXlvAXdyay3ih/Ny+c="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.21.1": {
+   "jar": "sha256-45g54Fj6mC04maVpgQfU7RQlwI663kPpoc0whHKoBYc=",
+   "module": "sha256-fmq6+qhzsghqiQmi0bFPljbsTXksJ8F9djp3LS05IDw=",
+   "pom": "sha256-wpUVOQYychZBYpwO38Yg9IPzUHbPs/I3QyR4baM/XWU="
   },
   "com/fasterxml/jackson/module#jackson-modules-java8/2.17.2": {
    "pom": "sha256-PznFUQn1GiKIF7SxheQ1G57wUBwJ/B4aMHWulUfMLQM="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.19.2": {
-   "pom": "sha256-o8wywUW5Yr45UE+FNsrGISTry1rVAy2TC8ck/flOgqQ="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.1": {
+   "pom": "sha256-gN/cby92+kwGXhHcdFMaAkRyRfFBWzoScCgf/NjJK1o="
   },
-  "com/github/ben-manes/caffeine#caffeine/3.2.3": {
-   "jar": "sha256-ynDJCl0c4VEYgM6ck9StIhCPYREdPa+R61J2K1cb0Xk=",
-   "module": "sha256-jZo7mA6b1wQS7jObJFYxNhezuK4uhon5s8vwZAzVjzw=",
-   "pom": "sha256-n3BPkIN5e099DB1chV00zSaNVEzwa0KD1c5CiKz8nuA="
+  "com/github/ben-manes/caffeine#caffeine/3.2.4": {
+   "jar": "sha256-nZ0s/Wgf2Sct7T0nyZMNsS+J9zI0WXWqET68Iju/EiQ=",
+   "module": "sha256-tfFqD2+QAKRqYrGDBrs4d3vR7PxYLEya0FySjUUbpAI=",
+   "pom": "sha256-Yk7J/FOOGmGJZN+p+M+TRENWB8WORagYN456ZD1OCbM="
   },
   "com/github/hypfvieh#dbus-java-core/4.2.1": {
    "jar": "sha256-Onuf1UOhvpTemQCcNqwYA/CNbRI1dwbI9QQIVTFUadE=",
@@ -1266,14 +1339,11 @@
    "jar": "sha256-7c0NsZ5aIWJl2gNGFbi+8TgBaNSJFT85CtxIRJPJqlo=",
    "pom": "sha256-/wQyxT//a1/dcnAG08orA7lEUjl7g4+PFUby92u0OSM="
   },
-  "com/github/javaparser#javaparser-core/3.27.1": {
-   "pom": "sha256-QDRovCGBYTtFDLT20Oo4raHPEYOOlhtXCZM4MXATU+o="
+  "com/github/javaparser#javaparser-core/3.28.1": {
+   "pom": "sha256-ZijJgcIZZabX0xk42UeVRopMIx89VqPl54ARKI99uXc="
   },
-  "com/github/javaparser#javaparser-parent/3.27.1": {
-   "pom": "sha256-zLnEE8ILzZjMOLrvXYgy2BuZxWz1ppcH0pDMvuNc/B8="
-  },
-  "com/github/javaparser#javaparser-symbol-solver-core/3.27.1": {
-   "pom": "sha256-pc/rihPH9G7kilI87mX+9KJHrG2ivpnoFKC42ooovVg="
+  "com/github/javaparser#javaparser-parent/3.28.1": {
+   "pom": "sha256-1WMgtbFOp5QWe2yiD+qm7terVNf6rjXC27EBqSzdWXA="
   },
   "com/github/kevinstern#software-and-algorithms/1.0": {
    "jar": "sha256-YauCQ5zvNzQ7FPUxVMRhYZN1NzpWuTOOiVcJ+1Tghkw=",
@@ -1283,10 +1353,6 @@
    "jar": "sha256-sOJRyPXdNuZ1TOunDNRjBZ4pfgy9Iw3Jcc/bG1BY89Q=",
    "pom": "sha256-wRAxRUgycqScz7gHpv5MuKR31ENvyQT2kRoLUEvieAo="
   },
-  "com/github/vatbub#mslinks/1.0.6.2": {
-   "jar": "sha256-ue5zrbUjLnWQDg//nc7Cbzj+puROqxPbbudzEh9oRCA=",
-   "pom": "sha256-hdVzY9II1Vxt0ZWTsws8qLZIAW3h2/sNsfcEz9dxNzU="
-  },
   "com/github/weisj#jsvg/1.2.0": {
    "jar": "sha256-kS832F3qr1t0dwD1vTdhqTsUpRYZAOdDbP84a2F2EYo=",
    "pom": "sha256-L1qCkk25xJTbGD3ukkL1S2/TI6/bd0oX5GMlHfPle2A="
@@ -1309,80 +1375,50 @@
   "com/google/auto/value#auto-value-parent/1.9": {
    "pom": "sha256-Lj2d/2OWAcq4gdfhcIBry9jgMffr/yWcu0W+V7TL14c="
   },
+  "com/google/code/gson#gson-parent/2.13.1": {
+   "pom": "sha256-+IEKzlDd/j/ag9ESbeZdmdXSUVoUo2uIvrG5mkdpeDY="
+  },
   "com/google/code/gson#gson-parent/2.13.2": {
    "pom": "sha256-g6tSip1Q/XauuK1vcns+6ct2ZYYlV3TtFsqMTHbZ2s0="
   },
-  "com/google/code/gson#gson-parent/2.14.0": {
-   "pom": "sha256-grD2aUxXWKuLsH4FYwII1Q9YnUteBP0KBG1Zzfe6PR0="
+  "com/google/code/gson#gson/2.13.1": {
+   "pom": "sha256-wPZXItdcDljNGDWzBGBG9ga12mmZBBYfjba3j+ubQBo="
   },
   "com/google/code/gson#gson/2.13.2": {
    "jar": "sha256-3QzhtVo+0ggMtw+cZVhQzahsIGhiMQAJ3LXlyVJlpeA=",
    "pom": "sha256-OqBqp8D5rwkpYaQtCVeOQyS+FGNIoO5u1HhX98Jne3Y="
   },
-  "com/google/code/gson#gson/2.14.0": {
-   "jar": "sha256-LL0Rm/GWHCh4gxCWPcgLpl9Yze7B3ROci9sSQPqiw28=",
-   "pom": "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA="
-  },
-  "com/google/code/gson/gson/maven-metadata": {
-   "xml": {
-    "groupId": "com.google.code.gson",
-    "lastUpdated": "20260423191314",
-    "release": "2.14.0"
-   }
-  },
-  "com/google/errorprone#error_prone_annotation/2.44.0": {
-   "jar": "sha256-zWlNRVWHQMkFSQAs/z6PjP+q//Ai9TigS7jQook+EV8=",
-   "pom": "sha256-GPtw0vTOH/dgIV2HIXe4OvqaALTIYPCiMKaMVP55Y6g="
-  },
-  "com/google/errorprone#error_prone_annotations/2.38.0": {
-   "jar": "sha256-ZmHVM1CQpfxh3YadIJW8bB4hVuOqR6bkq6vfZMmaeIk=",
-   "pom": "sha256-MAe++K/zro6hLYHD/qy08Vl5ss9cPjj8kYmpjeoUEWc="
-  },
-  "com/google/errorprone#error_prone_annotations/2.41.0": {
-   "jar": "sha256-pW54K1tQgRrCBAc6NVoh2RWiEH/OE+xxEzGtA29mD8w=",
-   "pom": "sha256-oVHfHi4LSGGNiwahgHSKKbOrs5sbI5b2och5pydIjG4="
-  },
-  "com/google/errorprone#error_prone_annotations/2.43.0": {
-   "jar": "sha256-SCcudcFuH3vce9GVKcys1e4XBARwHX9aI0QbtYR5V/U=",
-   "pom": "sha256-T2uIia+o3r2+Hj/ipfjmbiIWygtWPya05UE4cw7s3IA="
-  },
-  "com/google/errorprone#error_prone_annotations/2.44.0": {
-   "jar": "sha256-vPc4pSXlRskmojPQoWnPfq/PcD/oGsnWmU9yRO2ikFI=",
-   "pom": "sha256-fmGVkFEuhKKOAjWK3qvn3kureQr2FOhAtAQTlRbeFlc="
+  "com/google/errorprone#error_prone_annotation/2.48.0": {
+   "jar": "sha256-l5FXCz0c5gF1dmyuXYUEZIkpLqhWy57a1s01VxoeFkY=",
+   "pom": "sha256-sR03Xfc3hn5ie5pNCNHRO/iYSYtXclSau7VHtbPHqnI="
   },
   "com/google/errorprone#error_prone_annotations/2.48.0": {
-   "jar": "sha256-tJxclYMW7WegnGmd2pqnScr0NNUdhj3qWZ7zakm5yFU=",
    "pom": "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo="
   },
-  "com/google/errorprone#error_prone_check_api/2.44.0": {
-   "jar": "sha256-rFRNsezoAFm1NJU93Ipa/PZUfCCrnBtQC5kHGQOQDL8=",
-   "pom": "sha256-Nl9VFHNSFSwr9syl+uNdspsxDqR4A/neWuRL/k1d+jo="
+  "com/google/errorprone#error_prone_annotations/2.49.0": {
+   "jar": "sha256-OxAD5RuK5W/b18cQc+gdFoO5fmxN/1qRURZNWbdp0Tw=",
+   "pom": "sha256-YB1nPLc2zK3syKzKXUfYjTHY6Hdb5FrmvtzYsjWcnMU="
   },
-  "com/google/errorprone#error_prone_core/2.44.0": {
-   "jar": "sha256-3K8Higb7HPuj5dRkRIrTDwERB6OdaSQg2YetU8jlnew=",
-   "pom": "sha256-GSe9Wd9Xlv2pXW2z/4rT/y2ioGUmYSGtgLG0mjyS3+0="
+  "com/google/errorprone#error_prone_check_api/2.48.0": {
+   "jar": "sha256-hhKf3fIYkuwEbRUvdyFTpCrVLhupqGg8s1sKpeeo5QA=",
+   "pom": "sha256-BsZMAmEJljqIWyWFpClO73/gCAQLCLbYMYQgjSsrdBk="
   },
-  "com/google/errorprone#error_prone_parent/2.38.0": {
-   "pom": "sha256-5iRYpqPmMIG8fFezwPrJ8E92zjL2BlMttp/is9R7k0w="
-  },
-  "com/google/errorprone#error_prone_parent/2.41.0": {
-   "pom": "sha256-xTg4jXYKXByY3PBvbtPP5fEaZRgn21y9LtgojHlcrUI="
-  },
-  "com/google/errorprone#error_prone_parent/2.43.0": {
-   "pom": "sha256-u5LEWE0CEb1ZvspPsnYXD13FD+NGFG6TV40tqyYDPhA="
-  },
-  "com/google/errorprone#error_prone_parent/2.44.0": {
-   "pom": "sha256-9v3+0f+Ubr0B9HgCSux5CBz16XbMDY6MmL+GMXOxY10="
+  "com/google/errorprone#error_prone_core/2.48.0": {
+   "jar": "sha256-lEXoUsWFEjFg2fTrCCaH0s8OKMUL4F51wqvwd7fBBnE=",
+   "pom": "sha256-xJrMyVREp5850u3zv/0L2me0EOn4eutrT8WEaS2zjns="
   },
   "com/google/errorprone#error_prone_parent/2.48.0": {
    "pom": "sha256-sz+opFyfF5SlAIwLLYOoTrKLXQEXptFW8AP58JvnQQ8="
   },
-  "com/google/googlejavaformat#google-java-format-parent/1.27.0": {
-   "pom": "sha256-rOuKJTTBnTBcBY8iq0ffOaDhm3QIWx5MWwfTukXYQlA="
+  "com/google/errorprone#error_prone_parent/2.49.0": {
+   "pom": "sha256-cxO9siLRf/PNAq2gHD80TpoNitEhqTriaWTtKGJ5Ao0="
+  },
+  "com/google/googlejavaformat#google-java-format-parent/1.34.1": {
+   "pom": "sha256-dtb8fHsn8sQ1w5qwBxYJe3CMLRezWnWvWZMFbpDL9n4="
   },
-  "com/google/googlejavaformat#google-java-format/1.27.0": {
-   "jar": "sha256-4Kxk68V3VrLHJKICqpuJb9ebYXZmcezm+Af4T2Yw4wE=",
-   "pom": "sha256-/7CRGADJOb208cGUnLwNFFdn2XQZsR/vvMWxhDS3/Lc="
+  "com/google/googlejavaformat#google-java-format/1.34.1": {
+   "jar": "sha256-KuJC/ZlLCYLB5GInOz51HXA/erfJoU+e7dHznzprVRY=",
+   "pom": "sha256-v+g6CLJqbrLbFAJR1TS5NKVqlqlW4g3CSAvvR57+VOA="
   },
   "com/google/guava#failureaccess/1.0.3": {
    "jar": "sha256-y/w5BrGbj1XdfP1t/gqkUy6DQlDX8IC9jSEaPiRrWcs=",
@@ -1391,55 +1427,55 @@
   "com/google/guava#guava-parent/33.4.0-android": {
    "pom": "sha256-ciDt5hAmWW+8cg7kuTJG+i0U8ygFhTK1nvBT3jl8fYM="
   },
-  "com/google/guava#guava-parent/33.5.0-jre": {
-   "pom": "sha256-aHGeaHxuTJ/z4P7L73vSCJbw9PezFHQ+0zxy+WJWghU="
+  "com/google/guava#guava-parent/33.6.0-jre": {
+   "pom": "sha256-N0vTH2Gxz2Er7pqy5NcLvfd92FpJtDH4CdT73JAfLdQ="
   },
-  "com/google/guava#guava/33.5.0-jre": {
-   "jar": "sha256-HjAfDFKsJIsLFP3D0SKDx3JS1Nb0hSHVcufYxMLMSsc=",
-   "module": "sha256-d+1CyMiyzru5OsngdUP/ZBiqJL24UXWAz1Mk6aZRCVY=",
-   "pom": "sha256-BHj6eKkIs8Mf5td76ZeKqmIeKhgduEAH49OzdCSirGE="
+  "com/google/guava#guava/33.6.0-jre": {
+   "jar": "sha256-3Fc+H8pP1UVPSl/T19ot8DACh2pBdbr8FKlZgN13E7M=",
+   "module": "sha256-K69zzoOa5I5LngCD4law5Y/Dv4/Hj8P755e7yJARIW4=",
+   "pom": "sha256-tFt4lEKABUMRxT2pJwgJ+0Dcq8QIzmbOVXMAmbT1fTI="
   },
   "com/google/j2objc#j2objc-annotations/3.1": {
    "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
    "pom": "sha256-FFcIOFAANPwbR8ggXOHJ1rJVwczdLRr9zcv3XomySjM="
   },
-  "com/google/protobuf#protobuf-bom/3.25.5": {
-   "pom": "sha256-CA4phBcyOLUOBkwiav/7sbAjNSApXHkKf9PWrkWT8GM="
+  "com/google/protobuf#protobuf-bom/4.33.2": {
+   "pom": "sha256-bKXx5DgMUyPLEDsDTt8RYMn7tnau3l2ZifTe8XLHxNg="
   },
-  "com/google/protobuf#protobuf-java/3.25.5": {
-   "jar": "sha256-hUAkf62eBrrvqPtF6zE4AtAZ9IXxQwDg+da1Vu2I51M=",
-   "pom": "sha256-51IDIVeno5vpvjeGaEB1RSpGzVhrKGWr0z5wdWikyK8="
+  "com/google/protobuf#protobuf-java/4.33.2": {
+   "jar": "sha256-xbWCqhJ/tixfwwdzKdUi37eTC06aYlwIdgtoGyulqrc=",
+   "pom": "sha256-GnLGjsB6XAN3R0sZl6NjrYNHpfIGuHHbQLOIt/LngZY="
   },
-  "com/google/protobuf#protobuf-parent/3.25.5": {
-   "pom": "sha256-ZMwOOtboX1rsj53Pk0HRN56VJTZP9T4j4W2NWCRnPvc="
+  "com/google/protobuf#protobuf-parent/4.33.2": {
+   "pom": "sha256-yMIhEseGDm7dx+ywHOkXb8u0BJ7aWwomvj1LufvYAhE="
   },
   "com/googlecode/javaewah#JavaEWAH/1.2.3": {
    "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
    "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
   },
-  "com/googlecode/plist#dd-plist/1.28": {
-   "jar": "sha256-iO2Ocw9zhil0hRdsQ4cUbGkUo4wOWPwpbooBzcO2IeE=",
-   "pom": "sha256-64AZrY6Ql2ztM0sYOyPxPxnQi9uuteSrKEpFoos4aIs="
+  "com/googlecode/plist#dd-plist/1.29": {
+   "jar": "sha256-rA/QlZSljc/1ZoN7Lx10VqTOcB4qSySC2WmBUniA6Wo=",
+   "pom": "sha256-3WT1fz04ZbXe9SN2/HBQYMQBX0+zt8LnLan2dwt5Zfo="
   },
-  "com/h2database#h2-mvstore/2.3.232": {
-   "jar": "sha256-LIIlzXOyOUOCudABbZJ4oAKRViIkpZTu8AwApqxQvAQ=",
-   "pom": "sha256-fqc4xbuppSWxP3KDW9aBOFPZgHMf9Kuiy4uo4OWA7Zg="
+  "com/h2database#h2-mvstore/2.4.240": {
+   "jar": "sha256-KNnq1bxSWmaw2g41vFbWTF7Kul6b6GT5F9UDGA8S1Hw=",
+   "pom": "sha256-/noNlsGdZTmuSjte21C+rc1C62m9STZYK9v8TEr/R50="
   },
   "com/knuddels#jtokkit/1.1.0": {
    "jar": "sha256-FQHOAlmriXxnRsz6+h0gis1AT7F+GsYuFXFy8meLEYM=",
    "module": "sha256-QxxAPs80ROw72ZNJIvNpOf1vCClXmpolySdBmSzVjC8=",
    "pom": "sha256-cfjoMOMzqx9I5NAy7FSiu4J6Zk+crtGlo8h815W+8eA="
   },
-  "com/konghq#unirest-java-core/4.7.0": {
-   "jar": "sha256-vrG2r47OzMOXs83OhvWcLIeSzQmO7mllaYY6bl10l8Q=",
-   "pom": "sha256-HMU/jIc5+Wgzi9DOQU++WbDGc6fB06JQfY+CQizHW+M="
+  "com/konghq#unirest-java-core/4.10.0": {
+   "jar": "sha256-6jvUM9KhM+Pc1HDn6cxB9YSNkfhsVm1CBhIefvzytpo=",
+   "pom": "sha256-JwKFGsKEz65H63F6yxb5FN/E6cD/GZpYLmUvTvSsyAA="
   },
-  "com/konghq#unirest-java-parent/4.7.0": {
-   "pom": "sha256-hflUAkAOOKwySYOxi/sQtwuZQt1V6SpONXiUx4tbw3s="
+  "com/konghq#unirest-java-parent/4.10.0": {
+   "pom": "sha256-tsPM3o83rWAOrYq51xHBVBGAaIWYGXPgtXtfnjIUPN4="
   },
-  "com/konghq#unirest-modules-gson/4.7.0": {
-   "jar": "sha256-Vkqs1zMxmn0BtQ/Pg5cvAdhFCFU3JwzX91agvVpOpzY=",
-   "pom": "sha256-5Lh7puKpRzeyuJi+yk9RFgES7LyVRZpLzeXgH8BIzmM="
+  "com/konghq#unirest-modules-gson/4.10.0": {
+   "jar": "sha256-d/y9xCTjLOvrupusHKc2MmxlgtKXnHHYyNkLKJ5YCP4=",
+   "pom": "sha256-wbJ/jqBbC/7ngFcWjezmyQeAUk9uVl3pI/JWMVFTfrM="
   },
   "com/lihaoyi#fastparse_2.13/2.3.3": {
    "jar": "sha256-dXipnwkfW7pdj+2IFhn8rZraeU0/N4dWBwrViUPxBVE=",
@@ -1453,36 +1489,29 @@
    "jar": "sha256-B5T8EGEH001xEB6tCzGyxIJzc32JGXu/mxusb/MqtXY=",
    "pom": "sha256-oiq0AqkyzobUAcU3A01FPzeuq1nlJMKIalwgeVB92jU="
   },
-  "com/pixelduke#fxthemes/1.6.0": {
-   "jar": "sha256-Lw53pVtUPDjUlpYEFr40sRZzLeNYvG7mtg6ANY9MD9s=",
-   "pom": "sha256-srTnPug05l3LuE0XByfksEyI7KemxjIibujuqt0i2vQ="
-  },
-  "com/pixelduke#parent-fxthemes/1.6.0": {
-   "pom": "sha256-yY5mlEF3v3ydItjfCbYlFT1e1BjRKVD14A8dz0/JE+M="
-  },
   "com/salesforce/maven#MavenBase/1.0.19": {
    "pom": "sha256-K6DjALx2Etaz4MDWYiw7Jv0M1s2s2JmuRWsyaw6F8c8="
   },
   "com/salesforce/maven#MavenParent/1.0.19": {
    "pom": "sha256-3OlrnKlw7dinNuI9yiDal9CakdYh1mzNzGylQAdehoU="
   },
-  "com/squareup/okhttp3#okhttp-jvm/5.1.0": {
-   "jar": "sha256-pqrH8V08LDy9Kvfs9W+XQHFkpgSy24eVKZUOMc6mmbI=",
-   "module": "sha256-sulz7WEYTDMNpU5+YuW6STQLZkh1x8PiLfjvSWB8TXA=",
-   "pom": "sha256-aNCp1oSYz/jQM+gJUKihDamZiE6Y07RMiNDpsAUd4nA="
+  "com/squareup/okhttp3#okhttp-jvm/5.3.2": {
+   "jar": "sha256-x3H0gHW3Y/bDIgVeIRKalLfeTB+vP49YrOMgsMlRejA=",
+   "module": "sha256-ORMM9gZSgNkN4ugnNQwxcLtV6y9INcK0QW87g7Hxq4U=",
+   "pom": "sha256-ruhxl7v7LXQktiQdMA6wy/+xhEycqwEpyuU5BAizP6Q="
   },
-  "com/squareup/okhttp3#okhttp/5.1.0": {
-   "module": "sha256-9Lg+E7Rr8Q9cccDL82M54X4ttXZwDaNElfulX063g24=",
-   "pom": "sha256-hwO2W8qKgsj6H3DHt4FTtAx5FrKQUS/PmA5/IaZQpzc="
+  "com/squareup/okhttp3#okhttp/5.3.2": {
+   "module": "sha256-C3d0IDpza10i/EW1IuySe74skEh91YZbZOV+AGBeRxE=",
+   "pom": "sha256-+Uc3LE3YSPdSrvaDfRUXRhxETB1Dr1rrFebyvXN7sHI="
   },
-  "com/squareup/okio#okio-jvm/3.16.4": {
-   "jar": "sha256-IZa5k800272Rnn4B9XpHgbWL7oD4YQYWPih8IDQ6lqc=",
-   "module": "sha256-kAjVopVKBoxoSCdPbuvf9IsUpw28aT0zAuCMVwzKAy8=",
-   "pom": "sha256-ZnePTQWXvOY/kewADFdcwCmzIB990JLLgIh1FVs+hqE="
+  "com/squareup/okio#okio-jvm/3.17.0": {
+   "jar": "sha256-OxPcw+FXMEfC1Qf8T3/LC7DLzZ05XaIdIOCUBuLNanM=",
+   "module": "sha256-1GF9DfcfIC5ymUcYSOYl9PNtf6ZNRsNQP3Cs9IIaRd4=",
+   "pom": "sha256-5ORCN6ZvQJG8D1sdWiu+IorAFKs8D5GM1vwCujGZkDA="
   },
-  "com/squareup/okio#okio/3.15.0": {
-   "module": "sha256-EWgmBmzrTTM2p05xcqM3UWF+w0S8UKNPmbDSSVmko50=",
-   "pom": "sha256-LXN4VBFATurDLwRzouB6sVFrmFCpKAzGGgi0eXkMzPg="
+  "com/squareup/okio#okio/3.16.4": {
+   "module": "sha256-yEQahybbGk+dTzngaOu0LfalnWR+MqnGHBW1OQ7VklI=",
+   "pom": "sha256-CPvpfh4ugVoUyvFv9ayHCFEb713ec51gwHE5UYdtomM="
   },
   "com/squareup/retrofit2#converter-jackson/2.9.0": {
    "jar": "sha256-fZTM0RRAjOGx4wxS0OQSrPMoXqLT3r1zTRdVimKcOyg=",
@@ -1493,43 +1522,24 @@
    "module": "sha256-PeUoKbiYIVU06G7aJo2kSf/L+VsYcD2lKdmYgyd0hPc=",
    "pom": "sha256-/BaPqJcZiIc331OurA9JgLP07z5hIeMww2YGHJlrBoA="
   },
-  "com/sun/istack#istack-commons-runtime/4.1.2": {
-   "jar": "sha256-f9Z5I2H03QD4xWr0ogzswAZt7qSo897Dg0ivI/wilu4=",
-   "pom": "sha256-EiKikL7dtvbpK8mZvOvDaW/NbXIhWFbSJHJ6e8LcOso="
-  },
-  "com/sun/istack#istack-commons/4.1.2": {
-   "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
-  },
-  "com/sun/xml/bind#jaxb-bom-ext/4.0.6": {
-   "pom": "sha256-zhXoVkQ5YK0sITuZqOB+9dQASf8fPw64g4SN3c4lDBM="
-  },
-  "com/sun/xml/bind/mvn#jaxb-parent/4.0.6": {
-   "pom": "sha256-zoPvIwG7pz/ZfbGSz/SaqCstSaA3JM7XyKZsdaDFl9s="
-  },
-  "com/sun/xml/bind/mvn#jaxb-runtime-parent/4.0.6": {
-   "pom": "sha256-HFffRRHcxHkQTZNb0ntpoi1LNLpjKSIhbxtwYquLf9A="
+  "com/tngtech/archunit#archunit-junit5-api/1.4.2": {
+   "jar": "sha256-1RVEzEjhycgFZw2jh24ouysH6QmE9eST0VsGHRHbtx4=",
+   "pom": "sha256-w20V+8fAQOsZfozhjET4d4xd7IzoUuXAL0lbJITq7W0="
   },
-  "com/sun/xml/bind/mvn#jaxb-txw-parent/4.0.6": {
-   "pom": "sha256-ObTY7GM3l0Di+zGP13zuOG65h8IzTW5famTs5hTDj+M="
+  "com/tngtech/archunit#archunit-junit5-engine-api/1.4.2": {
+   "pom": "sha256-0gzTmpWUeisN5vVPluY2q4E3kXB7y1sPvCnKLavXc5g="
   },
-  "com/tngtech/archunit#archunit-junit5-api/1.4.1": {
-   "jar": "sha256-WZ6whJcjV3PKY5BfUw1OinOEuLQp6qmRN1hQIipx7+0=",
-   "pom": "sha256-MqPqumpov+TTE5/kGBf91kHhIeIU+ulkHxuACDFkjU0="
+  "com/tngtech/archunit#archunit-junit5-engine/1.4.2": {
+   "pom": "sha256-vTs/jEXOt4bLLTU3J35QiAsjgEux0K9VBeOgxZKE94U="
   },
-  "com/tngtech/archunit#archunit-junit5-engine-api/1.4.1": {
-   "pom": "sha256-GY1dNHJVEsfTnZ0an2iUMg2ahq6A5xLtAk+ZK+sakfA="
+  "com/tngtech/archunit#archunit/1.4.2": {
+   "jar": "sha256-bYrfaaPxCevhs5V2T+sH+Rnp4OKrXi6hQdLmJRun0X8=",
+   "pom": "sha256-BWGCmFRShtaX+m0Gb2Wuv/f2jo7IjL8sPn13zhjyZjY="
   },
-  "com/tngtech/archunit#archunit-junit5-engine/1.4.1": {
-   "pom": "sha256-n+5dEyII4DunPwuXqZbaJD8fQU+2WcLJByK2raGRB3Y="
-  },
-  "com/tngtech/archunit#archunit/1.4.1": {
-   "jar": "sha256-apJFjFRDCOQspTTPy9tvGUfqSpyocX4IfNZx0x8tmww=",
-   "pom": "sha256-PEMEhZaX+gSgrnvQr4VeXiPI2qJvYiy8PquqO1b4KDQ="
-  },
-  "com/uber/nullaway#nullaway/0.12.10": {
-   "jar": "sha256-NOZALrhyVGjBaC2kQDS++DnZROoOu8d7SD4D75n5BkQ=",
-   "module": "sha256-xhqvAaX6KnYzQnV7MSabFph+weQ5Pv9TGJX/nQkaSDY=",
-   "pom": "sha256-W/XkwpCd2bMZMm0GROWORJ86wSxJwDCuyfswRdw5QB8="
+  "com/uber/nullaway#nullaway/0.13.4": {
+   "jar": "sha256-AlXWYgzp7JuB9bvOdqBvYhxy+c0QmR0LWprEhRqh3Xg=",
+   "module": "sha256-BQlfFIDi5QOphE0uNSOLVS1fScibLWwdy5O/rKOhTu8=",
+   "pom": "sha256-h3CeS3ZINDNgIpX469Vlaid1kBXDcx4V+4zM+ysbHaM="
   },
   "com/vladsch/flexmark#flexmark-ext-emoji/0.64.8": {
    "jar": "sha256-AS0ttRRjr9hHAmJ+ST/tzkLrfesbrjCd3O/RgasoPL4=",
@@ -1622,16 +1632,9 @@
    "jar": "sha256-fZOMgXiQKARcCMBl6UvnX8KAUnYg1b1itRnVg4UyNoo=",
    "pom": "sha256-w1zKe2HUZ42VeMvAuQG4cXtTmr+SVEQdp4uP5g3gZNA="
   },
-  "commons-codec#commons-codec/1.17.1": {
-   "jar": "sha256-+fbLED8t3DyZqdgK2irnvwaFER/Wv/zLcgM9HaTm/yM=",
-   "pom": "sha256-f6DbTYFQ2vkylYuK6onuJKu00Y4jFqXeU1J4/BMVEqA="
-  },
-  "commons-codec#commons-codec/1.18.0": {
-   "pom": "sha256-dLkW2ksDhMYZ5t1MGN7+iqQ4f3lSBSU8+0u7L0WM3c4="
-  },
-  "commons-codec#commons-codec/1.20.0": {
-   "jar": "sha256-avZllfn2p7tYzmZRjWiI1AtUfDZtImLwZnbu4ZUo/2Y=",
-   "pom": "sha256-r/ZFxYzUGsUYTZds6O443laU2Zq4dk1u5/FPcOrV+Ys="
+  "commons-codec#commons-codec/1.21.0": {
+   "jar": "sha256-TahRy2q/uYv+nrd8Xl/Ef1QU+ii5TiG3/ZpkZwXcFn8=",
+   "pom": "sha256-sjBBa6b1v534/Lbn9KbCa4+w/oXONx0T1YRu03aDCbc="
   },
   "commons-collections#commons-collections/3.2.2": {
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
@@ -1641,33 +1644,22 @@
    "jar": "sha256-4LK5gKhPxlM8XOKR8ZF7MsUH9ivK1kGY//RDaMIZaj0=",
    "pom": "sha256-FaWcDnV8bAfD0baJ1zXI46nsVpXWzrapQdQGKrIpAbc="
   },
-  "commons-io#commons-io/2.21.0": {
-   "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
-   "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
+  "commons-io#commons-io/2.22.0": {
+   "jar": "sha256-K5p7H3JvuGIW29LIMh6r4CIdvVsb6BwY4ctTgRsQR1g=",
+   "pom": "sha256-ZCXOwOp2ADXvp3J33oX4n6bb7RR6s92VuNLLxVNArM8="
   },
-  "commons-logging#commons-logging/1.3.5": {
-   "jar": "sha256-bXp0TkAnZJ+7UIld+Ul9EJ+Yx2amNwYv6NLqu7MUC6Q=",
-   "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
+  "commons-logging#commons-logging/1.3.6": {
+   "jar": "sha256-+OrYlDQBCB3qCqgktbG6QKDk7Sl6VyoPAiWBUKC2I1c=",
+   "pom": "sha256-SfwYUTm90MbErfRAch4yectTQpBrzQGnqJOZzuqnjoU="
   },
   "commons-validator#commons-validator/1.8.0": {
    "jar": "sha256-EpLkvZVpNkYaYJawlEAPXCqUYmfC4gMkUSrHUywMbrM=",
    "pom": "sha256-rQh4fwxzi1BNdoDgb6acXRp0uWPbmADEjl8jJMH13h8="
   },
-  "de/rototor/jeuclid#jeuclid-core/3.1.11": {
-   "jar": "sha256-YQbzzUZZnxpEzHn2z937hwY8CpX4z2+Z3g4uUIO/Opk=",
-   "pom": "sha256-vS3A6dN1Fn8TOTnQdApdXprF/gWGTWGs4RJxfYC4vG4="
-  },
-  "de/rototor/jeuclid#jeuclid-parent/3.1.11": {
-   "pom": "sha256-+T/FFx4EcsyDQLfOyXomFjolaNMpCEQFthjooVF1sNE="
-  },
   "de/rototor/snuggletex#snuggletex-core/1.3.0": {
    "jar": "sha256-7w3dJvbdYAa7KBc+GclddBNORETGdloYAG4L05LcKxs=",
    "pom": "sha256-5ydOkNQLsH8QV1/YDte8jAhqgRA+HVhMALqxrjKphbs="
   },
-  "de/rototor/snuggletex#snuggletex-jeuclid/1.3.0": {
-   "jar": "sha256-XALsqU5bJFi/oQuYVVZQ443GGlUauebI5JN0v76dlhk=",
-   "pom": "sha256-IbGfKgTq1ykaBhEdpQ8OmkmcyOtNY361+AOhCrYhP/I="
-  },
   "de/rototor/snuggletex#snuggletex/1.3.0": {
    "pom": "sha256-9oYkdlBlNa7G36UyTmJQk8fYwY47yqx1nvlDDbeK/0Q="
   },
@@ -1682,45 +1674,45 @@
    "jar": "sha256-A7ouzaiq01ipF9I23oVP10b25szZp0ti98UkdzMwo0Y=",
    "pom": "sha256-29pS9ELRHsCI5GAHXeBCgn0JEB93W8IoQoAZAtM3z+Y="
   },
-  "de/undercouch#citeproc-java/3.3.0": {
-   "jar": "sha256-cs8SB8VkOg4pLqszz67FfdnWULIpnZEXHcxH0WHkdpY=",
-   "module": "sha256-zagYll9YHJ1KSMexajIOPyQ6UzgHkkEdtKpDAdqT1ZM=",
-   "pom": "sha256-mk/t77P98TXzy9G6mEzVI7FwPy+eF2XEgPwbg10J7/0="
+  "de/undercouch#citeproc-java/3.5.0": {
+   "jar": "sha256-79fZUuMkQ8rXqg68lCo3h6kCgUmH1VJwHy1/uiH7Wz8=",
+   "module": "sha256-MC5z9g7vyxprUOkmbSnp9EaN4s51UXcXWy0dQb0Cd60=",
+   "pom": "sha256-A4potGlNvnzVhDNdrFwlfB/d5+lMh4yuTyw887i9YLA="
   },
-  "dev/langchain4j#langchain4j-bom/1.7.1": {
-   "pom": "sha256-1GCivezvmPHWyCQsVVZwCz+swFqVj0PS/+bhIJeAXD0="
+  "dev/langchain4j#langchain4j-bom/1.14.1": {
+   "pom": "sha256-5J1pZ7upB1tGpNi4wm1vqYteLqUalpAGHN648iJeajo="
   },
-  "dev/langchain4j#langchain4j-core/1.7.1": {
-   "jar": "sha256-fETySkI9fFUtFvmrYU+INLJEtUVuLYXJY04QJBArAZE=",
-   "pom": "sha256-oQ7OiezwiQ/7wS69vBDAqT7CYFzxw/+p2MYLLisUJDk="
+  "dev/langchain4j#langchain4j-core/1.14.1": {
+   "jar": "sha256-Pklp53H0OPe+2bhfnL9ERvm3u9LlfE+XngXTQ9l9Y9o=",
+   "pom": "sha256-abUzBw939DQrl8tDOlt0BDyw7doN8WUAtmLXoouEyN8="
   },
-  "dev/langchain4j#langchain4j-google-ai-gemini/1.7.1": {
-   "jar": "sha256-QF7DWyE1s+bLAUq8Ogl74yQ6Ht/lfNROfXV+dAT//w8=",
-   "pom": "sha256-PpKQosQhM9zg2PdbBDjHE5Dnh+De2fOy5vwYPRVBWjM="
+  "dev/langchain4j#langchain4j-google-ai-gemini/1.14.1": {
+   "jar": "sha256-TJSMs0OOgl8cXRQmqVNrGUxo2B4SKK+9C47+QxeM17U=",
+   "pom": "sha256-ie3wQX1DEBHzBGfXhrCy6mCmgZZwufv0rARTiJNnszw="
   },
-  "dev/langchain4j#langchain4j-http-client-jdk/1.7.1": {
-   "jar": "sha256-fsLr11nveJmVIOmPSs+WPXiXLiy8/Pk6getTv+Wsa+I=",
-   "pom": "sha256-pPxwClyaqg8dmfKFx0jKbmMtRcDvD4Sx9HGL0/QHcfY="
+  "dev/langchain4j#langchain4j-http-client-jdk/1.14.1": {
+   "jar": "sha256-nEBct5ahWO5OxNry8vdIi8Li+qzcj8kb3S2sl9CwNYo=",
+   "pom": "sha256-wReA/OASpMYWXemZwbm5tIF3xuscGm3cubOQvbNbOKo="
   },
-  "dev/langchain4j#langchain4j-http-client/1.7.1": {
-   "jar": "sha256-P2/FsJU9Gt1m9G1YDruQr9JLRa/PYX/uOUkfWSzyySg=",
-   "pom": "sha256-f6k1C/GAIH9AwPMqjbxrYlrLNNfLh6kyvg5xgNrmNic="
+  "dev/langchain4j#langchain4j-http-client/1.14.1": {
+   "jar": "sha256-DsM0Ahya1kPrI9IXM6W8fKVClT42jjKZ0iwaoC9zCe0=",
+   "pom": "sha256-OUxXfJaZjzR+qwbONEUbSbtuDpeeKYdZmer7rT+do/E="
   },
-  "dev/langchain4j#langchain4j-hugging-face/1.7.1-beta14": {
-   "jar": "sha256-vy+ckTRw78pKsKsVes+UQat/vUrvvghbGdJcL4DGVFw=",
-   "pom": "sha256-QyFCoVzKhQxg4KWKj/sJM7JIMwFXUPih9I+sdkHIi20="
+  "dev/langchain4j#langchain4j-hugging-face/1.14.1-beta24": {
+   "jar": "sha256-5wJo3pOj6U8ns7Guv2r2rxmy0yca5P/870rqx2D0wgI=",
+   "pom": "sha256-K83+ZP3y/YOZvokvVlxEV7dGu+rIj2KQmxEUqCMrfeY="
   },
-  "dev/langchain4j#langchain4j-mistral-ai/1.7.1": {
-   "jar": "sha256-p0dxMihQV0HDifh5rpXbKEWUab8KnKqd4SsJeKcMgGI=",
-   "pom": "sha256-Uo6pcNepIoKlmRvhV4Qo+GUWT7yT3A/60Lh3N0oIfY4="
+  "dev/langchain4j#langchain4j-mistral-ai/1.14.1": {
+   "jar": "sha256-Gybo1xBPkIGKz0X6cPwoEv/LC4Jqx8KYwK6RBYUFRjI=",
+   "pom": "sha256-lS4FuykgcHvXorYm3sGbSXEV3N3Zud8C86GWcddb7yg="
   },
-  "dev/langchain4j#langchain4j-open-ai/1.7.1": {
-   "jar": "sha256-tpspdIRp6YaavgCZBfAXH4qBm4X4vmG9yah0gWVaxQA=",
-   "pom": "sha256-4htkUZr95BDGH72AMl3rzFNjtDBHsocqpu/KMnxhmzE="
+  "dev/langchain4j#langchain4j-open-ai/1.14.1": {
+   "jar": "sha256-+IneszjrCnUs/oy309L1nSxlK1p+fYrpvM7YNyk0c2M=",
+   "pom": "sha256-H1ELAObBGUPAsSV64k1bpNc5JuueSOIDo7Ykq3BeJaU="
   },
-  "dev/langchain4j#langchain4j/1.7.1": {
-   "jar": "sha256-pyo6BVgdwxpPkLowb2e53mcogOfxldkQARZDixrW3So=",
-   "pom": "sha256-CroqqYgDZHNjDKydjt16DMastlFJKNWsDFR/Al+KChk="
+  "dev/langchain4j#langchain4j/1.14.1": {
+   "jar": "sha256-LXhX7i4cajWVZlP29ican4dDRDcItYfSRRdrsjGR0jk=",
+   "pom": "sha256-FreRamLhkdxltpetCgzl44kumPgOOFXfeN6Dv7QdLG8="
   },
   "eu/lestard#doc-annotations/0.2": {
    "jar": "sha256-Yl5U0tQDYG0hdD/PbYsHJD7yhEQ9pNwvpBKUQX34Glw=",
@@ -1772,60 +1764,50 @@
    "module": "sha256-ZGQms3XvHPIxNpJDGVsdgcBV5OKcG+BDMGjYAZ1RLAc=",
    "pom": "sha256-NU6HjGIom9LFsjtidmUGBJESMU+mFS7J+XpTuzOb1n0="
   },
-  "io/github/thibaultmeyer#cuid/2.0.4": {
-   "jar": "sha256-ThsaAKO3aVlMjY9dp61WmqhnqBuHWo54b6wEqBnriAc=",
-   "pom": "sha256-PLCprpRMOMgu60mgVm+2lxpBWnmaOgjUKeACNxoAdH8="
-  },
-  "io/zonky/test#embedded-postgres/2.1.1": {
-   "jar": "sha256-txrgUlEpZ+o6CuOJgIkvgFdza67C96nrhRaQrUlAzis=",
-   "pom": "sha256-utspdh18ivb3Gkl0tpY9mgocG51daf3oFjfGsfZGjGs="
+  "io/github/thibaultmeyer#cuid/2.0.5": {
+   "jar": "sha256-6VHT7s65c6FefT6eGnUMWwwooVj/3CAZCJukbpM1Qrg=",
+   "pom": "sha256-CBnkrCc7qzi/vH/Y6U4vcfLThz9L5sd8tRSaFZKVjEE="
   },
-  "io/zonky/test/postgres#embedded-postgres-binaries-bom/18.1.0": {
-   "pom": "sha256-rM8WPQuBWwALzewhj8l/OTN4RS+Xcyfwcr1BQ2CYmeE="
+  "io/netty#netty-bom/4.2.12.Final": {
+   "pom": "sha256-Sx6sh5HJMaM9ni+4wINDJVLPh0adtBm30kNBeONPBww="
   },
-  "io/zonky/test/postgres#embedded-postgres-binaries-darwin-amd64/14.19.0": {
-   "pom": "sha256-FLhurgoE1tG4h5+5GjsmGGM7HiwfDBwapJq/RZijHX4="
+  "io/zonky/test#embedded-postgres/2.2.2": {
+   "jar": "sha256-mxcizPv7RBt7FEDt01waIpsXPYKrJdYRHdhkK0i6Zvo=",
+   "pom": "sha256-6n2l40djozhWMBnPVB5QQ4+Se1IBj6J12t2zEB/jddg="
   },
-  "io/zonky/test/postgres#embedded-postgres-binaries-darwin-amd64/18.1.0": {
-   "jar": "sha256-O08W3PVyUNj5xeknCn38OSG2bWZTTQD482boJj6GLRE=",
-   "pom": "sha256-rBkS1B68++ESgiKFkkG7ELadGDhPfgBPaLTILr+mHxY="
+  "io/zonky/test/postgres#embedded-postgres-binaries-bom/18.3.0": {
+   "pom": "sha256-cvea505gclEoB0Q3BYRcrI6plsKk8yGsk/uumwQRY18="
   },
-  "io/zonky/test/postgres#embedded-postgres-binaries-darwin-arm64v8/18.1.0": {
-   "jar": "sha256-c5jGwZ0RWUqUTcDdx5/bthEWQxLh9QmoyGsJckAnQB4=",
-   "pom": "sha256-ser0IOUIpYaYvlHyg49iL9tTi/n8t1HAkFFbosX7K8s="
+  "io/zonky/test/postgres#embedded-postgres-binaries-darwin-amd64/18.3.0": {
+   "jar": "sha256-y2jFcjKUX15025RuYHfXDOxWv+01lZshrMdQzIDKCXc=",
+   "pom": "sha256-Uk496E6iH7GLCGUCgkTkiEtY176Vf1iqVgz12sYIpck="
   },
-  "io/zonky/test/postgres#embedded-postgres-binaries-linux-amd64-alpine/14.19.0": {
-   "pom": "sha256-iljFNphFYXpVHn0f2erjjceSL6agTBunS7j7m2SafjM="
+  "io/zonky/test/postgres#embedded-postgres-binaries-darwin-arm64v8/18.3.0": {
+   "jar": "sha256-oY7J7GqQXgT1oIqPeHC92t1jX+tU3uMyo9r4D62jyxo=",
+   "pom": "sha256-p3vTUb119NDQPiSC8dtSox6Y0EP3Lx49m9UahGSQtxE="
   },
-  "io/zonky/test/postgres#embedded-postgres-binaries-linux-amd64-alpine/18.1.0": {
-   "jar": "sha256-hF5IIlr+QE1RVhCCM/7qdGJTIy8cLiF/7RYoYmgCEgk=",
-   "pom": "sha256-ZQaVEGjghW12eNoDjSw3FTeUBSpqYH9mF9Yy6r3XINs="
+  "io/zonky/test/postgres#embedded-postgres-binaries-linux-amd64-alpine/18.3.0": {
+   "jar": "sha256-UQ/TFNo58e7M73dKkkKEdBaP7fVUAzQlSOKt6u1mtIM=",
+   "pom": "sha256-ounm13OX1cjeCfrSFPviz82aH8Qfdsa5gbcBUpaWGuw="
   },
-  "io/zonky/test/postgres#embedded-postgres-binaries-linux-amd64/14.19.0": {
-   "pom": "sha256-JNywnlVuwoQ7x7bTR7U11r3Q80xqu8Rjq9fu9cIeJP0="
+  "io/zonky/test/postgres#embedded-postgres-binaries-linux-amd64/18.3.0": {
+   "jar": "sha256-GXTDpZw64BDpgY6BY35CWq2U6qwm5O9TO0Lggf58o0U=",
+   "pom": "sha256-mToSqTDFk3YwRb8GIZWAKyjvbf8OdDk9n0EkYmROxxk="
   },
-  "io/zonky/test/postgres#embedded-postgres-binaries-linux-amd64/18.1.0": {
-   "jar": "sha256-ZdByPgJ0rT7GIw3L3+A0r27glvzhWnew+bi+cdJwKTQ=",
-   "pom": "sha256-md4tr9pbBzQ5vbmv6tSUyGaFDBAsYNBxsmXsNJymCVk="
+  "io/zonky/test/postgres#embedded-postgres-binaries-linux-arm64v8/18.3.0": {
+   "jar": "sha256-H7VVpmAsE6ETqx8MySJNWZlI6F5RrF8AE5NgVQXq944=",
+   "pom": "sha256-KQ64iuxYH5XRBn5TyAMo9tJ2BIFYR5v4WezWw3eLMNw="
   },
-  "io/zonky/test/postgres#embedded-postgres-binaries-linux-arm64v8/18.1.0": {
-   "jar": "sha256-6g8Wt1T8ChDZ2Jk7vUJsIPjHCbMYso5JtC2crByVi48=",
-   "pom": "sha256-5GI/jei/YOFy1FXK3cMcEeaCI/KAQWoctUCQoApBsJE="
-  },
-  "io/zonky/test/postgres#embedded-postgres-binaries-windows-amd64/14.19.0": {
-   "pom": "sha256-MeCJzI5PDPreCd3t6paoqbUi1wuGudsEzs3iAy504To="
-  },
-  "io/zonky/test/postgres#embedded-postgres-binaries-windows-amd64/18.1.0": {
-   "jar": "sha256-Cn6VFmDLvuPzgvi0Syw64mxKF4F8Opct7jN4yA/Jsjs=",
-   "pom": "sha256-3N1luh4SY3a714teD9HrmjETd0M32Xcm1R+xUHnABiA="
+  "io/zonky/test/postgres#embedded-postgres-binaries-windows-amd64/18.3.0": {
+   "jar": "sha256-4eK7SE93XAtw+945xpRRp6SSVimoXWIvVX/m9g3je6E=",
+   "pom": "sha256-fnWX06F9nNFqvBlna1tGzw1wbBHaeEKBOu771oq3sHw="
   },
   "jakarta/activation#jakarta.activation-api/2.1.3": {
    "jar": "sha256-AbF21xihaSY+eCkGkfxHmXcYa8xrMzSHMlCE1lhvRic=",
    "pom": "sha256-slSZQMF7aGWjT2E1t3Iu2Mv+9tC2wNs3LDDwNGvIzVg="
   },
-  "jakarta/activation#jakarta.activation-api/2.1.4": {
-   "jar": "sha256-ydtSEAzmyKrJXMOQdflXINLlYbEfgFG4HBIa1O/9cAQ=",
-   "pom": "sha256-dXeXDcCfETGkpCdp4Xce0GLwjSL0DaMEH/PhbVsv3qg="
+  "jakarta/annotation#jakarta.annotation-api/2.1.1": {
+   "pom": "sha256-r2UOyh3huYdBAGrNglB+RAjP/t0v7jOg6kY9YVCNt+w="
   },
   "jakarta/annotation#jakarta.annotation-api/3.0.0": {
    "jar": "sha256-sB9VVSKEz7FJQR5k6rynXpQtJtLheGsykUJQ5DMK+qI=",
@@ -1842,7 +1824,6 @@
    "pom": "sha256-p3AsSHAmgCeEtXl7YjMKi41lkr8PRzeyXGel6sgmWcA="
   },
   "jakarta/servlet#jakarta.servlet-api/6.1.0": {
-   "jar": "sha256-ijH0ZfNZO/I1FTGlyVIBTrg52pamBbWCW5PdVHFMSMQ=",
    "pom": "sha256-G6+Lb6bQIYAwINCXDqQ/sH32beZskNKZohZ3Dwsz5K4="
   },
   "jakarta/validation#jakarta.validation-api/3.1.1": {
@@ -1859,17 +1840,10 @@
   "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.2": {
    "pom": "sha256-SCzbRtTdL1r33IhMim3nPd/+ba9UnvNqbAd/1uQe7Qg="
   },
-  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.4": {
-   "pom": "sha256-T2Jvmnj4adPssUuUOjXlmas8psJZx1SxDwbfvKXWwGk="
-  },
   "jakarta/xml/bind#jakarta.xml.bind-api/4.0.2": {
    "jar": "sha256-DWvP5Hdj6FBHrPfDmDNtyE/4XrytCny287nT6YEkVAY=",
    "pom": "sha256-q3Jz4mpUgks7czPUlW5uzSbeE6XrPZDuYwIxk6ktcr4="
   },
-  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.4": {
-   "jar": "sha256-xQfKaajG3RG/Sv7sng1BLE+jkz//sKhGgOpXJ+hHISQ=",
-   "pom": "sha256-QKZttv0hwjXWKA7U9ZKXotnVe7jG3uIYIn0t1QBgSNo="
-  },
   "javax/inject#javax.inject/1": {
    "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
@@ -1878,13 +1852,6 @@
    "jar": "sha256-ZnSH4e5XKYzcdniF8AuGyJmy/n5y3AC2Vgpqpk8rycQ=",
    "pom": "sha256-cOAnvDT3AWWQGd1Z9W9vmE+Rom7fdajLkJZicLYZIoI="
   },
-  "javax/websocket#javax.websocket-all/1.0": {
-   "pom": "sha256-0+HW+tWkk+A8jdZpBWn1R4XTwf14OSgjhdPZunEeWoM="
-  },
-  "javax/websocket#javax.websocket-api/1.0": {
-   "jar": "sha256-3ZMAn7WqN5i82asEkqKS3a4PCx7S5Fp1hnqZJckOdHo=",
-   "pom": "sha256-pjJYBqEvmOSQ+ZWveGaf2SgmHaUrFimRdw26pGNo74c="
-  },
   "net/bytebuddy#byte-buddy-agent/1.17.7": {
    "jar": "sha256-qbqIfcolKtYbfVFTKU805vO99LJzawQ3PRNhWmlfwP8=",
    "pom": "sha256-gU7kLWsBF/S40etrHWLBbbTAtZfYOzrY2qV4HrFF19w="
@@ -1892,24 +1859,17 @@
   "net/bytebuddy#byte-buddy-parent/1.17.7": {
    "pom": "sha256-ilfiDczgDaccM+8+GdndhY/p0gQsouK8onhxcA1SaYw="
   },
-  "net/bytebuddy#byte-buddy-parent/1.18.2": {
-   "pom": "sha256-1Ar3bB/A//KEcLWpG9FXIq0zBre6H525Z6ZfkEgBmXM="
+  "net/bytebuddy#byte-buddy-parent/1.18.8": {
+   "pom": "sha256-ETFe9B64oi9hLmMJew9vrUfi0596nqy3SvXphu3e8r8="
   },
-  "net/bytebuddy#byte-buddy/1.18.2": {
-   "jar": "sha256-9VsUX0yq2pspQ+SXYuoxcbAlmcTH4jD7qK/GakpRNd4=",
-   "pom": "sha256-jdLkoXMfilQMRQsvHpHMKJ3SDHL7BYvcI77Gk6i3Ao0="
+  "net/bytebuddy#byte-buddy/1.18.8": {
+   "jar": "sha256-In0+CtUZFYCRQ/anRKwPTLIfAyFNqyjlLucAfFrX6dk=",
+   "pom": "sha256-KNSDF8boOXZoN7Ruew7Ub9hmB05LzPrJ03QbZ3hzJ8U="
   },
   "net/harawata#appdirs/1.5.0": {
    "jar": "sha256-Zf7OLgUQObfTnWpQmq3LE2qahtmH3YRHN5Eog7NXeOs=",
    "pom": "sha256-2Yn1w5+5rAGUFVYdGkIIfHpeL3dY7gHm4S0YJ6FaRWk="
   },
-  "net/java#jvnet-parent/4": {
-   "pom": "sha256-RxOVc1VJSVKXyP+Tm5oy4IuRMCAg/3c1htJ+SXq7j7s="
-  },
-  "net/java/dev/jna#jna-jpms/5.18.1": {
-   "jar": "sha256-RKxmAoCCMvPelQp9Dum4xrmec3M7aUYeZDV2YHvnTbY=",
-   "pom": "sha256-WT8axHM+AsCT6K6oru0pgZBPOYzWqJrk7nWd7JgcQHM="
-  },
   "net/java/dev/jna#jna-platform/5.18.1": {
    "jar": "sha256-rRTBsexPQ9OWIxIZ36Y16/go9zjqyfiQ6hvAd5WJLZo=",
    "pom": "sha256-OdU4qVmaRHR3CDiGXtQs+j5rPRMIbLHld7i7QxSNGmU="
@@ -1932,15 +1892,15 @@
   "net/sf/jopt-simple#jopt-simple/5.0.4": {
    "pom": "sha256-amd2O3avzZyAuV5cXiR4LRjMGw49m0VK0/h1THa3aBU="
   },
-  "net/synedra#validatorfx/0.5.0": {
-   "jar": "sha256-XfN+TrBpGSzyguSXe8pCcbaitVuzIhhUbsHzB/YlxgY=",
-   "module": "sha256-/Tug0IOZVKYfG8oVdC20pC7lKUQngFYyF4Q5HjNcUo8=",
-   "pom": "sha256-nEf1KmxKSozF0fdU1cQuGIyRvoiA9PxUb50jG6FE70E="
+  "net/synedra#validatorfx/0.6.1": {
+   "jar": "sha256-zGapN+m3WVMSxCdFLrSXDxP4gOeAv+GgCyFup6AeB+8=",
+   "module": "sha256-hMT2a84hNOQfwUK/TYMG9L0QvfXTFGw0PeZp9L6XRo8=",
+   "pom": "sha256-MCN15/Jj+ze88efTvYnT2y+DK9DDRcj0tPWAvXJOKKw="
   },
-  "one/jpro/platform#jpro-utils/0.5.0": {
-   "jar": "sha256-K4XdCC5iffnz/W0eKEcCydv+Kr0bOj4ysdpj6WlALjc=",
-   "module": "sha256-UZNP7Z3SkXlePUFVw7/uVO100rF32djdCAD8s+TZuN8=",
-   "pom": "sha256-W3+R1x69qdKKFk2/A8GNbkI3GNh9w0p/Gs52FXuAJpQ="
+  "one/jpro/platform#jpro-utils/0.5.6": {
+   "jar": "sha256-AmjPAghJlFPvuX0ZYyBLioya+UCr3Jw5NzRYKlocxqs=",
+   "module": "sha256-VC4ys6tAVuyp12E2RlYlG6FBQsi4CVC4IZtxEtBfS/Q=",
+   "pom": "sha256-o62GSA+kg2ax1Ro92GOMXXiWqN/bfkCfaacdvn/j06g="
   },
   "org/abego/treelayout#org.abego.treelayout.core/1.0.3": {
    "jar": "sha256-+l4xOVw5wufUasoPgfcgYJMWB7L6Qb02A46yy2+5MyY=",
@@ -1983,9 +1943,6 @@
   "org/apache#apache/31": {
    "pom": "sha256-VV0MnqppwEKv+SSSe5OB6PgXQTbTVe6tRFIkRS5ikcw="
   },
-  "org/apache#apache/32": {
-   "pom": "sha256-z9hywOwn9Trmj0PbwP7N7YrddzB5pTr705DkB7Qs5y8="
-  },
   "org/apache#apache/33": {
    "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
   },
@@ -1995,23 +1952,29 @@
   "org/apache#apache/35": {
    "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
   },
+  "org/apache#apache/37": {
+   "pom": "sha256-Uk7EeHr/c69rOp+voVTH8YgbZIKZtmP9v8rdoShvI1M="
+  },
   "org/apache#apache/7": {
    "pom": "sha256-E5fOHbQzrcnyI9vwdJbRM2gUSHUfSuKeWPaOePtLbCU="
   },
-  "org/apache/commons#commons-compress/1.26.2": {
-   "pom": "sha256-FChxmJXNCpE67jPiQkuagEsQ8Rl+XTWpzpnPKhF0yw4="
-  },
   "org/apache/commons#commons-compress/1.27.1": {
-   "jar": "sha256-KT2A9UtTa3QJXc1+o88KKbv8NAJRkoEzJJX0Qg03DRY=",
    "pom": "sha256-34zBqDh9TOhCNjtyCf3G0135djg5/T/KtVig+D+dhBw="
   },
-  "org/apache/commons#commons-csv/1.14.0": {
-   "jar": "sha256-LzTWn4nclNYG4lDV6yYgWSPl28LDiR01dfhshJ9/hyY=",
-   "pom": "sha256-k7VTRtiuqBQAS5x8wq7ZWwidOLMTiTZkNCuOA2mRJWU="
+  "org/apache/commons#commons-compress/1.28.0": {
+   "jar": "sha256-4VIpRSGEVvNkmjm8Sv1wzkvUZiIVGdun03jyFBpGQso=",
+   "pom": "sha256-Az9MeNYy2ojQ646tl0/BSiZDks6/EqtsaNbOp63wxko="
   },
-  "org/apache/commons#commons-lang3/3.19.0": {
-   "jar": "sha256-MnM6tLyQtFtj63JnfYhpYQA/1O0RPgexAo+Yd8sqxzU=",
-   "pom": "sha256-10Y5Bqswgf9CzzUx63k7JA+wyj8cJv1Y/IT7IwMqcrc="
+  "org/apache/commons#commons-csv/1.14.1": {
+   "jar": "sha256-Mr4OHnZnMJL10Sy3kL0qy2wqsExOpu/GnqXuF5EcJP4=",
+   "pom": "sha256-ld9zUwLAq5LOwForUeInB1jhXwpkGG3mVmLrFI69l/0="
+  },
+  "org/apache/commons#commons-lang3/3.18.0": {
+   "pom": "sha256-qiVLNztvbUa8ncqGMxsHKoq4brJeqZIf1Dlhg5LpihY="
+  },
+  "org/apache/commons#commons-lang3/3.20.0": {
+   "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
+   "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
   },
   "org/apache/commons#commons-math3/3.2": {
    "pom": "sha256-LNDbe843DBQEAlzAE8Efj9SfPzw0Cm0tz5nTY9eUimk="
@@ -2031,135 +1994,124 @@
   "org/apache/commons#commons-parent/65": {
    "pom": "sha256-bPNJX8LmrJE6K38uA/tZCPs/Ip+wbTNY3EVnjVrz424="
   },
-  "org/apache/commons#commons-parent/69": {
-   "pom": "sha256-1Q2pw5vcqCPWGNG0oDtz8ZZJf8uGFv0NpyfIYjWSqbs="
-  },
-  "org/apache/commons#commons-parent/71": {
-   "pom": "sha256-lbe+cPMWrkyiL2+90I3iGC6HzYdKZQ3nw9M4anR6gqM="
-  },
   "org/apache/commons#commons-parent/72": {
    "pom": "sha256-Q0Xev8dnsa6saKvdcvxn0YtSHUs5A3KhG2P/DFhrIyA="
   },
-  "org/apache/commons#commons-parent/79": {
-   "pom": "sha256-Yo3zAUis08SRz8trc8euS1mJ5VJqsTovQo3qXUrRDXo="
-  },
-  "org/apache/commons#commons-parent/81": {
-   "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
-  },
   "org/apache/commons#commons-parent/85": {
    "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
   },
-  "org/apache/commons#commons-parent/88": {
-   "pom": "sha256-i/cmFQ0dakO6CqkgYOVSkzyvKHOqGTlS2dSWRw+p+9g="
+  "org/apache/commons#commons-parent/92": {
+   "pom": "sha256-lPbAJ7FfZAKZXdGyx+o1v+HryItoMrMTQ2i0GZhyGVM="
   },
-  "org/apache/commons#commons-parent/91": {
-   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
+  "org/apache/commons#commons-parent/93": {
+   "pom": "sha256-qItfYWWmWb+DVEGDe8xcU+mf3nm5LPu4aYjOKVTNUmc="
+  },
+  "org/apache/commons#commons-parent/96": {
+   "pom": "sha256-LNMom0TvpTBS2c2vPwVUSDOlIKaC+cf/1AOgC7sVf5o="
+  },
+  "org/apache/commons#commons-parent/97": {
+   "pom": "sha256-FDZty+9nppuyqP6cpyicIVOBxcJQk1QqSZ+dUjosrXs="
   },
-  "org/apache/commons#commons-text/1.14.0": {
-   "jar": "sha256-Eh/OIoKRDI8MO6eTpUNrMb63EEI8vi1XSj+3pzxQjpI=",
-   "pom": "sha256-XIDoFE8iu0fay2QvZEYEGOslPwsboD6xQTwvNvChiAU="
+  "org/apache/commons#commons-parent/98": {
+   "pom": "sha256-1AMYUn9WAz4P8HiZccw4yFaqmaaF7qEScIFOfx7an7o="
+  },
+  "org/apache/commons#commons-text/1.15.0": {
+   "jar": "sha256-WNLaMPBYUSoef5FOOSQd7KTf9cJ6CFtO0vqp5yCAZ/Y=",
+   "pom": "sha256-XlFoaHvO2uoqqFVrizL1r6CO/Lwx0RuUfIZ2mHvJ0jk="
   },
   "org/apache/groovy#groovy-bom/4.0.27": {
    "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
    "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
   },
-  "org/apache/httpcomponents#httpcomponents-parent/13": {
-   "pom": "sha256-5Ch4ZwNYVsc3QgNo3VhuXlfnAgmBNYQM89c+nINj17M="
-  },
   "org/apache/httpcomponents#httpcomponents-parent/14": {
    "pom": "sha256-Xc62qyBqQZF5Jz8V0NK0cvlHK7t0fGyLfpbar3jMRSc="
   },
-  "org/apache/httpcomponents/client5#httpclient5-parent/5.5": {
-   "pom": "sha256-IlLZjPJibTGepzwPNpZXURTxc5UEuwajvJUrt1opyaQ="
-  },
-  "org/apache/httpcomponents/client5#httpclient5/5.5": {
-   "jar": "sha256-SWtLDo1fOoE5pdJjhIbTBHWLrDqcOddpifZjz9k1T8k=",
-   "pom": "sha256-X7Zn7Afcjf7Y9rsUahresLev3459826ILart2wrcd38="
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.4.2": {
+   "pom": "sha256-2O8EAAVlr/rAGbelXeW7fMgqsEAylShe9J9sjCdFr+s="
   },
-  "org/apache/httpcomponents/core5#httpcore5-h2/5.3.4": {
-   "jar": "sha256-H7TzTkthLnwSetaTM1WDWHhQsXzpscNm+d4cpJ/ix4E=",
-   "pom": "sha256-zsGQjdjoavkI22E/I6CTt1lgvEpcaI5X9u9BmYtsUos="
+  "org/apache/httpcomponents/core5#httpcore5/5.4.2": {
+   "jar": "sha256-fDSiVQbnIHtnSM756RFj7QMIG+6AXO+TDYLh2HYdYvE=",
+   "pom": "sha256-uXBfphsRBQ4ek1YXTm8JMa8m46qeEFLdPJZbzPW5SaU="
   },
-  "org/apache/httpcomponents/core5#httpcore5-parent/5.3.4": {
-   "pom": "sha256-Iyuj6AizQJPByLh2XNvqSQ4FrLfK9KQTbh9HDIykrOw="
+  "org/apache/logging/log4j#log4j-api/2.26.0": {
+   "jar": "sha256-gg3nu69DDq8uPlzLkvI+IIV5fFrE1Pf8bItmD776Hbw=",
+   "module": "sha256-oSTwJk9jCkX7b0GfRhR0KXi1tRco8J5kAwNfHWPcTCE=",
+   "pom": "sha256-pLhyPB5gXu3Cs5bdtTL6BhryQufi4mmOytUCsMNcV7I="
   },
-  "org/apache/httpcomponents/core5#httpcore5/5.3.4": {
-   "jar": "sha256-8rL9egFk6MMSDNhDe8n+pDkjnhZcFyYrPpB9qn6Xn4A=",
-   "pom": "sha256-NMsQqf+CzT+yBfasdsfpHrazHyL4wnSJUtvbm2ZXpbc="
+  "org/apache/logging/log4j#log4j-bom/2.26.0": {
+   "pom": "sha256-1K8Y0C3O/GV/Wkl/M5wUuf3lVGhsfIHF+Acr4WXbdXg="
   },
-  "org/apache/logging/log4j#log4j-api/2.25.2": {
-   "jar": "sha256-n9Zsn+C+oG+pZmwUeYmkbK+qkrSoh1NpfTlFzEMzjLs=",
-   "module": "sha256-WPeF66u6zDA/Ow5aSF91X9qzKQ9p5JsDT4lj0ngjZV4=",
-   "pom": "sha256-CVYJaiUCQIyVioMXTytqV9yy5bB7uRTISHMrRLirvcM="
+  "org/apache/logging/log4j#log4j-to-slf4j/2.26.0": {
+   "jar": "sha256-SjVXGMkoV0enzONK25/vXXtWjrUyFn7bwCe1vPXfSR8=",
+   "module": "sha256-wmQ/VD4yfxCYl9vADX+867Ba1W5kESPporv20bqFyrs=",
+   "pom": "sha256-WEA3dSgItZ+FjkgmEOkyHf/ShPFHyL2H+cpIAa2yyf0="
   },
-  "org/apache/logging/log4j#log4j-bom/2.25.2": {
-   "pom": "sha256-Tym32cLZcP0qZpcXa/fd3EFQifYNaW0ov98xsk6S8Rw="
+  "org/apache/logging/log4j#log4j/2.26.0": {
+   "pom": "sha256-5fqx/dFG24mAzuDdE4P1+vinkmYG+si9qpv+8XyY1cQ="
   },
-  "org/apache/logging/log4j#log4j-to-slf4j/2.25.2": {
-   "jar": "sha256-UpAW93Gh35PFfJqV36tnkOWMEJ38xTYCnMKdaVFL5FI=",
-   "module": "sha256-IEbmOfpo0+/QwMUkTUAYW9SuZL2wXwWICYDUmQdjmrY=",
-   "pom": "sha256-g3RcqaiU7kH8715xQwjnSoFi7HvWjV+o6v8akWRtbqw="
+  "org/apache/lucene#lucene-analysis-common/10.4.0": {
+   "jar": "sha256-jnaMmyo4cPH8JlUYFRZpnnGaVrmq+GZCJqEa59kMtOk=",
+   "pom": "sha256-6B/PrGxLbM+LwQ9Ym7Nqx+m+kDhYUUg3R7BuvBMdp08="
   },
-  "org/apache/logging/log4j#log4j/2.25.2": {
-   "pom": "sha256-HYBXBY0LBcj3clyhrbpoc5y+rHWJjsoGpIymEVRsA+w="
+  "org/apache/lucene#lucene-core/10.4.0": {
+   "jar": "sha256-j4lNIRqBI5OMy5/2gn0TZ0fg62sXgq2mrJCGqpEbUuI=",
+   "pom": "sha256-cB+yKJksb1fcOGY+b62jN+V1b9MQjQzB0Yos4OBBPeM="
   },
-  "org/apache/lucene#lucene-analysis-common/10.3.2": {
-   "jar": "sha256-FAPg3yA6kDdigBW82cpGz6iZQwvfuTk3TM7MNM3N9Gs=",
-   "pom": "sha256-RFxi6t+4yBF2WvOJW10AjOHEGV8A0k14fb5rBAmUXQI="
+  "org/apache/lucene#lucene-facet/10.4.0": {
+   "jar": "sha256-xNYCo4mUWoNHvDn5BOi9JQTYIzM/XPnaFs2jZMb56ug=",
+   "pom": "sha256-ggPFnzejDx2wAb56soTWXEnyDrkCtuA2hQ027MFeGQU="
   },
-  "org/apache/lucene#lucene-core/10.3.2": {
-   "jar": "sha256-yDWjzCfNVywsjZN3HFOt/pe8EeGrzDU7h6XSkPigGgg=",
-   "pom": "sha256-td+QeIHDN+zTDEne3DXsQKbhFB9vxXZj40xTZltRHC0="
+  "org/apache/lucene#lucene-highlighter/10.4.0": {
+   "jar": "sha256-ZRYi2LF1HmRN7miVbXTri0wkC9mHqnX2goM7RxbI21c=",
+   "pom": "sha256-0tHW1+vFujkqIQEU+M4csG8cLSTj1Tqtz9QvT+6U/+4="
   },
-  "org/apache/lucene#lucene-facet/10.3.2": {
-   "jar": "sha256-nOtAGQ517KUKJ9+AxdEG1/J/EfyfljMbGJO+AX0SPSA=",
-   "pom": "sha256-3cTnSs8dvN6VjuE2JpYmlPz5mp3sroB0hn+wDxgCQnc="
+  "org/apache/lucene#lucene-memory/10.4.0": {
+   "jar": "sha256-M6UVCGYu7lfDZCKI+m/npolRq6fI3vDSZyW07AIvRI4=",
+   "pom": "sha256-23qAi4ly4vS0cWsLztt2k9nGYY+IqCWFG9RVWb8wBW4="
   },
-  "org/apache/lucene#lucene-highlighter/10.3.2": {
-   "jar": "sha256-2cQ1TowJtGXl+eEbEF+ZvSdIHw2G7F4j4dMhS7KkPAk=",
-   "pom": "sha256-6ldRQrgiuKeH86mdBUt/LuGB1W/SnbkEU7xsfP95ee0="
+  "org/apache/lucene#lucene-queries/10.4.0": {
+   "jar": "sha256-xc+7iS36eNJy1sC0ZEIVnXX5Kt/XV3wDv1/p5gZ7R1s=",
+   "pom": "sha256-eLfS6ZBllAAgdMEIp+4/e/KxhGKCMJVWZymNY77ib2g="
   },
-  "org/apache/lucene#lucene-memory/10.3.2": {
-   "jar": "sha256-Z9BTRXkdAS4dchiXM6dsl4hwKzVRBk4eqs5nU6olW6g=",
-   "pom": "sha256-9LnJkx+9O668bBANGZHnr4RG+CN5uxxpxYvZGZ9VW+M="
+  "org/apache/lucene#lucene-queryparser/10.4.0": {
+   "jar": "sha256-RjXyoU6cAVdMTPmtYOAYqysEG3iJNpEHqZHvlQZIyEc=",
+   "pom": "sha256-fFg7DBV99uRSVElfEHDCL01W+Yk0GA9YDG6Pi4m3FhQ="
   },
-  "org/apache/lucene#lucene-queries/10.3.2": {
-   "jar": "sha256-RfmJTSqj0UOnmpgPqUHXL3M7Tr1L5mwLGnnUKOag21c=",
-   "pom": "sha256-qzsGG2eHRGEvrp+NBv4Nkv8a82eQsxa6vnoZUkcwa8Y="
+  "org/apache/lucene#lucene-sandbox/10.4.0": {
+   "jar": "sha256-SfWqdapu2hZmUr5PKU4u/HIOWbkyXub2BAMWbtyg5ww=",
+   "pom": "sha256-mMsZ96GjUsT3flvAkVtCUItXMt+zzoE6NWiVjSX4TK4="
   },
-  "org/apache/lucene#lucene-queryparser/10.3.2": {
-   "jar": "sha256-drlQ7T09TTlFYYoL5238XZ7pDiT483SK4Hdcjb3z1rg=",
-   "pom": "sha256-7ccAzTciiDsJdedvqmXEv15FmPG5xDUKbK7YEZrMKFA="
+  "org/apache/opennlp#opennlp-tools/2.5.9": {
+   "jar": "sha256-vC0oCCYHshH98xhcFJbqjhMPof4b6thWItOEh5IAF+I=",
+   "pom": "sha256-OKXHph0FEu3X4KpdVmWW0W9P0KlSY54ghTz9cSCBCc8="
   },
-  "org/apache/lucene#lucene-sandbox/10.3.2": {
-   "jar": "sha256-ZwtxPSCWFemSBsQZ0Zu1pTMCXWf8tuQOJgBrKgnmIFE=",
-   "pom": "sha256-LCHL5A4z1/md9scSZepoqd+rO61+kjcxynggTmB+2xk="
+  "org/apache/opennlp#opennlp/2.5.9": {
+   "pom": "sha256-oF0+On5Vu9MrWUcZpz7jyagYG6FzwptaxuUur2sFVaI="
   },
-  "org/apache/opennlp#opennlp-tools/2.5.4": {
-   "jar": "sha256-Xv7bJtDpflNweo0vDi4o8F/PZU/OKjP4v+EcLUwqT+k=",
-   "pom": "sha256-/UVXkW5ld1lWw36M3afZrSvKd4opyY1qXG4xth+D1WA="
+  "org/apache/pdfbox#fontbox/3.0.7": {
+   "jar": "sha256-gUnZiXq1BPej83l9VSzYkl71gUm03j+0cOtG10fmj4Y=",
+   "pom": "sha256-o/xYnFZLQbybtLty0XPM5fjCM10uZtY0SJtqiwS/63o="
   },
-  "org/apache/opennlp#opennlp/2.5.4": {
-   "pom": "sha256-Qz0Ic+wnz+Gxog6mQ3c6LymkCh/eobtdGCiy81NQwps="
+  "org/apache/pdfbox#pdfbox-io/3.0.7": {
+   "jar": "sha256-uag4KRl4BpCG77zR9iuBueSmAW5h3SxoEE7p9ML/mXs=",
+   "pom": "sha256-dCz9VwGuLNV6HS7mG+z+G9FUm6dwTH+xcZN/rQECFLY="
   },
-  "org/apache/pdfbox#fontbox/3.0.6": {
-   "jar": "sha256-egn8sMYw5HGsJrNHykWg2K71qWnMWa6/8cV/6SKT4rE=",
-   "pom": "sha256-RP18HBKL1r/1Kj9kvHiIcQD6zS5J8rJoGGMHfGdoFa4="
+  "org/apache/pdfbox#pdfbox-parent/3.0.5": {
+   "pom": "sha256-HKnfIMk56uhgJQonn+oCoRzdK0DkJa2Q0M5Ma3d8gpY="
   },
-  "org/apache/pdfbox#pdfbox-io/3.0.6": {
-   "jar": "sha256-GR6sY3Vv8NvIQeOX6Xz6DL39JRWXLWDvVjmgqohKfkc=",
-   "pom": "sha256-EClai3kj970whlODleHVo/XLQ/503tNMsHwy97P0X4U="
+  "org/apache/pdfbox#pdfbox-parent/3.0.7": {
+   "pom": "sha256-z60fFpQrxTkWiDsxQ/JRfseUc3Es1yNKWopxwQsPrnQ="
   },
-  "org/apache/pdfbox#pdfbox-parent/3.0.6": {
-   "pom": "sha256-EdzNtSovFEpIui+89npGrcTaN5JZQ/xNkhLfiSMxqN4="
+  "org/apache/pdfbox#pdfbox/3.0.5": {
+   "pom": "sha256-oFmNxJdGm9W/HEjFubAmcqJlaQG435sfG6pJy3huZYM="
   },
-  "org/apache/pdfbox#pdfbox/3.0.6": {
-   "jar": "sha256-h7kSK3j1If74PigG2Y5+SD4Enwh+piZ7ctMZ9nIBkQE=",
-   "pom": "sha256-PkOO4NLXVJ0IVPDy5LJnWK699Ocv1JMTSafHLzPI1S8="
+  "org/apache/pdfbox#pdfbox/3.0.7": {
+   "jar": "sha256-fO+nF2IjMJUbQ0Or8eXTa8yxH0uiRdeKqnMlHQj+xiM=",
+   "pom": "sha256-3nkpJ2LYVd1pqOVVyeDm3kD1OP+9l9AS0bs6TQRa0Ec="
   },
-  "org/apache/pdfbox#xmpbox/3.0.6": {
-   "jar": "sha256-ATRBZTxgKBTu5Bo82DBeBlCHQN5/u/dRxTR/o8TSJ/g=",
-   "pom": "sha256-LwFS3KrhAotX9y88wYUreM/4KNMNEtwefwuh4cGi9XY="
+  "org/apache/pdfbox#xmpbox/3.0.7": {
+   "jar": "sha256-pTB9h3ZBA+YZS7+4AKj3msutLfMtWdq8oiUqv5I8QBo=",
+   "pom": "sha256-fnE6xU8e5I9oIwDC6yft4ZEe9vVZRit38rkS6gPCm1E="
   },
   "org/apache/velocity#velocity-engine-core/2.4.1": {
    "jar": "sha256-HBkVfRFx1WAIjkhb6XyTp6L36fVuUX8KMCc8XDnfYjE=",
@@ -2182,42 +2134,22 @@
   "org/assertj#assertj-parent-pom/2.2.5": {
    "pom": "sha256-TeW1pTWrd9GKtRYTfuTfTKVQlYCSpb+VqkefdSIEBkY="
   },
-  "org/bouncycastle#bcprov-jdk18on/1.82": {
-   "jar": "sha256-FM3i/fqoiQSAqOW2es7vDJD5ZoLB4jwTO6/cngsyVc4=",
-   "pom": "sha256-IIFtWAs+mNGQCnGsqBnsns7HimpKN+ejwMbCeTkDlD8="
-  },
-  "org/checkerframework#checker-qual/3.49.2": {
-   "jar": "sha256-M7HYssSwD31PS0kxQkJ08/cpR0zjqHzqCah5l2odyus=",
-   "module": "sha256-2qMZqqMe/EhdFuOrYw48uP5PQTz91EYisQBJxURdGQQ=",
-   "pom": "sha256-CX6h/cRnRIxon1YUr26j0+ZZvz9LQuBiJuYPKuV7vfk="
-  },
-  "org/checkerframework#checker-qual/3.49.3": {
-   "jar": "sha256-Nn7b8v6fYGwf21qLpuHJwnYlmT4f+VTjho3nC8xkFrc=",
-   "module": "sha256-dv9CWNsfoaC8bOeur0coPfEGD9Q3oJvm7zxcMmnqWtM=",
-   "pom": "sha256-i+QBdkYoXZFCx/sibPuARFwXfcfBNjsj2UH6bJuwXc8="
+  "org/checkerframework#checker-qual/4.0.0": {
+   "jar": "sha256-oG8IvF36UddRzFvSRTRDqZoUgl1XvTxXbeJkjSyZ/Lg=",
+   "module": "sha256-ln2QDRHjn0Odlp13jowgxLszARwlhlgNGHvH+206KEk=",
+   "pom": "sha256-ahhIdMIp+tXF8KOgnP+3qZS8e9NnrOsw54Fz1lE78gY="
   },
-  "org/checkerframework#checker-qual/3.51.1": {
-   "module": "sha256-sU5zwFoeM/ddSLfYBDH5QqpLIQ/Pc/YKQkXMP91p/yI=",
-   "pom": "sha256-dQgGzZygmZ5L8vel1lfSNqNrtzYm7mpI8p9VXiB0UVA="
-  },
-  "org/checkerframework#dataflow-nullaway/3.49.2": {
-   "jar": "sha256-2y5xX3NQ21sn5t99SedMrwg9F6reAJxqnpyebwywE8I=",
-   "pom": "sha256-TYIl9uD05jSg4bSNNwLHSKXdKreAqFdNNf/oOrywRzo="
+  "org/checkerframework#dataflow-nullaway/4.0.0": {
+   "jar": "sha256-QDi5T0pY9YlaGd3pycBO5MyL8l6D1O8QFSQo52B4P5o=",
+   "pom": "sha256-MHAZFq+kHJtUGHSAsZrK+09uOwjf612+fxZ8fx7nn6I="
   },
   "org/codehaus/woodstox#stax2-api/4.2.2": {
    "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
    "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
   },
-  "org/controlsfx#controlsfx/11.2.2": {
-   "jar": "sha256-BDwGYtUmljR9r4T8aQJ0xhIuD4CjFXo1St086oPA3qk=",
-   "pom": "sha256-1GOhe255/Ti7CtmVmgCcXAdK7BjMncSdqRWsVfxNMXE="
-  },
-  "org/eclipse/angus#angus-activation-project/2.0.3": {
-   "pom": "sha256-00lnOGg3iZZGKSpFGj7PHk79EmLCkbN9FeENPZDsK80="
-  },
-  "org/eclipse/angus#angus-activation/2.0.3": {
-   "jar": "sha256-pr01xTjPkP/5Qa1iWMQMCPygtcnD9TbGVxFPJ84FJ6c=",
-   "pom": "sha256-NcnhYgmychJhNU6K6pcWJmSK2dQgHSIb2WkB2QA3LaA="
+  "org/controlsfx#controlsfx/11.2.3": {
+   "jar": "sha256-MaeZrV1VIoGVhCiA9MDhxPvMhVwEcNlF0JMywQ+ufbQ=",
+   "pom": "sha256-LTu74XI8etUnjOXJauVdl7LN+1jhTEI+xl+PMzkIyd0="
   },
   "org/eclipse/ee4j#project/1.0.6": {
    "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
@@ -2225,30 +2157,26 @@
   "org/eclipse/ee4j#project/1.0.7": {
    "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
   },
-  "org/eclipse/ee4j#project/1.0.8": {
-   "pom": "sha256-DQx7blSjXq9sJG4QfrGox6yP8KC4TEibB6NXcTrfZ0s="
-  },
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jgit#org.eclipse.jgit-parent/7.5.0.202512021534-r": {
-   "pom": "sha256-fjiAaoU2kaSdsW6sg2/mtiYnaUOxCLZ3VKPVx0D7vA4="
+  "org/eclipse/ee4j#project/2.0.2": {
+   "pom": "sha256-u3XRp9b+0FWVGEblmCIl13LW3sDxvYrl2nlIuwt+trk="
   },
-  "org/eclipse/jgit#org.eclipse.jgit/7.5.0.202512021534-r": {
-   "jar": "sha256-FZe8eKjYwBFpdtRqlIcqLMKGVnDrpNsLn1GBGzSTbXI=",
-   "pom": "sha256-bJVN/BDxwwG9uiXT1jCfd0eYBDY891VuUei7NxRVXGQ="
+  "org/eclipse/jgit#org.eclipse.jgit-parent/7.6.0.202603022253-r": {
+   "pom": "sha256-Gyfwh66N5oI7rDQ3iMszFe/S5dKaEXZm/nWj/WVGwpc="
   },
-  "org/eclipse/lsp4j#org.eclipse.lsp4j.jsonrpc/0.24.0": {
-   "jar": "sha256-dyFXLoSdTzWbRu3lXVYEuYL/SY0NkuvHDhgCn1mCPAg=",
-   "pom": "sha256-kY8QW1fA842FplkTLD77OwSisFUyjtkroXthhDxxvNI="
+  "org/eclipse/jgit#org.eclipse.jgit/7.6.0.202603022253-r": {
+   "jar": "sha256-oZv0QZBRZ7Oual3VjxlUq/skOt1CDjggcF3VvePjVgM=",
+   "pom": "sha256-juyILa3+FAIv6OGJcofDRVCyfUhhaZGs3vBHcPJkJoo="
   },
-  "org/eclipse/lsp4j#org.eclipse.lsp4j.websocket/0.24.0": {
-   "jar": "sha256-ykrfxOJGqkrxfJM5CxJfVPD4N9OItimV5kT8R8o0TEQ=",
-   "pom": "sha256-+hS27PYD01Wuq5hDH+dMq5hGBwPhif48ks7U9pSfnWQ="
+  "org/eclipse/lsp4j#org.eclipse.lsp4j.jsonrpc/1.0.0": {
+   "jar": "sha256-lkf+sFJL92PIeOEquHimhBArgczLP3f+7L7HCdVPm7s=",
+   "pom": "sha256-wJiSNnT2N6Fh8VZNaBBCpDQUBYGTUnewLU21JrI/hWs="
   },
-  "org/eclipse/lsp4j#org.eclipse.lsp4j/0.24.0": {
-   "jar": "sha256-LK6jH/oqvRPG9dE0ib4HGtCPEI6ug6NEc6xy2Wz3KSI=",
-   "pom": "sha256-QVoIzIJRwx11jcbNLJ16kLoWWbC+3l0meVVpe6MBtyo="
+  "org/eclipse/lsp4j#org.eclipse.lsp4j/1.0.0": {
+   "jar": "sha256-zNeIk/rMa/zDWdVsugXT1bhetB5MQNS0IVykXbX0Ftk=",
+   "pom": "sha256-jmyWjEXZJS5iGf2Vojo4JKYSCCgIJ4ehCFYtAsQXivA="
   },
   "org/fxmisc/flowless#flowless/0.7.4": {
    "jar": "sha256-QrMexsvxDmx3nl2cSnbzV8Xkfa045AXJqcoaX7HepbQ=",
@@ -2268,150 +2196,114 @@
    "jar": "sha256-4pEAWo4yM7A2RQ0SbLzScNW0Ujl3GZSVGcM8i6CeJXw=",
    "pom": "sha256-RxdpNVcNIb1oX5VaJavPbwFwmrtaN3Wsj6iVA3fKSZ0="
   },
-  "org/glassfish/grizzly#grizzly-bom/4.0.2": {
-   "pom": "sha256-y6e10IfY7/ejLCI01iZCHLlIMCbaCGuAviofcNO1ZZs="
+  "org/glassfish/grizzly#grizzly-bom/5.0.1": {
+   "pom": "sha256-PFY7bUYg2nLpUM0teepBxOY8YNrGSWBbfzVouS+WhEA="
   },
-  "org/glassfish/grizzly#grizzly-framework/4.0.2": {
-   "jar": "sha256-zBIeeJplzVQu1FGtvWmxvxYyM/8OVfumYwGJb+0wyBY=",
-   "pom": "sha256-6t9D2crgPzQMavmLc9fEerafd+k9OP2W1toEr3MnwoM="
+  "org/glassfish/grizzly#grizzly-framework/5.0.1": {
+   "jar": "sha256-ul3WcGo1y12GxAUWsZwLPGRHEcwF86Sjpx1vu4fOcxY=",
+   "pom": "sha256-bl2CnhWIwkTrnconOzYpvQtSzbItv5kocgT+4nKSdgg="
   },
-  "org/glassfish/grizzly#grizzly-http-server/4.0.2": {
-   "jar": "sha256-tAfmdFsJgfH25wsS9z4He62MWHypOfFWegxmR57Bohw=",
-   "pom": "sha256-5o1kXUXO91e5efhO+z/BMupcwMrGjITyoLu7E2SDfQk="
+  "org/glassfish/grizzly#grizzly-http-server/5.0.1": {
+   "jar": "sha256-pU9vIuBot3RjQoLE2Cbpe93jnCq5Z84DMBUEfWIpzZU=",
+   "pom": "sha256-LBPNQzm/iBHISrtH6X/DnjauTMPuhGTw5i5ptKKZgCs="
   },
-  "org/glassfish/grizzly#grizzly-http-servlet/4.0.2": {
-   "jar": "sha256-OCI5UYe3scXFk6WM7MrI6DG//zEnqefH13GY+DZ5NrE=",
-   "pom": "sha256-uRIINv8LSwQN83kziX5780xw4vcBqdVGYvos4izeo2w="
+  "org/glassfish/grizzly#grizzly-http-servlet/5.0.1": {
+   "pom": "sha256-DL6XMDCs+zSKQ4DJiohERZp6LEXgOTqk372ZSrZuXzo="
   },
-  "org/glassfish/grizzly#grizzly-http/4.0.2": {
-   "jar": "sha256-g77A9sPPZWQr1g+S9pmZyOX5YsMajDGSH5ND3TRRxpE=",
-   "pom": "sha256-ZDbRIggX+t7NiF131QvKMYbewLM0Sco4+dHkAifb/Fk="
+  "org/glassfish/grizzly#grizzly-http/5.0.1": {
+   "jar": "sha256-zrlw3V8Hm87veT0Xcps1KfoLdempA6yYX68TS46FzFI=",
+   "pom": "sha256-cvZGQPqxIOnqazYKAOnJk2805NUErPoeGLdHKEzWnt4="
   },
-  "org/glassfish/grizzly#grizzly-project/4.0.2": {
-   "pom": "sha256-bG830vIHNtdEKV63WevYhxjr0VuEoT2mFE3gzIyIlhc="
+  "org/glassfish/grizzly#grizzly-project/5.0.1": {
+   "pom": "sha256-Zs0MtoWi3GQ+RvBLBmtXMLZYzh+Emz5HgIgtr+0WI08="
   },
-  "org/glassfish/hk2#external/3.1.1": {
-   "pom": "sha256-Q1ET1J40IK3AYKMJqt75EHphOYgdgpRHhj7WWYygF48="
+  "org/glassfish/hk2#external/4.0.1": {
+   "pom": "sha256-uUV/I2s1W/2g+FhVL59ilLN/Ya/F003P5ypyP2Hyl4U="
   },
-  "org/glassfish/hk2#external/4.0.0-M3": {
-   "pom": "sha256-h4t5Hl6qPIcE76MFUNGl5XF9yA0xS+a8szPMBWgC3WM="
-  },
-  "org/glassfish/hk2#hk2-api/3.1.1": {
-   "pom": "sha256-cZcycKIuCVh3fXK8+0SqW7wcpsoiIHm9XxfLlyEfbpg="
-  },
-  "org/glassfish/hk2#hk2-api/4.0.0-M3": {
-   "jar": "sha256-ZvhZkW5qfeNiKXOs9/ZyqJXJusgWIggN+7laybAhsfg=",
-   "pom": "sha256-2ldYwcrGDJCVjWfLuaP++EZVE7gyTvQ/9si2VeHjJtc="
+  "org/glassfish/hk2#hk2-api/4.0.1": {
+   "jar": "sha256-/ivTi5IgHTjF9EsZJ/0aulZk+v6mlCt/L5zl49A1X1c=",
+   "pom": "sha256-+SNzNpFnBtsOyufMnp/S1epYZEykn5BM9kxPW3DEe1E="
   },
   "org/glassfish/hk2#hk2-extra-parent/3.0.0": {
    "pom": "sha256-7QQT8DTUZlo32xhiyiquiq9NjKuJTSrKTna7zN+qgFk="
   },
-  "org/glassfish/hk2#hk2-locator/3.1.1": {
-   "pom": "sha256-Jx4a0fedi3l+kDJ1/BdNXui8Lod0MjC283fHLwxNBsY="
-  },
-  "org/glassfish/hk2#hk2-locator/4.0.0-M3": {
-   "jar": "sha256-KQAnOV2Vv8u19AyZI3am8hx1v2PJyNTfPPwDS6GoXe0=",
-   "pom": "sha256-UPXyftFr6i4tPdqL7CtLQIr6plzyi3ySP/KwK9cQkSY="
+  "org/glassfish/hk2#hk2-locator/4.0.1": {
+   "jar": "sha256-sYeCwUYNC38BBQ9027dwvmK/KombUFC0GtpEVw0Vheo=",
+   "pom": "sha256-GOZOg6Ee2vUCaft5EFo1v5EYmtbbn3pB9MOWbZFCkw4="
   },
-  "org/glassfish/hk2#hk2-parent/3.1.1": {
-   "pom": "sha256-u/kqbG0phpvXT9TOo8g0bgvQORe6kf8Rc6M4E9tdSRQ="
+  "org/glassfish/hk2#hk2-parent/4.0.1": {
+   "pom": "sha256-iinP7lHR+sgPwFFmGkZhLM2NB3pKcgIbdJhsTJB1Xec="
   },
-  "org/glassfish/hk2#hk2-parent/4.0.0-M3": {
-   "pom": "sha256-r2nz6US27idzz1BnoGR+pbNkKj60iZUTT2lPQFaO4jo="
+  "org/glassfish/hk2#hk2-project/4.0.1": {
+   "pom": "sha256-quFeYmSVl19QSu9RsCgyvaZ1tJ9Z5xmsDrbseCt0MBw="
   },
-  "org/glassfish/hk2#hk2-utils/3.1.1": {
-   "pom": "sha256-9jp0ovDWaukmsU7dbk9W28NvctqQxZo/D/YCvNP3neU="
-  },
-  "org/glassfish/hk2#hk2-utils/4.0.0-M3": {
-   "jar": "sha256-unCHgn/omvPYJPwmVWyYXOmvoMww+qJOi2UUXKD+/PE=",
-   "pom": "sha256-YJoXFaqpUEu2K0tT6Ndf61iAfGtYdDrV88HYw9S4RIY="
+  "org/glassfish/hk2#hk2-utils/4.0.1": {
+   "jar": "sha256-SJcLKHX4W4T1AanKY0xeLEyGq9we/2RTeG3NMlIuJjQ=",
+   "pom": "sha256-o++MAmTOQCvH49Xt++NFdA8cHyV554MEYtKPISYLr6I="
   },
   "org/glassfish/hk2#osgi-resource-locator/3.0.0": {
    "jar": "sha256-oYZsz92qKfGNpdOd9mKJSrLdmQKZSlAA52RPbMHjflU=",
    "pom": "sha256-nxPzihfjMzJMF7uo68PDkvZq3rkVZAN3XN5V7HMe7Pw="
   },
-  "org/glassfish/hk2/external#aopalliance-repackaged/3.1.1": {
-   "pom": "sha256-WEztva7OI/utMabFsHInu1xPx+NU0/fbGmBxJdZxcZo="
-  },
-  "org/glassfish/hk2/external#aopalliance-repackaged/4.0.0-M3": {
-   "jar": "sha256-ZcCruUbSqzoSN8YQ8kvxXwRpYVHpyvvhr6bO5S++1e0=",
-   "pom": "sha256-V9aw+yZOT3V7k1nvKC2cmXhG74JSSlA3Kj6GN8WKYe0="
-  },
-  "org/glassfish/jaxb#jaxb-bom/4.0.6": {
-   "pom": "sha256-frfNg7krfC/QqK5mvLNQY1TxZqE/gtKmbB2WJZcy0qU="
-  },
-  "org/glassfish/jaxb#jaxb-core/4.0.6": {
-   "jar": "sha256-670nQge0hg0NxuLUTW29tZRc7eASItLlBmHUX11GwPc=",
-   "pom": "sha256-5QE5dojXYwFJGmZA/I5PmoW+EkwaGc0+9Aa/BXv4ELc="
-  },
-  "org/glassfish/jaxb#jaxb-runtime/4.0.6": {
-   "jar": "sha256-HA1X+MJflgXVovetCodYGJN3ashbALEBsmUSWO2qkRg=",
-   "pom": "sha256-XBFy9Czz+rcUb6M4ITeWxkhD/fMipZPiRT3M8pgGYTE="
-  },
-  "org/glassfish/jaxb#txw2/4.0.6": {
-   "jar": "sha256-/MdJeFQS7zgG/eHOcPk+9aAGXcxH/kSbyHHbB5XLEa8=",
-   "pom": "sha256-avFKkbP56eMX96WOgNy+/T308vIFRINZ/zocWQFic3Q="
+  "org/glassfish/hk2/external#aopalliance-repackaged/4.0.1": {
+   "jar": "sha256-rhccoWj6gAl5g160kzae9e8GrYS+7BLwtUQoa4u3juo=",
+   "pom": "sha256-QcfjL5SiNlP4X1IzVJwbX/YGqEt0moZZ9+8VZpTRNgE="
   },
-  "org/glassfish/jersey#jersey-bom/4.0.0": {
-   "pom": "sha256-xUcMOr8/QtNyHQo137qtS6NkMJy36M8vyBBX+R1LFhs="
+  "org/glassfish/jersey#jersey-bom/4.0.2": {
+   "pom": "sha256-EjPg0OV9fSCzEd5GNk9hF4LQlqMkpPtKzEDFUVehguc="
   },
-  "org/glassfish/jersey#project/4.0.0": {
-   "pom": "sha256-AxgU8a/mE6OUS5+K/ekHabew9cTHZ665fFopnV+mvxU="
+  "org/glassfish/jersey#project/4.0.2": {
+   "pom": "sha256-B+gRzkC/ePfHJYgDYvynnpWpg33eVof/w4l3Faxunc0="
   },
-  "org/glassfish/jersey/containers#jersey-container-grizzly2-http/4.0.0": {
-   "jar": "sha256-hwJuwE1+udvbAAIg1Uypkw9MTQSB/RhkTroHovBAyVU=",
-   "pom": "sha256-uvsXcNbWMs3d7c/97C4Sqmb7x9YkoAGSsUpu8QIwIPU="
+  "org/glassfish/jersey/containers#jersey-container-grizzly2-http/4.0.2": {
+   "jar": "sha256-vU8zGKd+GGg0przCEQ6uSqgnpG2CIn8q9Px6UiVuXpM=",
+   "pom": "sha256-dhk3tAbPqnIq6+UwDQ0OfDQsn1bwUn58SrTFC8f7fBY="
   },
-  "org/glassfish/jersey/containers#jersey-container-grizzly2-servlet/4.0.0": {
-   "jar": "sha256-8vgixexSs7jnKuwQVIxDJMOJWJ0sYtdLJA81DCAnEP8=",
-   "pom": "sha256-l050jqVCcVWuC30u8CUdDviskTblit47C+afCmBLeAE="
+  "org/glassfish/jersey/containers#jersey-container-grizzly2-servlet/4.0.2": {
+   "pom": "sha256-/DisMCBoQVo44jLp00NyiwID/CYJOz761bLN1vuBifw="
   },
-  "org/glassfish/jersey/containers#jersey-container-servlet/4.0.0": {
-   "jar": "sha256-ckfY37DUlQmRaQWAYGxa2TO5F8an/oW1JW8j8oeCTA8=",
-   "pom": "sha256-V1zTMUcq1HkWWuVDODpFUoCJ8RVba/yI/WsgDkAq6T8="
+  "org/glassfish/jersey/containers#jersey-container-servlet/4.0.2": {
+   "pom": "sha256-6tycCeiC34zEmS8owR+/WEIxwRIgUGLHGdOCeLtxKt4="
   },
-  "org/glassfish/jersey/containers#project/4.0.0": {
-   "pom": "sha256-P0Q/lOWOho6LjY/aaLcLiSTgSXEao9PMM12z2Q4MwsE="
+  "org/glassfish/jersey/containers#project/4.0.2": {
+   "pom": "sha256-pnhynmlvK8EF9ZSaurx/OMOWV5CqdTMtvMoz+a1qRak="
   },
-  "org/glassfish/jersey/core#jersey-client/4.0.0": {
-   "jar": "sha256-ng3FA4bcY/jqaNkW3OVeogSmSAl4W/k1dp38Ew9maaM=",
-   "pom": "sha256-Em+B58WqDE5cQyjIBW2aTIiYzaLG1c/7yYDj6B3OUPE="
+  "org/glassfish/jersey/core#jersey-client/4.0.2": {
+   "jar": "sha256-kf2YbufH+kaLL2Adeizfm/rWzk+g+/XU9+bQwHwSoCM=",
+   "pom": "sha256-1C4C60t/kOfB1Qb/4jn3M1mLOc8xIS/wYk3Onbjtb6M="
   },
-  "org/glassfish/jersey/core#jersey-common/4.0.0": {
-   "jar": "sha256-H5/ES2basv+CkfTHCSqn4LObs+/hu/UM5poy+gl5ZhY=",
-   "pom": "sha256-LmkrASQngfxhm6CxdtWE2VAw267AfEDG1//FVb6xr5U="
+  "org/glassfish/jersey/core#jersey-common/4.0.2": {
+   "jar": "sha256-g0ZoFcRtj4E1CUEZhqItHToqvlcrFbAwePmLwCAVRTg=",
+   "pom": "sha256-w17tpd9dtVkzIjOCNwlS06QcdGHLpAWBOC5o29YNojI="
   },
-  "org/glassfish/jersey/core#jersey-server/4.0.0": {
-   "jar": "sha256-ZPQgKGYxe+xYDCtl5C5/I3HBC/cIWvYTwwyLQQI0Abg=",
-   "pom": "sha256-HwcEUUOi9xKWboWKwuU6T7lTeqWOZAy7a+A3ONP228M="
+  "org/glassfish/jersey/core#jersey-server/4.0.2": {
+   "jar": "sha256-ySAww21rcs6lNGT5VOIyYO0a01Wcu2UyZEl9g4gqmro=",
+   "pom": "sha256-9D599HF68zkv1jBRCrhfJAZAHjh6yItydQtfcsLO7T4="
   },
-  "org/glassfish/jersey/inject#jersey-hk2/4.0.0": {
-   "jar": "sha256-cZdRkWdrvjicm6EUrhlGyXFBmMrJnL3vVq2+s9Yip0E=",
-   "pom": "sha256-4DauIN1e9qyVr3h1K9jXVNqIwcKlbQwHrC7k+bha3nc="
+  "org/glassfish/jersey/inject#jersey-hk2/4.0.2": {
+   "jar": "sha256-XfdY/FXQ1820MbTJq1D79hOWXOCniY0akj2VfjqT3yw=",
+   "pom": "sha256-WV8RMvMjuGDVjMPXpZ4SfWylhBFmIpenKXLKwyb0CN0="
   },
-  "org/glassfish/jersey/inject#project/4.0.0": {
-   "pom": "sha256-KxCS7+A0OpDAuAeAUVD8HabmyIfNmw0gUqs+vZhJYeE="
+  "org/glassfish/jersey/inject#project/4.0.2": {
+   "pom": "sha256-MGREt4Srk+g+PzflejKAeGEPKY1k6QSLCyKeknnZ4zo="
   },
-  "org/glassfish/jersey/media#jersey-media-jaxb/4.0.0": {
-   "jar": "sha256-tM615k4UTN85DX6GxzmtHtwKoy8fSLDIXvgw/Kz7SwY=",
-   "pom": "sha256-R5qbwqpPN0qjDDZaQSAwli7cQQYq+1WqaHu+TwtR0Vk="
+  "org/glassfish/jersey/media#jersey-media-jaxb/4.0.2": {
+   "pom": "sha256-ZQvW1S4CMQEBlRvTVmDGa01g1AtfOnY7u+645H05Xg8="
   },
-  "org/glassfish/jersey/media#project/4.0.0": {
-   "pom": "sha256-e4ZcegGG5BiqMEipkySzRMxhM+WptxAnGOLvSFIHrX4="
+  "org/glassfish/jersey/media#project/4.0.2": {
+   "pom": "sha256-GHqOg3tV41BQZUIh56kT1Zy99gUPssg7tTLvbREmNO8="
   },
-  "org/glassfish/jersey/test-framework#jersey-test-framework-core/4.0.0": {
-   "jar": "sha256-nAniDTwafpg/QeHneWfVVrmtDzwE5NYiHcqTIhflK2M=",
-   "pom": "sha256-HOYqBvbWnmF1v0EFGTdiZBO2knwmrCryp6qD52NZQfo="
+  "org/glassfish/jersey/test-framework#jersey-test-framework-core/4.0.2": {
+   "pom": "sha256-LSDvBQ1rL3eJ4ANr+ed4MmIVqo1jwCtv7OCNmIuof40="
   },
-  "org/glassfish/jersey/test-framework#project/4.0.0": {
-   "pom": "sha256-qljN8WaFhfXzlBBNCRdBvOODFsS3Smt5IZZ9o8bMP2U="
+  "org/glassfish/jersey/test-framework#project/4.0.2": {
+   "pom": "sha256-axaHdyq0+c+PdbkeQS71vFUy8uT62SL3jWX1wF45hsg="
   },
-  "org/glassfish/jersey/test-framework/providers#jersey-test-framework-provider-grizzly2/4.0.0": {
-   "jar": "sha256-Zlu20Jxi44hLwWmVqkfVVqXPt/4pKzXip/nFqp8VTdU=",
-   "pom": "sha256-nqTMjn8SCGQ/qHPYpBk/tB6I7qlpVZSpHw0fkSE/iLY="
+  "org/glassfish/jersey/test-framework/providers#jersey-test-framework-provider-grizzly2/4.0.2": {
+   "pom": "sha256-zm9ZNExGzOsTBWwakwQrPECutoZqUxChqgqPZmrEqH4="
   },
-  "org/glassfish/jersey/test-framework/providers#project/4.0.0": {
-   "pom": "sha256-BPXWhR3CI7huGPYMpHp/Kd++wr2UJqsDMdqSmLBxsxw="
+  "org/glassfish/jersey/test-framework/providers#project/4.0.2": {
+   "pom": "sha256-s+JgCq19rj2LLaog8YeWo+K+3RSGIHtLwfKFz3JJZO8="
   },
   "org/hamcrest#hamcrest-core/1.3": {
    "pom": "sha256-/eOGp5BRc6GxA95quCBydYS1DQ4yKC4nl3h8IKZP+pM="
@@ -2420,14 +2312,9 @@
    "pom": "sha256-bVNflO+2Y722gsnyelAzU5RogAlkK6epZ3UEvBvkEps="
   },
   "org/hamcrest#hamcrest/3.0": {
-   "jar": "sha256-XWa2pKaAdVy27XyxBPp4Ne9kRmdYb/Bzet65d8Oezbw=",
    "module": "sha256-mhBVNzjTWME+a69Zeb8sGlSQ7uScLcas8xcPzKCSDd4=",
    "pom": "sha256-SgSmgTO/MkYfR7ilPI7p30zi9JoNrZeUvOhxe+5brDE="
   },
-  "org/hibernate/validator#hibernate-validator/9.1.0.Final": {
-   "jar": "sha256-Teogx4DRLorW4f59aVRgr3T4Zo3561iRCZGRkZRBIYg=",
-   "pom": "sha256-1XS291wE5USxv3YAcMLvuDnfufY0SNN19Z/dB+QM4JQ="
-  },
   "org/jabref#afterburner.fx/2.0.0": {
    "jar": "sha256-PhxWSKv8xpaYIdi3BnPwxMV5qp8IBP/9/gwn1UTZDIM=",
    "module": "sha256-j0p3hue1SGir/mBWqjTFp/vJ7uk9vWg8B07GwyBIjm0=",
@@ -2438,6 +2325,11 @@
    "module": "sha256-KloBvXyA4NEvJC2FEh2EC18xRhQt4arScWyrGOLXQC0=",
    "pom": "sha256-Qftey0hZ/X0Q2iAZ3MlNV8w0pzWVvmnG4A/s3zhaU0g="
   },
+  "org/jabref#mslinks/1.2": {
+   "jar": "sha256-LYpqo7jObxPPSQo4Imhl1hvdaKdZY0O3LGFbVwBWfMs=",
+   "module": "sha256-r4ydHsrdneE5Swe0hRwHDv7uoHkZOd4Oeort7Mc/Bbo=",
+   "pom": "sha256-gtrcyonlD3wd6/IU1I+xNn2KtF/FKlZA9B1PT3MaPKk="
+  },
   "org/javassist#javassist/3.30.2-GA": {
    "jar": "sha256-66NykJlLXkho86+Y/xE/YkSmsJk4XZrUaIEwfTywGq8=",
    "pom": "sha256-QieFHLcOQ/c6zti//mkt465EEsSmLc3/BV5RPuPYAaM="
@@ -2446,42 +2338,15 @@
    "jar": "sha256-sOqDZn2darH89q2EieF6pRsA18CGRUrsNQFuL7Ucm7U=",
    "pom": "sha256-ZMsdu8KSZgmcYTnVsq8NXKfUxgVV/gABoBePhGjfnCo="
   },
-  "org/jboss#jboss-parent/42": {
-   "pom": "sha256-5BJ27+NQkFTLpBl7PWNgxR3Ve8ZA3eSM832vqkWgnDs="
-  },
-  "org/jboss/logging#jboss-logging/3.6.1.Final": {
-   "jar": "sha256-XgiksJLchbM38JEKdAVx2HIM+lZfq9iAqMr5SmV8pBY=",
-   "pom": "sha256-J82Iq45ZRrinqpJkTrNzLjW+KBQ5qwevcfiYRT7nVA0="
-  },
-  "org/jboss/logging#logging-parent/1.0.3.Final": {
-   "pom": "sha256-mXLIlHSc2jVXZiF9Q97XAJse6ybgMBwwkUotslPdaFs="
-  },
-  "org/jetbrains#annotations/26.0.2-1": {
-   "jar": "sha256-IDe+N4mA07qTM+l5VfOyzeOSqhJNBMpzzi7uZlcZkpc=",
-   "module": "sha256-n+hq62S4YyPo5XlQOxGgOKFAaUwTtoBDQ/ik3Jo6RrE=",
-   "pom": "sha256-mn4e3huQFzBSwebtck+w8OvMiP9oLQI/DJs0PhN3p/8="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.2.21": {
-   "jar": "sha256-t4WSLxHm2Rpt0ddcsK7xzje4P43g46ITkTnfuCO7iiw=",
-   "pom": "sha256-I3xPNRZpV77Mwm7J8WxNjdTJtSNZ98cdAdznfYqwdmI="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.2.21": {
-   "jar": "sha256-xiJ1xQ7lkcovgse6QmlreRYAwlhE9H6EvZRgMCoNUjg=",
-   "pom": "sha256-RN6GQYDP52PPB8EmjPJ5uYqVVaQjuyyBHe3bVawsyFk="
+  "org/jetbrains#annotations/26.1.0": {
+   "jar": "sha256-68euwlLtDH0tBMA51/AOafe4ax9JPHQdZ7PvMbmGsFQ=",
+   "module": "sha256-W07rjbph51OBYVPgxz9WKyDgF+OTk5UtTeTdMbdyYLs=",
+   "pom": "sha256-+NxQzzqsS87HQKkJVfKADkElHpxANjC3W3UtO271vuI="
   },
   "org/jetbrains/kotlin#kotlin-stdlib/2.1.21": {
    "module": "sha256-DTc1BD1ot6WvtE0n3mX4Cp0rIIRicJwu27SP1bOVrYo=",
    "pom": "sha256-xVJAhso+SaZ5ht+P3M1mA3uvXzxaNYt2+d1gm+57tjg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.2.0": {
-   "module": "sha256-pbmP3NnbAX1ULhlyJdzuGNZYpW3h2yzEHhMZbWsXaaQ=",
-   "pom": "sha256-jDyCEAfBNBFVhzm589U4LrgVUds4lc/7iVYeVsD03BY="
-  },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.2.20": {
-   "jar": "sha256-iDbM/9NYX63amQEkSyDUKQHS881YEFjYQ04v+rzzo+c=",
-   "module": "sha256-yRj1IU0CGnLjdn8nVul9EDpSbgTxQj2jZj79+1hH25U=",
-   "pom": "sha256-SosIbmQxvPYjY39Ssv8ZLhrbkTg4dC5cDupwqN7kKcQ="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.2.21": {
    "jar": "sha256-ZVij0jPaVqIJNLMhWfnbX4btWBbvCY94osIj3Gq7ed0=",
    "module": "sha256-v7xlfd06jjfkyK1BeWjV6wsLFxyfzkj5YsKtMu5DTCE=",
@@ -2491,9 +2356,9 @@
    "jar": "sha256-ow2WcZCZ603oewgVL5etsLo8/vmX2tys6LLk3NwZf4Q=",
    "pom": "sha256-/mCqsovG1YbUq0u/zSPc9KFXa/gzK2lEwhxaehS8x4M="
   },
-  "org/jsoup#jsoup/1.21.2": {
-   "jar": "sha256-8FSW4lVzR1nw1LVjLaeyT4ExMUfHjGnpCtBF0JYZE0Q=",
-   "pom": "sha256-S74tJSipD5l8QK7ztitRn9NzxWBXtU/7CGzCvvAe9EY="
+  "org/jsoup#jsoup/1.22.2": {
+   "jar": "sha256-WWeFmW08bfFvVEwjLRCpodiHg7KkdAz1JRy2FvK+cE0=",
+   "pom": "sha256-VPq5kKDvVilwiMJSIT+oM5T6/O+lFgWQRMCeOo4F5VI="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
@@ -2508,14 +2373,6 @@
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
    "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
   },
-  "org/junit#junit-bom/5.10.5": {
-   "module": "sha256-hXsWv6Q5P1aoQJN8Z01TbeTiPFxjRpYgp3m1BcCowak=",
-   "pom": "sha256-g+QFzK2rN7rfIrfdZ6LS90vPLmgB+1W7LV1+eUI3Lho="
-  },
-  "org/junit#junit-bom/5.11.0": {
-   "module": "sha256-9+2+Z/IgQnCMQQq8VHQI5cR29An1ViNqEXkiEnSi7S0=",
-   "pom": "sha256-5nRZ1IgkJKxjdPQNscj0ouiJRrNAugcsgL6TKivkZE0="
-  },
   "org/junit#junit-bom/5.11.0-M2": {
    "module": "sha256-hkd6vPSQ1soFmqmXPLEI0ipQb0nRpVabsyzGy/Q8LM4=",
    "pom": "sha256-Sj/8Sk7c/sLLXWGZInBqlAcWF5hXGTn4VN/ac+ThfMg="
@@ -2524,83 +2381,70 @@
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
   },
-  "org/junit#junit-bom/5.12.2": {
-   "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
-   "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
-  },
   "org/junit#junit-bom/5.13.1": {
    "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
    "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
   },
-  "org/junit#junit-bom/5.13.2": {
-   "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
-   "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
+  "org/junit#junit-bom/5.13.3": {
+   "module": "sha256-XchNdO+YHQI8Y56wy8Sx+e+JEDQofOGxAe/7vA8VNLQ=",
+   "pom": "sha256-47k+m7iHGWnPEcDo/xD1B4QdsYhcoQV44pCEb2YP1o4="
   },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
   },
-  "org/junit#junit-bom/5.14.0": {
-   "module": "sha256-etPdstdOanfWWuiaykXUaMl7+ZFba8UvRJ1nXk5vmzU=",
-   "pom": "sha256-9apHs2ZIPo0fm+8Q5noMZvZq/A8zHJ+WaxMQutYND28="
+  "org/junit#junit-bom/5.14.1": {
+   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
+   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
+  },
+  "org/junit#junit-bom/5.14.2": {
+   "module": "sha256-XSb0RAOSMm3SSDz0kBQ+6hSV1QlUWaC5ZRp7GzjiTr8=",
+   "pom": "sha256-7S3MeFW9RgvMyTob8Mli5jtWb/fY8d7Q8fJZO6gYOq8="
+  },
+  "org/junit#junit-bom/5.14.4": {
+   "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
+   "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
   },
   "org/junit#junit-bom/5.5.1": {
    "pom": "sha256-eHThBkE5sx4sWkZrPcEClwk2IWK98B8PSqq3OKuTLTM="
   },
-  "org/junit#junit-bom/6.0.1": {
-   "module": "sha256-xI2Y9e3P2cVeefrLugEB98G6CIY0ib6EqRYrmaGG0cI=",
-   "pom": "sha256-4xXFzLsIchbc4ErnDDK/F2K+KguKQ++B47p4MXpM1cg="
-  },
-  "org/junit/jupiter#junit-jupiter-api/5.12.2": {
-   "module": "sha256-VFfyRO3hjRFzbwfrnF8wklrrCW5Cw1m2oEqaDgOyKes=",
-   "pom": "sha256-VmKCFmSJvUCxLDUHuZXkj44CXgmgXn0W3SuY3GQs994="
-  },
-  "org/junit/jupiter#junit-jupiter-api/6.0.1": {
-   "jar": "sha256-o8qMflZ0Ngk+SmcD1dSqwC2+o2EG6jL9E2e1beINTgI=",
-   "module": "sha256-zK14mBan6wSIQ0ad+9pkHonhhJ5juCSS8kvGCzBQu5s=",
-   "pom": "sha256-NjNXApnLjlv8KBYedmHSEfODqx4QndQNBWbGr6FDlxo="
-  },
-  "org/junit/jupiter#junit-jupiter-engine/5.12.2": {
-   "module": "sha256-0W0wjmqiWjCz75JNnf5PiJqb/ybqvXLvMO6oH864SBU=",
-   "pom": "sha256-PHGRdFCb6dsfqBesY7eLIfH2fQaL5HHaPQR4G9RAKqM="
-  },
-  "org/junit/jupiter#junit-jupiter-engine/6.0.1": {
-   "jar": "sha256-dHalb0qqtX/C9FmEfNa/txKzvQSprAuJ7ZVz963CxVA=",
-   "module": "sha256-DNBLxyt1p94NOMErkbE3PcQ3OgP+Iv/3oV6MvRyfXfk=",
-   "pom": "sha256-w0n6QNgPtJ/b+0TyYlR2zSa4vpWQQP+or4in/bHiSPY="
-  },
-  "org/junit/jupiter#junit-jupiter-params/5.12.2": {
-   "module": "sha256-x3KP8z0SJgBzLq09DW+K3XRd4+lEFRmHE5WuiZymFHQ=",
-   "pom": "sha256-pcfvF8refV90q2IHK7xrxxy9AWgGJGvOQl/LvBEISTw="
-  },
-  "org/junit/jupiter#junit-jupiter-params/6.0.1": {
-   "jar": "sha256-lWbiSbTUx9U6bIkI9XeIXOLUxjE8kWvfv3/7xSa4o28=",
-   "module": "sha256-p9p+0ICwGl76I7bWB/qxxmMhEYc0EXoaVkde/DU7HMA=",
-   "pom": "sha256-sfUTKYkKt1oPR+kBQNZOJf6z57dM5KEHRZg9YViQbnM="
-  },
-  "org/junit/jupiter#junit-jupiter/5.12.2": {
-   "module": "sha256-ioIpqKD4Se/BzD/9XPlN4W6sgAYcX5M5eoXAk8nX6nA=",
-   "pom": "sha256-ka2OSkvzBCMslByQFKyRNnvroTHx21jVv+SZx5DUbxc="
-  },
-  "org/junit/jupiter#junit-jupiter/6.0.1": {
-   "jar": "sha256-vXrygd/vjcwdCKUDzpMEWXtl4YUKDbgsmattjLEDGxQ=",
-   "module": "sha256-iuvBy0oYWd7uRjDJq3S2/KKMAdpl0h6Z7XgEp7ibGMo=",
-   "pom": "sha256-VICrz2YRG4YweP/+OFMKTcrtJoK9gCtO2VBdrzVleTM="
-  },
-  "org/junit/platform#junit-platform-commons/6.0.1": {
-   "jar": "sha256-+IU/RcEPOA3bFXz0KrupsHNHTwXMQDNbWFBV+FU43K0=",
-   "module": "sha256-mS8uNl3Y24i+YC+eXFwI+B/USwxbj6HPFzTzb8fh8f0=",
-   "pom": "sha256-E6l3Y7CJ0P0kyrrGE/d5pyEmm+5VHz5cHbr+mhzQ6tI="
-  },
-  "org/junit/platform#junit-platform-engine/6.0.1": {
-   "jar": "sha256-9JV3Bzp64YTHGNm0OuDY7cuKv8Wsc4c17jM51GUukr8=",
-   "module": "sha256-2aXeq5puUhW79Aw5/+2pCwZXdPjNAY5Xuyod7OI0VKQ=",
-   "pom": "sha256-oiRe8nBlLAfVls5x2NZw0KipklHNzvRU85ZRmaycTpo="
-  },
-  "org/junit/platform#junit-platform-launcher/6.0.1": {
-   "jar": "sha256-7nWN2wb6sf0aiQwLrkqs+NwATE82fhONv/yxE80J66w=",
-   "module": "sha256-QGPjXSBE9xraiSUfrtFB8KWvnOwm1uO3znI889Vz29c=",
-   "pom": "sha256-TNsMG5Lxon57UucN6Buik1shlBgC2MqoiOnZ4V+s/ho="
+  "org/junit#junit-bom/6.0.3": {
+   "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
+   "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
+  },
+  "org/junit/jupiter#junit-jupiter-api/6.0.3": {
+   "jar": "sha256-1lXX5vDHrgfxCi87uq67bTDpsmIEoGitnps5UKooeSw=",
+   "module": "sha256-6k1/evmsFrsuF34miQeJb6PG+a5QcmBNRoLXrv/inKg=",
+   "pom": "sha256-dmyA+zGOFgDr9smpId6AGIexVIqigtataRiLdgjVbUc="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/6.0.3": {
+   "module": "sha256-03TlhvHApdyh+00ZNJ4KgEqRc7lh+EHijPxYgeLmUV0=",
+   "pom": "sha256-uvvAmTJsGIPw7hywVtMbQiLiYWX5+aqbiW89P3ijFTg="
+  },
+  "org/junit/jupiter#junit-jupiter-params/6.0.3": {
+   "module": "sha256-1LBksP8UD1Vd0GdEscxr//wQ9SSbLdWqRprl9NTv7Cg=",
+   "pom": "sha256-mVtk7KoiJ8S1Xz6453c19URDSi7Cz+7QYF6LrxCCY94="
+  },
+  "org/junit/jupiter#junit-jupiter/5.13.4": {
+   "module": "sha256-RpRiJ8KWfRZZ6VX1PTTshzGBHUr0AcKsfWRveTx44fk=",
+   "pom": "sha256-q3sscJnzXPorMVmhpaQLlO414hKyWo172XwSJ7+u5Y4="
+  },
+  "org/junit/jupiter#junit-jupiter/6.0.3": {
+   "module": "sha256-gaZM8ir7jnaHVSE+nIDr06sDMc5ACm/WOeQ6VJWtj+A=",
+   "pom": "sha256-vO0g6RqqVnfxupb6b3GBAKuD6JSlLplhtgBMBWoYRew="
+  },
+  "org/junit/platform#junit-platform-commons/6.0.3": {
+   "jar": "sha256-OfJi0Jw9UnGf4Ld/CA6Qo2leKF13mkGyMuF5Y65dogA=",
+   "module": "sha256-nfLma22VBAClGKmt00M9CjBxzhwzpvgPnPIlYtUpRbc=",
+   "pom": "sha256-vbjiS+l+Dll2nyFktTYfVSJ5WN9BA9aGgvh3mtLKjX0="
+  },
+  "org/junit/platform#junit-platform-engine/6.0.3": {
+   "module": "sha256-U1qGeP2rxB2/DEHMW3Vh7xINdWUMPcOTAqfWCTdmE5M=",
+   "pom": "sha256-eofYxqCn2wJgsAzjAxgPb0HQQFYoldaARhnV227iMr4="
+  },
+  "org/junit/platform#junit-platform-launcher/6.0.3": {
+   "module": "sha256-glZnrWqEsMW6dTdSvpqZ4wFL/lKRQ7xmtGdNkbA/pbg=",
+   "pom": "sha256-TTngPyCTd29BkwccjN8ZgTa5YWbHtDteN+fWFWudmO0="
   },
   "org/kordamp/ikonli#ikonli-bootstrapicons-pack/12.4.0": {
    "jar": "sha256-RbwgHLWfhluydZcOCI394XH01pxIwRYZS68xmSbFWAw=",
@@ -2626,20 +2470,20 @@
    "jar": "sha256-62QoCLPGRodtESG9AEgwTzYVm3YlgwAQe2ULHO5pRX0=",
    "pom": "sha256-8SiqJwck3zDjZe+8sxa32bIojXZYjNEulGNwHpZRu0c="
   },
-  "org/libreoffice#libreoffice/24.8.4": {
-   "jar": "sha256-jiqSQmqhOetkaiqwOiNi7PW5m5uMdUoWikIgWv1VnoI=",
-   "pom": "sha256-KMOEt2vEhb2G5BPJNbBTQ7SPE6qbb8xDGaRZ6umjYFo="
+  "org/libreoffice#libreoffice/26.2.2": {
+   "jar": "sha256-N7lPlEyzX9vbWG0I32VBm0LxvSNj4UOVjbrmPKFcI7M=",
+   "pom": "sha256-8F8k0aYjkpJze9f5XDk8tDcjvXi9AP57JhqTurVOIxU="
   },
-  "org/libreoffice#unoloader/24.8.4": {
-   "jar": "sha256-xVl8en2QDatq4lB9CFjrwd/xdkeRbUkcxyJtWSWoPus=",
-   "pom": "sha256-X4Ar00cXHmESHB/t3XjBsZBTwUQPRLRU+l126IZNmrM="
+  "org/libreoffice#unoloader/26.2.2": {
+   "jar": "sha256-FiCBSUYjmpnLy3KDhbVIh+DMJptpdYx1Gguv5aVa5OM=",
+   "pom": "sha256-MX+ce9/u472/VCNgh7EEH/Qb6kt7cINxReSh8n2UOR8="
   },
   "org/mockito#mockito-bom/4.11.0": {
    "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
   },
-  "org/mockito#mockito-core/5.21.0": {
-   "jar": "sha256-A9sj3nQsvKQqo9YSf9rOVg+sN7A22TGHCAH4TCiL0oY=",
-   "pom": "sha256-AiGzH5bfAaFYxkU3Gq2BstP1vuD1icoNDC6qbo2gkvM="
+  "org/mockito#mockito-core/5.23.0": {
+   "jar": "sha256-rilb69XRH6uXqyl4Fdx2FxiLhgA8vOPf1cDVw6bMSgw=",
+   "pom": "sha256-wC4pALknetv+EnVtfQuUcua55Zcq4fKNGaQaplE3d+M="
   },
   "org/objenesis#objenesis-parent/3.3": {
    "pom": "sha256-MFw4SqLx4cf+U6ltpBw+w1JDuX1CjSSo93mBjMEL5P8="
@@ -2707,6 +2551,12 @@
   "org/openjfx#javafx-media/25/linux-aarch64": {
    "jar": "sha256-MUmR9itpXVGUFP0p8VDInOfnmKRXFmv6d2NQ4eYmT1k="
   },
+  "org/openjfx#javafx-swing/20": {
+   "pom": "sha256-I3nYdakLkdhOfKHi6TXWWZ5jH6Ty93ez4mnFRYbD+Vw="
+  },
+  "org/openjfx#javafx-swing/23.0.2": {
+   "pom": "sha256-5u8+4VDx2PoxTq2NmeLATdnBhiOmrQYpRtJHg/Rd3XE="
+  },
   "org/openjfx#javafx-swing/25": {
    "pom": "sha256-HQneZI8OUtH6XxfTLyUsyq5flQ4ZvKyFM2cuZu0doFs="
   },
@@ -2725,11 +2575,16 @@
   "org/openjfx#javafx-web/25/linux-aarch64": {
    "jar": "sha256-tyB8COf8qwV6uys4fnq8k+UUd5Xg+YO3zeWps6FQy/w="
   },
+  "org/openjfx#javafx/20": {
+   "pom": "sha256-T8Ae3tKO1KFC6ThcklwiVH0jKVtuBirp+P9ABpABY2Q="
+  },
+  "org/openjfx#javafx/23.0.2": {
+   "pom": "sha256-SSrWop57j1acUMHxPbILPaoSFke/SLDvFxOAdMGFG+E="
+  },
   "org/openjfx#javafx/25": {
    "pom": "sha256-55IzCPyt1/LGiwcgQfR9jnNVIj2EZVnutceA3EuivxM="
   },
   "org/openjfx#jdk-jsobject/25": {
-   "jar": "sha256-Kd+35zjcXhVXyRCf7S1Pptt9iakBzmWyjlmKg5CX+/o=",
    "pom": "sha256-WlYGqMqOhFdn+FbszOdE2XPL5oc6pqOxAenrZXbtQt8="
   },
   "org/opentest4j#opentest4j/1.3.0": {
@@ -2740,20 +2595,20 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm-bom/9.9": {
-   "pom": "sha256-D6JzNvp7YpI8qb3GlSbr5xKjv7H37ov3bEoLP4XxnWI="
+  "org/ow2/asm#asm-bom/9.9.1": {
+   "pom": "sha256-6XiDGaZk6tWHmD4Lwx7j2oY3Ohn0LcIhDtqMmbTUcAE="
   },
-  "org/ow2/asm#asm/9.9": {
-   "pom": "sha256-z4Ye8edF1XFUr3muFN80DtU0Hl3NAVfO/NLrfxqgXFc="
+  "org/ow2/asm#asm/9.9.1": {
+   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
   },
   "org/pcollections#pcollections/4.0.1": {
    "jar": "sha256-H4J2bXwyIZMIVAM76/9Qc+pGtD8nMmB0u+FdFIwYv7M=",
    "module": "sha256-nr2nwMnbETTTQd/3yK0LxZUyhvvwuZiuyil6HuboCfA=",
    "pom": "sha256-+j8pi1AlO5bpz7BvARw7zHj9m0DY3NJZCbygRUlzjHE="
   },
-  "org/postgresql#postgresql/42.7.7": {
-   "jar": "sha256-FXlj1grmbWB+CUZujAzfgIfpyyDQFZiZ/8qWvKJShGA=",
-   "pom": "sha256-qCA7TCFN12Zi0VIdwZaeUYszcJ8IL9nNgTjP9MNpQMw="
+  "org/postgresql#postgresql/42.7.11": {
+   "jar": "sha256-GYGzHTmTxYcCeDwc3fEKNOSMH0E9cP8ctt7woUNIRkc=",
+   "pom": "sha256-RDynyNg1qdOWYwhwZmhFpwx6io1Or1xS4hB2/KjYNZ4="
   },
   "org/reactfx#reactfx/2.0-M5": {
    "jar": "sha256-ux/CCc2cBXsXpIAz03lPk3unpWazwIstuIh3cnaf3Wc=",
@@ -2763,23 +2618,23 @@
    "jar": "sha256-oIgrglFBkMK6x9GkWYcqdfAF/A8+iLK8A5A2cUbjXbc=",
    "pom": "sha256-SucLPLDCFdaa6sKMkhLmgR+euXiVZ4I0BgiTNCCIDVI="
   },
-  "org/slf4j#jul-to-slf4j/2.0.17": {
-   "jar": "sha256-p6/NI7nP0UdeVclPlDuAjFkiA15+LCpcZaSHpBBrxTg=",
-   "pom": "sha256-OMMwoKtfCT5WK1L7Ya7GMK4cH5FAbjz1R3UEXlzPbAM="
+  "org/slf4j#jul-to-slf4j/2.0.18": {
+   "jar": "sha256-y7fRqqqehx6xoGWUq9kRv5cCcVKXbt8e3DFb51I5IE4=",
+   "pom": "sha256-6ujg/72LMfqPimENYtOHtOEClbp00OFNZkBFYLdNgpU="
   },
-  "org/slf4j#slf4j-api/2.0.17": {
-   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
-   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
+  "org/slf4j#slf4j-api/2.0.18": {
+   "jar": "sha256-RFCP0VdlAGiMeQsZCs3Rb+xPjHmj4LkAr9cFA88FX1U=",
+   "pom": "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s="
   },
-  "org/slf4j#slf4j-bom/2.0.17": {
-   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
+  "org/slf4j#slf4j-bom/2.0.18": {
+   "pom": "sha256-khmqtgFXUSbE5m4TMesrDGwXozCsTVoH480R1YCgwS0="
   },
-  "org/slf4j#slf4j-parent/2.0.17": {
-   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
+  "org/slf4j#slf4j-parent/2.0.18": {
+   "pom": "sha256-CziWvtrSye2Wl+3L6h2gxUzSOKcjWDqBNYqDv7eC6fo="
   },
-  "org/snakeyaml#snakeyaml-engine/2.10": {
-   "jar": "sha256-yZ2f1mx8JR2IGpzZUIm3yARMKaGwKYPXA2mBvUNU7Dc=",
-   "pom": "sha256-VhQsopiYjPZNplrivcGYNJIdc411qyN2Go+sS19YMUk="
+  "org/snakeyaml#snakeyaml-engine/3.0.1": {
+   "jar": "sha256-C2OMiAYRIhXgLljpXL2emmnUvVQJkfR1U9BTkZmUzJQ=",
+   "pom": "sha256-A1Wc/HGvjvSvgzhdJdk78438ekMWm4Pe/HCs394Uttk="
   },
   "org/sonatype/oss#oss-parent/5": {
    "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
@@ -2812,22 +2667,22 @@
    "jar": "sha256-N+Uy9wagG7dqmEVMzXHR/6LoPyvv4cMJ5cZ+PEdL7bo=",
    "pom": "sha256-mfmyIjpFEnD+OiS3DkfSXS46HWyYW0AxzReI/l1jt8Q="
   },
-  "org/tukaani#xz/1.10": {
-   "jar": "sha256-lcY8GlWyLdZFOJCkGcwaZA95C799iugtseMK7++wiIg=",
-   "pom": "sha256-72CLg8O7bI4+azvqo4hCuhWWO0ZJXkr5GwdGyLdQ87k="
+  "org/tukaani#xz/1.11": {
+   "jar": "sha256-CkB39q6uKGVTKlZIB6+NMMJqzG9jt5KNk716sfIZBEk=",
+   "pom": "sha256-e9L+LxRchHmCR1erdhMMCBWntVhQcU7wwos5vV1pLKQ="
   },
-  "org/xmlunit#xmlunit-core/2.10.4": {
-   "pom": "sha256-QMVRcQPPFS8IejttyqpTDs5h8D1/KUSR/4gtk2utBl8="
+  "org/xmlunit#xmlunit-core/2.11.0": {
+   "pom": "sha256-trpHPI+OmLrucZY5SexHU49pb90gYonkli9etOz+dkA="
   },
-  "org/xmlunit#xmlunit-matchers/2.10.4": {
-   "pom": "sha256-JH4kA3uLcvdMy7TUXzVPlJ1VUQTeyL7U6K/dVleCvww="
+  "org/xmlunit#xmlunit-matchers/2.11.0": {
+   "pom": "sha256-lziHEjgvvSaSKFEyscnzOg3qjGuOdUG98gVYMAdQR4w="
   },
-  "org/xmlunit#xmlunit-parent/2.10.4": {
-   "pom": "sha256-g9gzkrJTxbwHpRKgjYt5RiPn1MW7u6DE25H0zjeAkeI="
+  "org/xmlunit#xmlunit-parent/2.11.0": {
+   "pom": "sha256-Lv+zPkG1sImb9LfIiJriCBD4DIrr7hhEk1dYhCUnpMI="
   },
-  "org/yaml#snakeyaml/2.5": {
-   "jar": "sha256-5mgqzxrOd1CO8TZJy/T40J0s9UV722HSX/tqwCM9eN0=",
-   "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
+  "org/yaml#snakeyaml/2.6": {
+   "jar": "sha256-yPepjnOUrdoC9jFySXEOTRtMeiWqjH6s4MLupS64v4U=",
+   "pom": "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ="
   },
   "pt/davidafsilva/apple#jkeychain/1.1.0": {
    "jar": "sha256-DBAKBPcAbxpuRxOFMF2IORIFaO29gPV7eHtxq415sXM=",
@@ -2851,29 +2706,29 @@
   "tech/uom/lib#uom-lib/2.2": {
    "pom": "sha256-EUCfWa/BJ74iyO5VCUNHZPSB5mX3FMBz5HGciB0oM8k="
   },
-  "tools/jackson#jackson-base/3.0.2": {
-   "pom": "sha256-bNfjpxD7/9oYOZzlZe//tviCVICZC7Yxj4Ps8Z28k7I="
+  "tools/jackson#jackson-base/3.1.3": {
+   "pom": "sha256-M4J2vKjCLBfdyIhDyV1YQnTHvFIR0m1aLo0yzV+D+PI="
   },
-  "tools/jackson#jackson-bom/3.0.2": {
-   "pom": "sha256-j/nmDa1VX3MadR8hSPVo36hhFpZPnofSOOK6m1fI0fQ="
+  "tools/jackson#jackson-bom/3.1.3": {
+   "pom": "sha256-9aDcUnRCPNLH+McXoAG6ttstsNhAFT42JevJ3pWM804="
   },
-  "tools/jackson/core#jackson-core/3.0.2": {
-   "jar": "sha256-+nRRW6X8ASgs7Kt+WXD6EqD0/yO9bCBh6cd4MzjQtDY=",
-   "module": "sha256-ahqDE3aR5sMwIzIHsENnSsV+gohKRgT9erpnPsv4Dok=",
-   "pom": "sha256-M0PoYpgxJsUq1LGVhV/fKYlwcAFTRWHR5cH3DbrM5SM="
+  "tools/jackson/core#jackson-core/3.1.3": {
+   "jar": "sha256-6F3tJfddjavveqCfwVXvYW8Kl+lr72YV96eADCp2xu8=",
+   "module": "sha256-wLkCEBQsEYaXC2kYu5CaNYBgdj90eizpfp0q3hPYBnQ=",
+   "pom": "sha256-jHa/0hRqfSDDjZfj3DhlgR0aVeKY7AdXJEcWo0lBQls="
   },
-  "tools/jackson/core#jackson-databind/3.0.2": {
-   "jar": "sha256-9U9pv8eAOAo/TeQvssPoKyLI702EupGM/4HSLGqhBp8=",
-   "module": "sha256-r8lO4gcAP1TxfepZ1em1DdSPSGl6aDD2XWKtwfJ35Lw=",
-   "pom": "sha256-Mk6hllrSTyPQU/zkQJ0lBaxZckJGcp1QLpct6f0fxIw="
+  "tools/jackson/core#jackson-databind/3.1.3": {
+   "jar": "sha256-rt3yRi1Hg6Gxb2/x4kJYKnbt2czWm2tjhpBcZaTsYHc=",
+   "module": "sha256-gIsco9hZZK4LF2cd2oLRA4nisIw0VihOjQuew5+Sl3E=",
+   "pom": "sha256-lHy/Pv9RkmVG1EqgddXxtM8uL5o4UkqJLZWpJPU4W+8="
   },
-  "tools/jackson/dataformat#jackson-dataformat-yaml/3.0.2": {
-   "jar": "sha256-9Of2pLjGDePEiuIQe+eQo/1wUYg7P3tWfo2cAmG37sk=",
-   "module": "sha256-WhXr7vNPJ04OgA0ntENjjpEALsar8JhxUcjyxaLchBc=",
-   "pom": "sha256-WInJZdlIuikWXxpy2nGwVK3oL0RX3HREKwRvhcAUlTA="
+  "tools/jackson/dataformat#jackson-dataformat-yaml/3.1.3": {
+   "jar": "sha256-+Y508tcobsSy961dreOW1AYgQk/QOy8LoCxkDSm0K0g=",
+   "module": "sha256-V2NC19ROCBMOEuAl9mBPV+nddL24stZDWbIp8PKz8Iw=",
+   "pom": "sha256-l9NvzYtPUjrZRegWVHyFiyhHlIKQ1y/xrTVzzn9lHnc="
   },
-  "tools/jackson/dataformat#jackson-dataformats-text/3.0.2": {
-   "pom": "sha256-YV+jqbxqx0NoZZS1gJPmq8wW/zFypaxRErTrjzG6Too="
+  "tools/jackson/dataformat#jackson-dataformats-text/3.1.3": {
+   "pom": "sha256-kBypETfpB206gpLaKCaTJM+ficPMaLeb/IWRERb26mw="
   }
  }
 }
diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
index 05840caecba4..e057cfec615a 100644
--- a/pkgs/by-name/ja/jabref/package.nix
+++ b/pkgs/by-name/ja/jabref/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchurl,
   fetchFromGitHub,
   wrapGAppsHook3,
   makeDesktopItem,
@@ -49,22 +48,17 @@ let
     ];
   };
   gradle = gradle_9;
-  ltwaUrl = "https://www.issn.org/wp-content/uploads/2021/07/ltwa_20210702.csv";
-  ltwa = fetchurl {
-    url = ltwaUrl;
-    hash = "sha256-jnS8Y9x8eg2L3L3RPnS6INTs19mEtwzfNIjJUw6HtIY=";
-  };
   kotlinDslVersion = "6.7.3";
 in
 stdenv.mkDerivation rec {
-  version = "6.0-alpha.4";
+  version = "6.0-alpha.6";
   pname = "jabref";
 
   src = fetchFromGitHub {
     owner = "JabRef";
     repo = "jabref";
     tag = "v${version}";
-    hash = "sha256-ZhyWYZD8QT3dH6MwG2kMjTAjkxaVFIMR4C9aAvi3FJQ=";
+    hash = "sha256-FdRQBSLmSobukDcNJVJd75PawFQkCBLi6k27WD6uwPo=";
     fetchSubmodules = true;
   };
 
@@ -88,8 +82,8 @@ stdenv.mkDerivation rec {
   };
 
   postPatch = ''
-    sed -i -e '/vendor/d' -e '/JavaLanguageVersion/s/24/25/' build-logic/src/main/kotlin/org.jabref.gradle.feature.compile.gradle.kts
-    sed -i -e '/javafx-base/s/24.0.2/25/' build-support/src/main/java/*.java
+    sed -i -e '/vendor/d' build-logic/src/main/kotlin/org.jabref.gradle.feature.compile.gradle.kts
+    sed -i -e '/javafx-base/s/26.0.1/25/' build-support/src/main/java/*.java
     sed -i -e 's/javafx = .*/javafx = "25"/' versions/build.gradle.kts
 
     sed -i -e '1a //REPOS file://${mitmCache}/https/repo.maven.apache.org/maven2,file://${mitmCache}/https/plugins.gradle.org/m2' build-support/src/main/java/*.java
@@ -110,9 +104,6 @@ stdenv.mkDerivation rec {
 
     sed -i -e '/setOutputRedirector/d' src/main/java/org/jabref/logic/search/PostgreServer.java
 
-    substituteInPlace build.gradle.kts \
-      --replace-fail '${ltwaUrl}' 'file://${ltwa}'
-
     popd
   '';
 
@@ -159,18 +150,44 @@ stdenv.mkDerivation rec {
     # Resources in the jar can't be found, workaround copied from AUR
     cp -r */build/resources $out/share/java/jabref
 
-    for tarball in */build/distributions/*.tar; do
-      tar xf $tarball -C $out --strip-components=1
+    for tarball in */build/distributions/*shadow*.tar; do
+      tar xf $tarball --strip-components=1
     done
 
     # Replace .so files with the ones from nixpkgs
     cp ${openjfx}/modules_libs/javafx.graphics/*.so $out/lib
     # Temp fix: openjfx doesn't build with webkit
-    unzip $out/lib/javafx-web-*-*.jar libjfxwebkit.so -d $out/lib/
+    unzip lib/jabgui*.jar libjfxwebkit.so -d $out/lib/
+
+    for jar in lib/*.jar; do
+      zip -d $jar "*.so" "postgres-*.txz"
+    done
+    mv lib/*.jar $out/lib
+
+    mkdir -p $out/bin
+    for bin in jabgui jabkit jabsrv-cli jabls-cli; do
+      DEFAULT_JVM_OPTS=$(sed -n -E "s/^DEFAULT_JVM_OPTS='(.*)'$/\1/p" bin/$bin | sed -e 's/"//g')
+      CLASSPATH=$(sed -n -E 's/^CLASSPATH=(.*)$/\1/p' bin/$bin | sed -e "s|\$APP_HOME|$out|g")
+      MODULE=$(sed -n -E 's/\s*--module .*\/(.*) \\/\1/p' bin/$bin)
 
-    zip -d $out/lib/javafx-media-*-*.jar "*.so"
-    zip -d $out/lib/javafx-graphics-*-*.jar "*.so"
-    zip -d $out/lib/javafx-web-*-*.jar "*.so"
+      # put this in postFixup because some gappsWrapperArgs are generated in gappsWrapperArgsHook in preFixup
+      makeWrapper ${jre}/bin/java $out/bin/$bin \
+        "''${gappsWrapperArgs[@]}" \
+        --suffix PATH : ${
+          lib.makeBinPath [
+            xdg-utils
+            postgresql
+          ]
+        } \
+        --add-flags "$DEFAULT_JVM_OPTS \
+          -Djava.library.path=$out/lib/ \
+          -classpath $CLASSPATH \
+          $MODULE"
+    done
+
+    # lowercase alias (for convenience and required for browser extensions)
+    ln -sf $out/bin/jabgui $out/bin/jabref
+    ln -sf $out/bin/jabgui $out/bin/JabRef
 
     # Use postgresql from nixpkgs since the bundled binary doesn't work on NixOS
     ARCH1=${if stdenv.hostPlatform.isAarch64 then "arm64v8" else "amd64"}
@@ -189,37 +206,13 @@ stdenv.mkDerivation rec {
     jar=$(ls $out/lib/embedded-postgres-binaries-linux-$ARCH1-*.jar)
 
     tar -cJf postgres-linux-$ARCH2.txz *
-    zip $jar postgres-linux-$ARCH2.txz
-    cd ..
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    for bin in jabgui jabkit jabsrv-cli; do
-      DEFAULT_JVM_OPTS=$(sed -n -E "s/^DEFAULT_JVM_OPTS='(.*)'$/\1/p" $out/bin/$bin | sed -e 's/"//g')
-      MODULE_PATH=$(sed -n -E 's/^MODULE_PATH=(.*)$/\1/p' $out/bin/$bin | sed -e "s|\$APP_HOME|$out|g")
-      MODULE=$(sed -n -E 's/\s*--module (.*) \\/\1/p' $out/bin/$bin)
-      rm $out/bin/$bin*
 
-      # put this in postFixup because some gappsWrapperArgs are generated in gappsWrapperArgsHook in preFixup
-      makeWrapper ${jre}/bin/java $out/bin/$bin \
-        "''${gappsWrapperArgs[@]}" \
-        --suffix PATH : ${
-          lib.makeBinPath [
-            xdg-utils
-            postgresql
-          ]
-        } \
-        --add-flags "$DEFAULT_JVM_OPTS \
-          -Djava.library.path=$out/lib/ \
-          --module-path $MODULE_PATH \
-          --module $MODULE"
+    for jar in $out/lib/*.jar; do
+      zip -u $jar postgres-linux-$ARCH2.txz
     done
+    cd ..
 
-    # lowercase alias (for convenience and required for browser extensions)
-    ln -sf $out/bin/jabgui $out/bin/jabref
-    ln -sf $out/bin/jabgui $out/bin/JabRef
+    runHook postInstall
   '';
 
   gradleUpdateScript = ''
