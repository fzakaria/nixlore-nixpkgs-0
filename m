From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keyguard: 1.13.0 -> 1.14.1
Date: Sun, 31 Aug 2025 08:19:23 +0000
Message-ID: <438829.patch.60e7ee43765f@nixpkgs.nixlore.dev>
In-Reply-To: <438829@nixpkgs.nixlore.dev>
References: <438829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438829/commits/60e7ee43765f2210f1e83790b7e9bb0de43393c7
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves #438556
---
 pkgs/by-name/ke/keyguard/deps.json   | 2697 +++++++++++++-------------
 pkgs/by-name/ke/keyguard/package.nix |   14 +-
 2 files changed, 1342 insertions(+), 1369 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index 8ab54e57333d..332c257f380c 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -14,18 +14,10 @@
    "module": "sha256-iTtzpLFtGcAzhnWtC5+lEi2cacRPYRhxvYxAfTviOmg=",
    "pom": "sha256-CuTeiIl09c75gmYJAOwyoz8QlodQ23r6lDja7Bg/FOc="
   },
-  "androidx/annotation#annotation-experimental/1.4.0": {
-   "module": "sha256-WTDqfyH8ttDesroydIoO98j9LEI4SGBYK6fNIN65A3k=",
-   "pom": "sha256-QdK52Hn8kiGs2o6HPsfSaxU7m44EdwrHlJHgV2uu8Dg="
-  },
   "androidx/annotation#annotation-experimental/1.4.1": {
    "module": "sha256-KsL3EG4S8mNCW0pN/ICYlEf7iVZ1/pAthnWap0/RK30=",
    "pom": "sha256-/leyKEF/TXxneQPcYftKfPmT1gNJneJtjYET5HfMTxs="
   },
-  "androidx/annotation#annotation-jvm/1.8.1": {
-   "module": "sha256-yVnjsM3HXBXv4BYF+laqefAz45I44VBji4+r3mqhIaA=",
-   "pom": "sha256-1JIDczqm+uBGw6PeTnlu7TR1lXVUhqZCc5iYRHWXULQ="
-  },
   "androidx/annotation#annotation-jvm/1.9.1": {
    "jar": "sha256-HjQ5F+vye6lv5NxSscrX/TK3OPvGNVu2zVs7MF1yEtA=",
    "module": "sha256-A/tlkXfIYY5HQlklwRvJHzhHA+omwmW+myXNeSkrURw=",
@@ -65,21 +57,21 @@
    "module": "sha256-C64mXK/gLpU/E+hzo0ORHSJjIAyoljkSDf3XVihgYPk=",
    "pom": "sha256-YpKjl17iu+BLlYGXrO5qHaD/bQzdutarv59K26+46sk="
   },
-  "androidx/baselineprofile#androidx.baselineprofile.gradle.plugin/1.3.4": {
-   "pom": "sha256-xBj45ynm/IWCFAZVAhOoPQ+UaK+GY6w+59jn2OFBSDo="
+  "androidx/baselineprofile#androidx.baselineprofile.gradle.plugin/1.4.0": {
+   "pom": "sha256-3nti9CLvmL8w7EkjOl6cu/zF7XdN0DYFu5nfWqwIceg="
   },
-  "androidx/benchmark#benchmark-baseline-profile-gradle-plugin/1.3.4": {
-   "jar": "sha256-93z5oMvaCXgSk0LraXAi9/QmS/M03R//ythUMnopARc=",
-   "module": "sha256-/zm5uOxLJXiZkHF8giM72gC9npn4apQTqrRLyEsvCIw=",
-   "pom": "sha256-5YClvOKih/p7vPnf8BbTKhMkQgDoOicT1ElheTxOOVE="
+  "androidx/benchmark#benchmark-baseline-profile-gradle-plugin/1.4.0": {
+   "jar": "sha256-QH+ftNgflCQ5SNZJ7Vi1B8H2Xh5c9YZ4xNjtXQ8C2lk=",
+   "module": "sha256-M7corV1ml3m8Bvl+DuAFfp7/bM9Ab+p3AlGmb/Vaupk=",
+   "pom": "sha256-n69j2oA4TSgMabGYKC1HD3RXule2cataEAhnJQYHf+c="
   },
   "androidx/biometric#biometric/1.4.0-alpha04": {
    "module": "sha256-cAfgDGN9MW46nOBaL3XkpAf4sVPEwMRSOsTCS1XzrfI=",
    "pom": "sha256-rOchhpWEOqWr+Zza3/GgymNBp8rBjHsSbHouIheeCHM="
   },
-  "androidx/browser#browser/1.8.0": {
-   "module": "sha256-sTorfGTA8vNJoZ31EjYO2RemP4lPw94peh/eT7KHVGw=",
-   "pom": "sha256-jJ19VEqBvl8eje0qT/R0wn6V1S1Qj1nUeSker3/gM38="
+  "androidx/browser#browser/1.9.0": {
+   "module": "sha256-v/9LDjPLqtkw2ftaMObNNcPSrb24Rt8uuceKADhBB4c=",
+   "pom": "sha256-SaDxmRPra1qLygAXrWN5qth88KA9qJcjPf5jgOSEhdc="
   },
   "androidx/camera#camera-camera2/1.4.2": {
    "module": "sha256-IHVsvblTbn+26fh24F4xXOojtobhDSaihQZ2n60DgeY=",
@@ -129,44 +121,44 @@
   "androidx/compose#compose-bom/2023.10.01": {
    "pom": "sha256-brBsrckwx2qUp+PRzAYIkCdbYUJ7lpM9YFT09kHrGeE="
   },
-  "androidx/compose#compose-bom/2025.06.00": {
-   "pom": "sha256-qLnBhsqgXse/J/wz2wwbSUp4tPmgw84fo8b2uXDdxew="
+  "androidx/compose#compose-bom/2025.08.00": {
+   "pom": "sha256-+sb2/Y/ARuPaRFSUmDd06HRrVxk5JUsWbPi0u1AHXm0="
   },
-  "androidx/compose/animation#animation-android/1.9.0-beta01": {
-   "module": "sha256-av0x2BqDlQcrX3GQfx2WI7Lwyz3zRFGkm/K5jqtsDjE=",
-   "pom": "sha256-TYGEk59wMQn9tEzWnL2LJFPPLMWlTYKpb4Irl0vYFns="
+  "androidx/compose/animation#animation-android/1.9.0": {
+   "module": "sha256-rEBAoAP5w5+e++8m7y9vqfXVOmSymdKCcRSdbpD+OyM=",
+   "pom": "sha256-++2hTrXh08XBL9Ej/Sgk3LaepVMGLiCc0/3pBCPXLTI="
   },
-  "androidx/compose/animation#animation-core-android/1.9.0-beta01": {
-   "module": "sha256-7Z6Q8IwuyMK7CN9omavlRTLEy3S9MIxXYcVg6Kotp/E=",
-   "pom": "sha256-t8814xUhd4NlG7/DadME9HXtIoaQfJaRiDzwHbqQqb4="
+  "androidx/compose/animation#animation-core-android/1.9.0": {
+   "module": "sha256-j0lju+1WvrjfiV5x6InCPCWINRi2ziGSqJXDDp0voDI=",
+   "pom": "sha256-/xIFXkW6nEBKgBPTv8O5uZOjBxWRO+ywiFUHSOyKTlU="
   },
-  "androidx/compose/animation#animation-core/1.9.0-beta01": {
-   "module": "sha256-TuexnfkIDUg65RQmW/f6i+v778yrD3GYPaQD7DnWVHo=",
-   "pom": "sha256-6H5YvygSZxYfnCQdRcYQYHQetUR9L3vpW+8ESZp8xAE="
+  "androidx/compose/animation#animation-core/1.9.0": {
+   "module": "sha256-TGyOqOV3NJnuq0hzNsCD9r2WaZdSCyCPBWkf1wCwUqw=",
+   "pom": "sha256-q+kWiYWRTtlN/zos2X/yWKHE0yalM8Cgv3hv1pZ9RjI="
   },
-  "androidx/compose/animation#animation/1.9.0-beta01": {
-   "module": "sha256-iaLkdZHGLMDZKNFya0Gv/Cti4p0KsjTjKujhrG6yImI=",
-   "pom": "sha256-7RGXLsMloUBVtXGfbp+avOxoXxoNbiwiKSfGDpsaPLs="
+  "androidx/compose/animation#animation/1.9.0": {
+   "module": "sha256-G+NKFCc2IYbQtasv7vgF+xUjJ9Jj7cJ/QKHmN3wE7O8=",
+   "pom": "sha256-6f9yAbWa5pa4p6hnGwYzxHssrmnyQQjkR5wawe3tQhI="
   },
-  "androidx/compose/foundation#foundation-android/1.9.0-beta01": {
-   "module": "sha256-EnzrFC0ACcbMVeWxARJnXI/fI+B6vefzhZvNJJIV5EI=",
-   "pom": "sha256-6ANSWpM6cwWN/cCx+eovH2+9Zb+45calT0g3TasFF1I="
+  "androidx/compose/foundation#foundation-android/1.9.0": {
+   "module": "sha256-K3zjyvaZuBaEZKw1t3zoinCL7kpuVJ7SvDzI/jNCsBk=",
+   "pom": "sha256-hB5aj58cRwB45sspo2RTPC4SW+rmrmK9ZKYALBkOiNQ="
   },
-  "androidx/compose/foundation#foundation-layout-android/1.9.0-beta01": {
-   "module": "sha256-A75idtzEeMO1lVm5KoAUEp9zY9RtB6L1YhrJuw+BJiY=",
-   "pom": "sha256-HUdh4c/VPEQtjSXKHnRr0X8rKrW3LFfsZ7UH8V9pbac="
+  "androidx/compose/foundation#foundation-layout-android/1.9.0": {
+   "module": "sha256-754krRSjMooEnUrD3ipxefs5Z9Df3oD9ZAlU7OZUxgU=",
+   "pom": "sha256-Igpy8lD8ofWiOs4oEGTvOJLfwKa+TebwWk8nOUy8jOk="
   },
-  "androidx/compose/foundation#foundation-layout/1.9.0-beta01": {
-   "module": "sha256-GNcrrkmiLKXbUZqHsrazct9Lt4PXLcqSMY98waKJhKs=",
-   "pom": "sha256-jV7oArCjkyrijdrvwIYStGOpInm2O+CHeZu1p51U1rQ="
+  "androidx/compose/foundation#foundation-layout/1.9.0": {
+   "module": "sha256-hUa6IaFTI3QY4P8IB+SnzCCpOPJwCRhlcgg+a1x8xM8=",
+   "pom": "sha256-0VX3Oiu490VAfCn3q6vMPLOd7N7JWIbsV4ukLW6RsX0="
   },
-  "androidx/compose/foundation#foundation/1.9.0-beta01": {
-   "module": "sha256-kmHCLihAtdY0/68VW5bf3d2L7sFUswhN6CxSL3wT5h0=",
-   "pom": "sha256-ifK7tVYl/ORPF3wXJnE9uAm2QKulLpBb68y0E5VYMdk="
+  "androidx/compose/foundation#foundation/1.9.0": {
+   "module": "sha256-AKGusxFEb9AE8/ZvwyBJtTzm9rNTSThautPnuBEgYLM=",
+   "pom": "sha256-p0ATLUDh6YmepIlAH6+vwtoiFurfnbjWQLrekHwS0hI="
   },
-  "androidx/compose/material#material-android/1.9.0-beta01": {
-   "module": "sha256-dAOv302MUhhPR0R40+ecJhPp/VqXYDGN6FbQ0hMTVEU=",
-   "pom": "sha256-CSzUGkAU35rb9f0IypPJ2uFQQkFxjwOZ6LV/NDf8DKI="
+  "androidx/compose/material#material-android/1.9.0": {
+   "module": "sha256-vvM9qwB3ZG2D9ltCZCqavA97UsZQu6+DYs2vK8D4ncE=",
+   "pom": "sha256-ET31kfqjlXHDSik5SQJDpyEMUD9Hy80a5wMPEgScjn0="
   },
   "androidx/compose/material#material-icons-core-android/1.7.6": {
    "module": "sha256-eietGojQmSEqfhomiis0BXeFUrAtAgvl8Gprn2o+yUI=",
@@ -184,164 +176,157 @@
    "module": "sha256-7NczNuE23rRe267g3qEPelSQHh54FcS9FicJeXmJN4M=",
    "pom": "sha256-rFSvA/qAXWNsC/pFi+Fqw1mL+7NtvsGA9loGGFA/o70="
   },
-  "androidx/compose/material#material-ripple-android/1.9.0-beta01": {
-   "module": "sha256-wONzJRwhgyckQEKPSA6evLSowqQID++UtXuoO+a9htw=",
-   "pom": "sha256-j6BOaC3wIDkn2hwqMGyiUxqG6dOjEGhb7J8JZBZ1zjk="
+  "androidx/compose/material#material-ripple-android/1.9.0": {
+   "module": "sha256-6N51S2+MPtoeDDoo8DOTmI8AhBAs5G9ixymCFmoNRQ8=",
+   "pom": "sha256-aHsLj0Rt6PuuAlQnd4fHmS97Jx0q8L6quIWhw63mFuo="
   },
-  "androidx/compose/material#material-ripple/1.9.0-beta01": {
-   "module": "sha256-cPQkH3hLoitMw/IZMsbRr53LxpvpN84MVXdb97b9wqQ=",
-   "pom": "sha256-BCNAE/0N3h8mrRHeX2wke1QKJJXv/0crpdvMleiAvIY="
+  "androidx/compose/material#material-ripple/1.9.0": {
+   "module": "sha256-oKgJz8sq1meHWg+xp9WiR6LHmL4hmmE9bTgPkQmRfWs=",
+   "pom": "sha256-94el5l5DOSH6n94ubC0YLplZPvbri1ZzeXdz0EeGYPo="
   },
-  "androidx/compose/material#material/1.9.0-beta01": {
-   "module": "sha256-aHigDDmfQP4HGj/7sQkLfR60oz2WjxDkMsluWYOHgNY=",
-   "pom": "sha256-cgpaSjpHbrIrkM474yK7cBSB1dtlGfB5T4qrAkI74c4="
+  "androidx/compose/material#material/1.9.0": {
+   "module": "sha256-O/jQkNeWTPSqdv0zaSqB6ugCELhqj0TbC0nu0XqINZI=",
+   "pom": "sha256-YQBLeEFnNuezrjOpOGHfwnDGlgzHjIfsDydWMDhq/u4="
   },
-  "androidx/compose/material3#material3-android/1.4.0-alpha16": {
-   "module": "sha256-iXR94x2V8TG+JdGY0ruguEBN2j7tFg35jjUrxjr2y6s=",
-   "pom": "sha256-78t11VVrQPUnJ+mANOgxzbYJBvkRlisDkhCp5h6QqlQ="
+  "androidx/compose/material3#material3-android/1.4.0-alpha17": {
+   "module": "sha256-g84IgsczKm9ZhI7eugrJEuGR9ls2ShDI/d4eqNL19Vg=",
+   "pom": "sha256-yKojUtckPGMkVzZio8KCgc+WI3DMnkK6+tLUl/3hHDo="
   },
-  "androidx/compose/material3#material3/1.4.0-alpha16": {
-   "module": "sha256-szHtYkvjEdV+FT+/jpBADK5KZQtoGG7S1K56e+Euaqk=",
-   "pom": "sha256-UjQXEgji++bnT83wTnR1XRo+tZYfL6p4lH+XIcUZ8jE="
+  "androidx/compose/material3#material3/1.4.0-alpha17": {
+   "module": "sha256-BpS+LERvPJt8guEHHRU9y1DX+3D/dcx3RRhv/jmQcJ8=",
+   "pom": "sha256-gAEEDxO2I+xq76UuDFHQRhPiJei3icp7Wchc6ZfOr9k="
   },
-  "androidx/compose/runtime#runtime-android/1.9.0-beta01": {
-   "module": "sha256-Ox0IYGpzxRniPQpeyUi7T9VdJkQlcmJehPZbzzTo7jE=",
-   "pom": "sha256-W2KV1sm4GvyCDhovn6Kwudl60/sa/qMndPLdkqWtPYA="
+  "androidx/compose/runtime#runtime-android/1.9.0": {
+   "module": "sha256-FFNfuuNuQ2nFTviGqKoRKnFDQ3gnuPV+pSYtLjBAOn4=",
+   "pom": "sha256-Eool4qfv2S15nef/DucSXp2Phr3bFh2CD8r23uwS9YA="
   },
-  "androidx/compose/runtime#runtime-annotation-android/1.9.0-beta01": {
-   "module": "sha256-lpencItU3dcHIqC6aaobhIrO1gMYFhR16ja36i8xtok=",
-   "pom": "sha256-cQhKfgSais9+2mdjF6GmeTvZ+bTQsUiiMyiqdOAxAlA="
+  "androidx/compose/runtime#runtime-annotation-android/1.9.0": {
+   "module": "sha256-ZfeU3+3Gv7BaddkgIuYj2bYmYWu6+togy4VOyR1wBMU=",
+   "pom": "sha256-wtjL2Oy+/f0ZPNPcaKPQMIZUQ1TFhLgMgUjJfxMGg4M="
   },
-  "androidx/compose/runtime#runtime-annotation-jvm/1.9.0-beta01": {
+  "androidx/compose/runtime#runtime-annotation-jvm/1.9.0": {
    "jar": "sha256-mJstoov1unlmwIyi2z9IpgfmhOSrT/DegOnNXsZjwHY=",
-   "module": "sha256-xrfGoJQShS/uYiwiunDO39oGWDzttHw6pt1zhpp50uM=",
-   "pom": "sha256-rUt5CJtIsEUycRmzkrAZ1Z1FcKzf0HAqYMBDMNglQaQ="
-  },
-  "androidx/compose/runtime#runtime-annotation/1.9.0-beta01": {
-   "module": "sha256-vIUO9jyMf3IfEdDgG67o9YGN1Qo2E6PnwEfUolDIKIQ=",
-   "pom": "sha256-yIPzuGHdksj6aE3yXRBXeh3Tt1P89iiQpoWASU/YSeg="
+   "module": "sha256-BwRUw9jx/YX9sCztcMXdVbnJUGqfHJYwmVrWtUhbweY=",
+   "pom": "sha256-kTdIOF0hz/MrNeJZUR7w4mo4lt9+4P8Sv2rGEOreq2A="
   },
-  "androidx/compose/runtime#runtime-desktop/1.9.0-beta01": {
-   "jar": "sha256-NLsUMFDXa6fonl9jFZxoF+5RxTgQ6Xb8xxRHz+50N44=",
-   "module": "sha256-nyV4vW1T7KMeNSiWWS2KKivEdVI8uYuDAP5KMMzUgiA=",
-   "pom": "sha256-GS/Ly+40+wKOpBPUNT6vmlpSSuU7cXycg33gAMTQyR0="
+  "androidx/compose/runtime#runtime-annotation/1.9.0": {
+   "jar": "sha256-pK1OsROagHN3VbPdt9qZNpf3WPZVVIbW6q5Zy43KGdI=",
+   "module": "sha256-aI/PepDHx6su4gF+reuc2inzWuF+aq3sct/QdA8C5iQ=",
+   "pom": "sha256-0Vin/5qk2CFOCF+dXHndAAKjLRgWoCOqn6omucRtg6c="
   },
-  "androidx/compose/runtime#runtime-jvmstubs/1.7.1": {
-   "module": "sha256-zsW2D1i/MZBXMJbnlAWFXEaAUYc4ref9JU0vcOEq3so=",
-   "pom": "sha256-tJAG0Sq62RXTUN/ixO1D9X90xKHphaVOveVltI/rHv8="
+  "androidx/compose/runtime#runtime-desktop/1.9.0": {
+   "jar": "sha256-rmV+QzL7cvobQ3zlyqSGxrSl4XWIqu8CZ6qSkYu6dFg=",
+   "module": "sha256-vVE7iwcDHUB2Y2i/ILOSanNAU3lGxuhXJK1pknOn+g8=",
+   "pom": "sha256-4ybvc2sUSnnTBXjuMcSiY0F1U5tcMyZPBcmrxvpl0fo="
   },
   "androidx/compose/runtime#runtime-saveable-android/1.7.0": {
    "module": "sha256-FPU88sgBBcde61vxmQRDmtXfpDJ93ZRIKdy3KDraCWA=",
    "pom": "sha256-NB5w5ZLSQyjAvfAz9nk5Wz1r6Ps/T/hh2GBkvUrZw3E="
   },
-  "androidx/compose/runtime#runtime-saveable-android/1.9.0-beta01": {
-   "module": "sha256-Sy6AnsDQP4KyDrRc7WzzsXP34eEIKeb7gefMAm5TWcQ=",
-   "pom": "sha256-qcBhstK3qhupa620PKfNXdzx2HWZJqzSNwPNY2+pIt0="
+  "androidx/compose/runtime#runtime-saveable-android/1.9.0": {
+   "module": "sha256-l01ZfsLMOoKXuML/1fng9OaGDQ65YlhitgVZiKXOoFU=",
+   "pom": "sha256-1e/W0nL2Bq1SPqNbgexBKoDgqiBiqzEYGwGAt6zNrrA="
   },
   "androidx/compose/runtime#runtime-saveable/1.7.0": {
    "module": "sha256-V096AtKqST7Zo0pfOFZyJm6XS77qNQMnRU6gCL3S7Zc=",
    "pom": "sha256-UG3TGS4UUkxsHClvNFl7hGoyZPqtF820AuHszCJNDko="
   },
-  "androidx/compose/runtime#runtime-saveable/1.7.1": {
-   "module": "sha256-Oflyur/Hr6pqaiVKqqoMOh8NuG3tFtMuI2CYifXnyQQ=",
-   "pom": "sha256-VaB8OTTVFOaIK4UBYwUnXf/1+8Bs1uG4JNK2pY0VuFI="
-  },
-  "androidx/compose/runtime#runtime-saveable/1.9.0-beta01": {
-   "module": "sha256-qK7KKUVPYSnx11mpmdHesKJbZg7bOK0E83VvSM4h83U=",
-   "pom": "sha256-SFTI3h0TFgEXqegSNg7AziASzZCQZsdwKEssfYqMiY8="
+  "androidx/compose/runtime#runtime-saveable/1.9.0": {
+   "module": "sha256-dWS0MU7dgdDxwPp2MH9HPDl7Y0hWIdPO4KKRiwUvJS4=",
+   "pom": "sha256-hqVscAR77b6wjyPOhtoJ3LR38J+MUjnvp5CV4uzgYLM="
   },
   "androidx/compose/runtime#runtime/1.7.0": {
    "module": "sha256-e5NRsP9t+SdtAtQPEnZa5Vv1xt+4/430x338oTj7n8E=",
    "pom": "sha256-eUHY/NaDVXGG0vU8gXPDX3GqrJ1OZI6a6x7cS5L702E="
   },
   "androidx/compose/runtime#runtime/1.7.1": {
-   "jar": "sha256-aaGZCC7i6Jb7xePbxnLE5weaqNGbtK3n4dNUsKq2Rvw=",
    "module": "sha256-vm5K+8Xjvo8ktfHWAsu9OvRt4mKT1ievVsQg+kQN0KM=",
    "pom": "sha256-AZRQeUquDM7bwmE95QF6n0Q/h2IjogGsSvDcU44bD58="
   },
-  "androidx/compose/runtime#runtime/1.9.0-beta01": {
-   "module": "sha256-VXvZMsJCYYCCCpv/g6iQ0iU25Gm+3PHWzMZ75si2ss4=",
-   "pom": "sha256-Vb1NoKjc4l3XxlmfUjgrmvnRHV+L7E0M2YuPuo5W9BI="
+  "androidx/compose/runtime#runtime/1.9.0": {
+   "jar": "sha256-U49WTk7EjPsbe/Iid+RV3Zhfo+7rkicTPavyHNdLA98=",
+   "module": "sha256-sR6bZBtlR39obhm0mdqkNbr0INE7t56Y2wXsAYktsi4=",
+   "pom": "sha256-0vrrNhehR8vOsH6B2tI8+wHi/QiJ3hO5kJWQChpe030="
   },
-  "androidx/compose/ui#ui-android/1.9.0-beta01": {
-   "module": "sha256-nD/rWyFI3D1mZzxaP61iWmfKtyDEHPbwNyzIHa6eW5k=",
-   "pom": "sha256-sd7KrKeGnZdjPjO8MGr48eRO3FIxG3uZ7eZ1kcuZJyU="
+  "androidx/compose/ui#ui-android/1.9.0": {
+   "module": "sha256-HfKPt6GgXvAJYa88aH7cO+2kVo16XUM0U/zUboWmlpY=",
+   "pom": "sha256-53Zwewv+BWhnw6iLmta5Q5QjTco4XO25oVfuvF4Awi4="
   },
-  "androidx/compose/ui#ui-geometry-android/1.9.0-beta01": {
-   "module": "sha256-EZCYmufcOIbNSk1otExJtydLKIIh6EakK6lIiJ5lfP8=",
-   "pom": "sha256-dKjIN/M8XcJlSNeeujnJJsKkd3UfYgVYAEpFGrnMIXg="
+  "androidx/compose/ui#ui-geometry-android/1.9.0": {
+   "module": "sha256-aZZQtgRwbSzX8J3zdcAYGxGtwPsXDBOfgoc0tN2n+aM=",
+   "pom": "sha256-f3omF3CXHBCJyE6r45Du96rzjYRMJrBoZbQmhrKxj5I="
   },
   "androidx/compose/ui#ui-geometry/1.0.1": {
    "module": "sha256-4v6ktWj/k+NAvEsYyKPCqbr98+EhDZ7TADbB2YiL42k=",
    "pom": "sha256-a8eueqmlaUSxbzq4pWXDMtMHt5ZHH2wPUepXvtq7wgg="
   },
-  "androidx/compose/ui#ui-geometry/1.9.0-beta01": {
-   "module": "sha256-8s+uS8HmzvXoKYqntUWRtbN3RhqgOhxO8zzn/kDv7wg=",
-   "pom": "sha256-9hlFCOdWhxrNfXpb5rXxWBfz+CWOXer39er3rOcoOTo="
+  "androidx/compose/ui#ui-geometry/1.9.0": {
+   "module": "sha256-Ol2oKNXBCPqmPNstY4hQ9+mp4PsAcbLWtSmOdvuWzp4=",
+   "pom": "sha256-mzsyxQeXyvOBV2LDEVTMzTBGBVFVkB9wAIkP+iJMq+0="
   },
-  "androidx/compose/ui#ui-graphics-android/1.9.0-beta01": {
-   "module": "sha256-A921IVy0SRb1PMV2/vHh1zVpdPFYhu+aeTbkXRI04Ic=",
-   "pom": "sha256-bRBnMPTVIUSzS8swfe/blziasK98jRbM5voFcJq00Hg="
+  "androidx/compose/ui#ui-graphics-android/1.9.0": {
+   "module": "sha256-rUtsPnHtVnj0eiEUGx7i7hTLunqBJT8eYzq5nrazz98=",
+   "pom": "sha256-ATUdq9Dp8ZdXhv4B4tFnnJwp3nvSmuztSGTi6Br1OK8="
   },
   "androidx/compose/ui#ui-graphics/1.0.1": {
    "module": "sha256-rZzkDe7HIbiYjEOrhH2APQC+6Ixnz8g43uVlaR8125U=",
    "pom": "sha256-GONZWSUbahn/IUhSZDDJtpPpDm2Zv6ebCEm9lJ1e5VY="
   },
-  "androidx/compose/ui#ui-graphics/1.9.0-beta01": {
-   "module": "sha256-SozvlW2lvOBZqthSDKCxiSbJp3pYN+37gbrzU65VLrM=",
-   "pom": "sha256-aCFDA3Wc6q+uWNDgBiJiJhPLxYfzFH8KulQMG5+Tabk="
+  "androidx/compose/ui#ui-graphics/1.9.0": {
+   "module": "sha256-P/Cv0TWZSKgT5FzbWaQt6c+upUvuczNaa3fk0m8Bmdo=",
+   "pom": "sha256-Xkbru9aLu/zs2TAo54TODb9vX2giQ18AjK6SUcAuKAQ="
   },
-  "androidx/compose/ui#ui-text-android/1.9.0-beta01": {
-   "module": "sha256-l5nbq9HsgQNplvpaqHNQ1MHP1xRTxQAUeqH1nTrZ/9w=",
-   "pom": "sha256-WH/k3hz7U8IiJZZvcIPpBhOqqEqMUoCqaEg5y0vfJvk="
+  "androidx/compose/ui#ui-text-android/1.9.0": {
+   "module": "sha256-w+Mv1wEVXq9qNr5D2nT6ixw6jSAWWrIGrjfjg6/o40w=",
+   "pom": "sha256-eAanxWj2+1dtbWpW/fyh1TPUKt6AErab0T7JoeSiNV8="
   },
   "androidx/compose/ui#ui-text/1.0.1": {
    "module": "sha256-Q6HslNPOzF870g8cU1UasDoLpyivGHGnS/I5xBh5Xxs=",
    "pom": "sha256-sclCzOWe1DTUcgZ7yUk4f7XLxgJ/dAsCWQzrjggKgbw="
   },
-  "androidx/compose/ui#ui-text/1.9.0-beta01": {
-   "module": "sha256-nvzD0x3esUF415U9fxogMvWcyigqcGdDT5BeudpKpWo=",
-   "pom": "sha256-c0kU2qIs/YpKGo8SoDhCs634afYdSvTSsjI+lAhcsdA="
+  "androidx/compose/ui#ui-text/1.9.0": {
+   "module": "sha256-h83CaiLKMA5JPvaDPxNLTox11RnZceSiYJD/Xxh5Z4o=",
+   "pom": "sha256-hUeyu5QacsvjW3UCb5d8KEwaekjwL+21fLmw9xJKrhw="
   },
-  "androidx/compose/ui#ui-unit-android/1.9.0-beta01": {
-   "module": "sha256-Vcz9SJ/mlGxiVWlfdCXwCZgn2IA1KUmTgK/l43HhMXg=",
-   "pom": "sha256-bKd4emAxCnzKgm4qok52g7o4NdkKVo3jjGjS4Fino10="
+  "androidx/compose/ui#ui-unit-android/1.9.0": {
+   "module": "sha256-8+6abl0/tTi/WVPkVtk+9V4GDnCtSt14UTGcPlK+tG0=",
+   "pom": "sha256-nODolEkBGGZ6qJH3i+NwUrs5rhLP6irv3YNxBl0aGRc="
   },
   "androidx/compose/ui#ui-unit/1.0.1": {
    "module": "sha256-PbEuW0fW9tqR7Ub+uQL+URKCyEbk7xr/u5FHefprEII=",
    "pom": "sha256-jrCYEDVgGvGhTFv4p/Ae99S0702VciEhxhF/o9CO7lk="
   },
-  "androidx/compose/ui#ui-unit/1.9.0-beta01": {
-   "module": "sha256-63OKahA19p753KL2j4NfPlFwfz5fvcgBjIcahinoiT8=",
-   "pom": "sha256-pw0YF7LCiMSfbEHfCd6+aJ63jpmNBGtwSDQ1rJwbwpY="
+  "androidx/compose/ui#ui-unit/1.9.0": {
+   "module": "sha256-Rkp5SVWGKHDK348R/uxSFZm5Zbfr467dqckITMCQros=",
+   "pom": "sha256-J80XLbz+/pI2nS+yT9IjDHega/0BqZ4RGv0RU9DXW9w="
   },
-  "androidx/compose/ui#ui-util-android/1.9.0-beta01": {
-   "module": "sha256-Mg3CGRVG8inWNjdeghxl79gslQ097Cllh0YWih6dwgw=",
-   "pom": "sha256-a3HIf8w54y6mr3dvlGYHcm79fPOffjBePhj+pJK+F+c="
+  "androidx/compose/ui#ui-util-android/1.9.0": {
+   "module": "sha256-ZhPddnDOooqCkhI3SiQ8OJqRSlcYPh8vnZ3kewgOF/0=",
+   "pom": "sha256-Uja6w+dKIPwyrNceSc3TIiZIPXL5NnJtjKZJtsDHfwI="
   },
-  "androidx/compose/ui#ui-util/1.9.0-beta01": {
-   "module": "sha256-gswYwyKvtka/fg1PLbDSqij+TwmshNaTJw5qb9TI1Qo=",
-   "pom": "sha256-f+anp1X+w2b6lswO8sa6ZVX1X2fkRkSLE131VDXa6AM="
+  "androidx/compose/ui#ui-util/1.9.0": {
+   "module": "sha256-oxq1OSFs/lYIYB28LiX4Oo4RBFbbDimOydbu0jfVSkk=",
+   "pom": "sha256-OQljCYjXL5lJLQYjuh7a3Ecr2qBRagglzo9Kb0qtYoQ="
   },
   "androidx/compose/ui#ui/1.0.1": {
    "module": "sha256-VwMaasm2DltWeS6/XN5uFoEv9WbtkZDL0YiwC0bBN3k=",
    "pom": "sha256-IfZaw0n3m8YNhGbQ64DNBj8YUvRMrKShyfN8GandvWY="
   },
-  "androidx/compose/ui#ui/1.9.0-beta01": {
-   "module": "sha256-sf5+GWF53xXHoHKWBjU7KMzNKZzySQ1Ff94/bPYv4Os=",
-   "pom": "sha256-OK2WwgqyUCvm4VX+aXzKjtiHO7gMYhQjqg1GU0CyzLI="
+  "androidx/compose/ui#ui/1.9.0": {
+   "module": "sha256-g2Do9FmCAXSCn/5YV6pF2tQpeGpgEo+DwsQH9eWCDOA=",
+   "pom": "sha256-uSP2kBIm0XSl5TmJOkw4WEdKTrOkpujz6WbL1H/iSgM="
   },
   "androidx/core#core-google-shortcuts/1.1.0": {
    "module": "sha256-UOPdyUI2kQ5hRYijrCmm/XZbg526DMWDmkmNMYKX+I8=",
    "pom": "sha256-0cNjxT33H8deP2ehdUeUSeDdlB9FQJ8HJ3zNLUXopmE="
   },
-  "androidx/core#core-ktx/1.16.0": {
-   "module": "sha256-ifuSyhJ1lM3NEcXvtasOjrI0ZrxBuN91eVFNL+9uEoE=",
-   "pom": "sha256-RmDPtgbtiYKLo+EPebKYCf+2d+5dI0b+m8sD38S5tkU="
+  "androidx/core#core-ktx/1.17.0": {
+   "module": "sha256-7XvK3DnGLQDa7kT0p4ojyoP7w5nyL6kKzk6Fm0FckEg=",
+   "pom": "sha256-AjPY0KLOj/ODUCyMZKQvwWcwFkAskjeVRltkROrNmTk="
   },
-  "androidx/core#core-splashscreen/1.2.0-beta02": {
-   "module": "sha256-TIErMZqoveJx34XcIBTIW5AfVo3gBZkKklB795RgkLQ=",
-   "pom": "sha256-qkLmt4ad4YEVbORED2LimxRJ1bG8UDTvd1UrHuP+qso="
+  "androidx/core#core-splashscreen/1.2.0-rc01": {
+   "module": "sha256-w0FX+TLJLl+zVi5hDUPAbDaZ93NSgnxN9ztCWXl/yG4=",
+   "pom": "sha256-hQ6iIpF4iaZ8lK+XskPDhmKtede5B+UfnIzJWkYguHo="
   },
   "androidx/core#core-viewtree/1.0.0": {
    "module": "sha256-EThs+kbLv922pAWfFDVMAGkc9l09Y8NhiBioMybvPH8=",
@@ -351,9 +336,9 @@
    "module": "sha256-Lg5uXBIFt0YqDFw+MrWMLlJUNYEu2JlGx75nN0k7UeM=",
    "pom": "sha256-RQLk7YtZEiAhrJocExLiMm5LD0P37Lu8m1Dud0KVdNQ="
   },
-  "androidx/core#core/1.16.0": {
-   "module": "sha256-SrSjsLwWZOOixg3saZr2NXeOFcbuNzlxaQlI8HPdch4=",
-   "pom": "sha256-B0l0oVUCIa96qF3taQPD2Eyb3t+ea0/zsMtHEym1rHc="
+  "androidx/core#core/1.17.0": {
+   "module": "sha256-YAb96YxvqYqRgLlAu0SXGqXJJD45+UetbK3fOG/Jz+o=",
+   "pom": "sha256-i2Oxj/TjR07x6UKO0CLXmU6eaa382u5+WcflLcPPdbA="
   },
   "androidx/credentials#credentials/1.5.0": {
    "module": "sha256-jGbm4g2wLI6PwueV4vfstTQNduh/QvTUnlEuRb4UBRE=",
@@ -365,13 +350,13 @@
   "androidx/customview#customview/1.0.0": {
    "pom": "sha256-zp5HuHGE9b1eE56b7NWyZHbULXjDG/L97cN6y0G5rUk="
   },
-  "androidx/databinding#databinding-common/8.11.0": {
+  "androidx/databinding#databinding-common/8.12.1": {
    "jar": "sha256-Zsq4JjnawPbCQzRkwJOwdNYIxLuIfsOKm4vErJgSZzI=",
-   "pom": "sha256-VWOkbqYQlA+qdik5TuquNnC1ZxXysAKUuQ/BIQ22fFM="
+   "pom": "sha256-I3cyzgBWzFr4YSA9p50Nx1brCcEK14UzGyuVRGUJFmE="
   },
-  "androidx/databinding#databinding-compiler-common/8.11.0": {
-   "jar": "sha256-CYr82ZDCpuvtKTcgUdThLyyNUAgg7ZB8yuOySg4e2aY=",
-   "pom": "sha256-uBul3n6tB9LSW77rDCWDxeZEYpnMzO39ZPDstZPJ+lY="
+  "androidx/databinding#databinding-compiler-common/8.12.1": {
+   "jar": "sha256-o+dFbIJsd0oAoT6zbpcBjhUD42wWdNBWgTeyf32bDus=",
+   "pom": "sha256-q8tozWMbz7Xglf0QFcuuEwwGiD1Flx7zJjVDrvMJSNc="
   },
   "androidx/datastore#datastore-android/1.1.7": {
    "module": "sha256-Zp8mla3Vm6tgTcUJCoeeQWPd/1UO91oSmMTsIlDIN/k=",
@@ -454,105 +439,107 @@
   "androidx/legacy#legacy-support-core-utils/1.0.0": {
    "pom": "sha256-j9CTAIs+58BuUseNoq+YCntHtpuWf6kdrXr0ZvegCjg="
   },
-  "androidx/lifecycle#lifecycle-common-jvm/2.9.1": {
+  "androidx/lifecycle#lifecycle-common-jvm/2.9.2": {
    "jar": "sha256-N9ibIQHwdKxsJgkX2rsYVgdkXuIAqjAYx8W95w7c8YQ=",
-   "module": "sha256-icBldDaUUcCDMqL6WSTkw9C1HZW/OcKrelOQVRaouyI=",
-   "pom": "sha256-g1dV7g7MaYX7gRopYfkY3A3SOf7DTfzifq9sbaRKW9k="
+   "module": "sha256-cjad+SZiA6QqezjE5J9n5ueWL55I4ihiftfvRmsFFIE=",
+   "pom": "sha256-jQ3Ks2SXw0q09G3Hm+cCWsQDWdDUK/SL1pqaa6FzQnI="
   },
-  "androidx/lifecycle#lifecycle-common/2.9.1": {
-   "jar": "sha256-DujhVMDU7wrKSBXEQBBD5Q0fbx9iOYI++Kvbadm17nk=",
-   "module": "sha256-CyU70u/MhikTdjtIL11uyGOh/J3t6Va6kvc4m+E4CYY=",
-   "pom": "sha256-4sN5m2npG+3MIJ5oRh/UYMxE6hT9Z8ISPjX2xbBURC4="
+  "androidx/lifecycle#lifecycle-common/2.9.2": {
+   "jar": "sha256-x6boNdoHEtFe/q4Nct+R5mMQQt9Pzw+cIM7KdAY4xoU=",
+   "module": "sha256-SDP4jjmhvSZO1eoYciAj6+UedLGaBBEkaqPXQOFukIE=",
+   "pom": "sha256-bLkiyxFc6PYeffjRkl4tHTDvPP0I2G7Tl66qc32V+S8="
   },
-  "androidx/lifecycle#lifecycle-livedata-core-ktx/2.9.1": {
-   "module": "sha256-275OmJ69MnZ1wykwwSMawRO87L8hCoAZYYdJklo28zY=",
-   "pom": "sha256-rOky0RSFyjtzJ5mFobgmiuJtKLBKGRJHhTNy352Mulk="
+  "androidx/lifecycle#lifecycle-livedata-core-ktx/2.9.2": {
+   "module": "sha256-ZApi77nfhfLeAtdH86Xd/QAUO3aLsBpsystkaV/4+f0=",
+   "pom": "sha256-0dHPDKaLTd9SZ/W84NSjmdrkw8NsWzscq2UPrqmloY4="
   },
-  "androidx/lifecycle#lifecycle-livedata-core/2.9.1": {
-   "module": "sha256-gvLILSTuZqjdyawG/+7oskLeq6YXWd9Xtraw8hIg2hw=",
-   "pom": "sha256-HEYMEB75VnC4kgrSGJ96pQxUOZgo1sgtEFVeZ+/WPuA="
+  "androidx/lifecycle#lifecycle-livedata-core/2.9.2": {
+   "module": "sha256-2UWsrRwE0xqEYbIPipugShrUYHw0FNOvKrR3qdSB3QA=",
+   "pom": "sha256-4cKZ/fWjnbpVX6Z3hRnMnQAXrsGfwVYKjKsCqzrmEsU="
   },
-  "androidx/lifecycle#lifecycle-livedata-ktx/2.9.1": {
-   "module": "sha256-uf99OpHP8ZMDSoAc0mQKP9BisGxYCk/EH7fPVxTTF7M=",
-   "pom": "sha256-dEZ4YuQPKuKMEKG2Fpx4quQ/R9QlvYU15q1AIJ1z890="
+  "androidx/lifecycle#lifecycle-livedata-ktx/2.9.2": {
+   "module": "sha256-TzGcyCdaTHzV2rEfiAmee/u1gwNr1QSwXv+pWpFv97k=",
+   "pom": "sha256-uTHD28nYnwHIFTbAjJwiJKrimt9Tc4dNh1rwB7ZBlIc="
   },
-  "androidx/lifecycle#lifecycle-livedata/2.9.1": {
-   "module": "sha256-EGUpZf7Y+HDgbjIDXUk6s5VE0yIdWm05slsFSHr3vzs=",
-   "pom": "sha256-8PeBWHem/KdNDW2+of7IFsPjpTiqhHDVnV1uBp9+eh0="
+  "androidx/lifecycle#lifecycle-livedata/2.9.2": {
+   "module": "sha256-KXXzp121pVX+0Ku3o8ZgbjC+BZeEqHCyVLMqYqvZvpg=",
+   "pom": "sha256-Br/AH3BfSw+aOxDUXSMD8/V++gNO37uRG6uACJK62Ps="
   },
-  "androidx/lifecycle#lifecycle-process/2.9.1": {
-   "module": "sha256-wFvZz1YgI034xBH6P3S4o/dfsMZ8H12vPpkrKCOcuRw=",
-   "pom": "sha256-3PsOgdpA1eRsTNyI4dA8JPARJZPnwoLVAi1T8vnRSDo="
+  "androidx/lifecycle#lifecycle-process/2.9.2": {
+   "module": "sha256-sLST7Nw14vme9f3lNAYMPQqe70YGocxMeMY+p5Nje0U=",
+   "pom": "sha256-Q0y5BeqcHXkoyHKoXddkfoh0WfdYo+mPIoExXu8f0yk="
   },
-  "androidx/lifecycle#lifecycle-runtime-android/2.9.1": {
-   "module": "sha256-9wkyjm/XQMak+KPMWW46W+Ct6BRZjrgFFca7dMp9eq8=",
-   "pom": "sha256-krzyIi3U/LGBiWwDP+8iW8GRxenhdCrjEz+myVkHggk="
+  "androidx/lifecycle#lifecycle-runtime-android/2.9.2": {
+   "module": "sha256-Q6WFnbJfEuIKRFa3SRBCVFNV/iONfDbHqfvsQLK6Fdk=",
+   "pom": "sha256-IjoKshxi6SEBQzSZFIWbh+131Zu0C9k5/wBf/8XTYSM="
   },
-  "androidx/lifecycle#lifecycle-runtime-compose-android/2.9.1": {
-   "module": "sha256-5nV97rX7ALUTzxpKNlcy+lMH1REcJFQ0ulIJJTdJuGM=",
-   "pom": "sha256-jo2J0dCB1SoauCf/ACP+fiynw5zVDlK3B7QuCgdQgUg="
+  "androidx/lifecycle#lifecycle-runtime-compose-android/2.9.2": {
+   "module": "sha256-6qrHlY2rziZczYeMz36qD9k3fCg+eWfE/DQIWh24tjo=",
+   "pom": "sha256-BGestEch6jhyHCPkTWKAipyUAGqt2++L1oGYgbo+2U8="
   },
-  "androidx/lifecycle#lifecycle-runtime-compose-jvmstubs/2.9.1": {
+  "androidx/lifecycle#lifecycle-runtime-compose-jvmstubs/2.9.2": {
    "jar": "sha256-lGc2Hy/d8Nzdw8HijjynmeecqjDzV5mDrElQNCH08zA=",
-   "module": "sha256-EXIClXaJOfZx+kK18Dh4IG4WoXU5D8X86fgo/rt0hL8=",
-   "pom": "sha256-111RKv0i/grEXSmhaK1IKHWT1XM3wy55yaf5WRHHZJw="
-  },
-  "androidx/lifecycle#lifecycle-runtime-compose/2.9.1": {
-   "jar": "sha256-770QNjaJlQgSpcWb4bkhzydiPuZN8YmvBulINJCmkoU=",
-   "module": "sha256-UrMW3V/5aYi85jpUcZR/m6D9GD1ngeqkn5pxMomGvF0=",
-   "pom": "sha256-7sSbzEWdgYne2WPk6Cih57GydarrJ2/HXzbnmt7Qih8="
-  },
-  "androidx/lifecycle#lifecycle-runtime-desktop/2.9.1": {
-   "jar": "sha256-zdh7lJZK950FTH6iti2JGGVAfTMV2Z+oOoXQm6k4XOs=",
-   "module": "sha256-ejTIp6o2PFB4YGexxdakWgcT9z1LYpEx8yBhSClDNoc=",
-   "pom": "sha256-LyAORzZZCYSWs4P8X8wi5MdkH3aKvGnTcwQpfXNx76w="
-  },
-  "androidx/lifecycle#lifecycle-runtime-ktx-android/2.9.1": {
-   "module": "sha256-eUhimMsZPVYg5O/CgVDP5t6zvIS0KbwHscMzhOWHf34=",
-   "pom": "sha256-ffSE/xG1YWBymO3TvIpvyGPGmvpJ2MkJrFoWtdLZqfw="
-  },
-  "androidx/lifecycle#lifecycle-runtime-ktx/2.9.1": {
-   "module": "sha256-XaeKwudn95VIofREvR6/QLbR9/Tx6Oyu/HRibdGk084=",
-   "pom": "sha256-fV6h81Nws5/OgWP1JAF3eIzayOpiEYnaehjJQ5brjOc="
-  },
-  "androidx/lifecycle#lifecycle-runtime/2.9.1": {
-   "jar": "sha256-mgBEhHz1aKEAm7RmxlRpxX84DHID1z4M3NdQvjIyMNw=",
-   "module": "sha256-G+qrbumdUBVHYzl7pT798Z3aeo0S27ecgansrX9Zo34=",
-   "pom": "sha256-GjbZfhsPAyxtzKKI44C1pt8Gl75gu7vQ15ZYUo6D5wQ="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-android/2.9.1": {
-   "module": "sha256-dZSRpWvwWo8lWQm+lUvxmSkxpmYjAhowu5aR5TzfhEc=",
-   "pom": "sha256-KDm3eGHCHUksHDudH3oj2s6mURcjJ7kjj4pdvoKHN5Y="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-desktop/2.9.1": {
-   "jar": "sha256-PnnbKgO/W0qQ2O0kHxXp4jEdkQ55oVF8XDFCAiKCHmI=",
-   "module": "sha256-gUWxhrBkw8N1E8GMJ9wVPGFsESk3uCwdZGi6G+dm7nY=",
-   "pom": "sha256-RSLFdrqm5JktgA6Zs81xH7BDilLFpvS7DPsdIUSmVGI="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-ktx/2.9.1": {
-   "module": "sha256-JMLH0QE+diWOODdZ2vRad7txRWlflqj5Id8wCgSpgx8=",
-   "pom": "sha256-W7IV8op5d11er5W+tibJSj6WcOta5rdoo8XPjru4jZk="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.9.1": {
-   "module": "sha256-aGYHHN6f9JGJKe4rmH9s1hxzAZhGWB6Igp1yJORoUt8=",
-   "pom": "sha256-14PK/6bc0J6d/cwn2M5GWGu16MTDbwhB+tlDoqwzYC8="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-savedstate-desktop/2.9.1": {
-   "jar": "sha256-QXU2bZcSmCJyD3vCZQcTn89Fe5UswIlTS5ieNCzEoUw=",
-   "module": "sha256-EiatakejM+ZbUGXBoPaBZAAXne/ySGR639yk1RxFXM4=",
-   "pom": "sha256-FpG/axz91kQO2NM5zOic1u/7cz3hcyshEXDbEW4G7pM="
-  },
-  "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.1": {
-   "module": "sha256-lleRtzD/9LPoVykVVlIoeRd5/Ssibz7E3RkH4qvhnuo=",
-   "pom": "sha256-WZ8n5zOnyXY3j9elfjAmgzHa25jh6OZVgyHF+1NrhOk="
+   "module": "sha256-y51ZYktXr4j9730nw07Z6izlmzX1/vGogobsqVOZDd8=",
+   "pom": "sha256-iRJXDYgHiAXRWuCa4x0BxjW2mk5FSQMu4owlD7cikpE="
+  },
+  "androidx/lifecycle#lifecycle-runtime-compose/2.9.2": {
+   "jar": "sha256-LK4GZDOqqUnxrHA3YdWovlP7x0e4LQtZ1SlFFE6KjjU=",
+   "module": "sha256-0ZcgheKUrMEJwvw0v72UQH/udqhIoaj3/im40+/VEx8=",
+   "pom": "sha256-qCjG5xfj7AwANCLhYcEFQnk8wLvAVxxDrVy4Rg2Dnbk="
+  },
+  "androidx/lifecycle#lifecycle-runtime-desktop/2.9.2": {
+   "jar": "sha256-L7SfdtECF5L7NZ4KkkbBUJ8vW1VfCkZZHSTVjetovVw=",
+   "module": "sha256-LlSqpZmBsgH4wWFd8SOPcCXy/z82H+FNwOcJJhaJOu4=",
+   "pom": "sha256-mSJ0JPvUDXx17N+uiOXDVuDEuWVAtKui88RAyFnOU1s="
+  },
+  "androidx/lifecycle#lifecycle-runtime-ktx-android/2.9.2": {
+   "module": "sha256-KPcpdIYWOB1J6Qm9oChWH6LRURMTUuXQ6YZM88+zhfU=",
+   "pom": "sha256-iTPlGLVeqBwWux9fYnqnFy5VpCRmgfWM2U7x1/n1V7Y="
+  },
+  "androidx/lifecycle#lifecycle-runtime-ktx/2.9.2": {
+   "module": "sha256-/edqfOymbbSbEwD6rX0iIHYGJAWSJpCeq7/tHvTNeKQ=",
+   "pom": "sha256-d/i5UFhMLiAK1hUNRrLK8Cqu7CZuv172Xnzl0aa+FQc="
+  },
+  "androidx/lifecycle#lifecycle-runtime/2.9.2": {
+   "jar": "sha256-ulZtD0bcAcIWl3jScjh4ns66oAZVZC4Cwk5Og+fcWQU=",
+   "module": "sha256-Tt2F+xoXbKfoOxW0dltc7hqTSqMX5BcQ+grBM0HXODo=",
+   "pom": "sha256-C7WGx+arw98w0Xnqn72uhnREwnmoF6IQHAzJQ/ks79w="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-android/2.9.2": {
+   "module": "sha256-07Z5p/JqSFVh7VhXP/euCBD8YW7pVvie5I5JpQzNjdw=",
+   "pom": "sha256-1d6EHGGIsb7oEBDd7qi2Z/1FhiCgbVka30CS/Opbvbg="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-desktop/2.9.2": {
+   "jar": "sha256-mPgWvmhpQHyH1GBYdW+XeA+mxs9hrNupchb0E3Ma8V0=",
+   "module": "sha256-EDoC/VlNnhlqMQF7rZ69in05EOKKt5Shi2CvS4F18s8=",
+   "pom": "sha256-AZqq8EgWPVXoTyiQpYWpVQGn1KqbbhSByOWPcXsvDJ0="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-ktx/2.9.2": {
+   "module": "sha256-y4SLtnJXBWOSmoa6bINhgfSoqIQrE4+mdo6+AS9YJeY=",
+   "pom": "sha256-kVzYQ90QvT1aPgrNUQ99tZN/8U9oHb6GrePjBORoMGU="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate-android/2.9.2": {
+   "module": "sha256-Pdf7u7jbGuyG6pLzHDbU6/5R2HiMprZqb9pEGTad0P4=",
+   "pom": "sha256-EFyoASTeqUKvw1W8uoQdMRsM4AytZLh85lcp98JIDE8="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate-desktop/2.9.2": {
+   "jar": "sha256-PgtE4lFOr91pONVFfZ9G5HhQd8RdO0NktcI8TcuT79M=",
+   "module": "sha256-lIcA/BG62P5o4na+85NOzf889H12tSMRrtMMunDB3Dw=",
+   "pom": "sha256-SB3uYNMEYo+2QdsKJ3dGBi4D0eIIefF5AgLQaydM6ws="
+  },
+  "androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.2": {
+   "jar": "sha256-wMw+Mfw1hIbZbwJw3+Kw9E+YXwyrDvp3OipWfVX3YaU=",
+   "module": "sha256-wXhdcTP8/hFpz0tPbxgER3wdpv/XmtVg9M7brfFsHo4=",
+   "pom": "sha256-8no6SPJjUb0t4pEq7j9zarJufDfXj4fz9VR18piHIKc="
   },
   "androidx/lifecycle#lifecycle-viewmodel/2.6.1": {
    "module": "sha256-K0BvrqXBLyuN9LemCTH4RmSPLh9NeDYeGY0RhPGaR5c=",
    "pom": "sha256-3C6OZdtT0hZZon7ZO5Zt7jNsHC6OhyhhZ3OJqZuLkTQ="
   },
-  "androidx/lifecycle#lifecycle-viewmodel/2.9.1": {
-   "module": "sha256-vqFcam2Zbiub/SpzVsmHL7D4Enrp37ij8ygpS8fSiD0=",
-   "pom": "sha256-8UF1ZZ4aweo7WhGHSqYCyxxRtlQei8YFyzZ2ougNi+Q="
+  "androidx/lifecycle#lifecycle-viewmodel/2.9.2": {
+   "jar": "sha256-VBDN/cPyW8y1pNvYEhpdN2sTeQQc7Gsdol+ZZ8oJ8Bk=",
+   "module": "sha256-uBT8ApPfHqN+GfIGrRg3A/+bslTdbarvXl59H4V/4Yw=",
+   "pom": "sha256-qsFQVEEJtWQoOeo5u2P7e5B6jSK3wXEWmD7YpaI0unw="
   },
   "androidx/loader#loader/1.0.0": {
    "pom": "sha256-yXjVUICLR0NKpJpjFkEQpQtVsLzGFgqTouN9URDfjF4="
@@ -595,46 +582,55 @@
    "module": "sha256-4czL0QnkPBcNlFO693Jzg/IQPJ8yNWug3rPHbpKZgic=",
    "pom": "sha256-Z01xo7k8jv4lLom7+8t2dzXOcz8uz0Zz3AgYIe0Fe7I="
   },
-  "androidx/savedstate#savedstate-android/1.3.0": {
-   "module": "sha256-sdbxCpRCrTJD7n1LoQdNSrcBnhnXIiKiZU6BWL98BuY=",
-   "pom": "sha256-IuvT2LHiyL+g3tI/4vAXmWFoPaoltHbeuZE1DGypTDg="
+  "androidx/savedstate#savedstate-android/1.3.1": {
+   "module": "sha256-6ZSZTH3vYMBxFxko7cRaAeOwfjaSYcZp9QgtMGobiF8=",
+   "pom": "sha256-jZu80vbC0Z5MSBeOubvqX/IAk8gjY/uyUQtx/q+OUNE="
   },
-  "androidx/savedstate#savedstate-compose-android/1.3.0": {
-   "module": "sha256-gjqVAGQT/B/XZ2JB3zpg4OcQLt47c6ChUU37grSm8Bg=",
-   "pom": "sha256-TaF/vR2zb6kx+9v4c62nk6FtdhOP1ERlF9gXKqIerzE="
+  "androidx/savedstate#savedstate-compose-android/1.3.1": {
+   "module": "sha256-QLtNjciEeURymieqZobXzmWrIzfc8hpazdhj9wwoN9U=",
+   "pom": "sha256-KP4ZGZ3GkZARvUxidRiRhn5pFx5f8QQfLQDzdA08YDM="
   },
   "androidx/savedstate#savedstate-compose/1.3.0": {
    "module": "sha256-FaB6D9uO1YpIyiHpgdOKtysrv9lkY8M6cFDfHCdpmnU=",
    "pom": "sha256-3g1au6p2vBLitADSqFaxVl7mo8L/242umV5fDYgTIpY="
   },
-  "androidx/savedstate#savedstate-desktop/1.3.0": {
-   "jar": "sha256-5420fy2C4PnfkNyagjo3Y2hKS4dpsw18U2Wtz1w36I8=",
-   "module": "sha256-GAx5XOdUs0eN30Q9h0gYEb/JV9q8HMLoQyr57GNKMJs=",
-   "pom": "sha256-1bqe/ug5kd8ezhILTFMVk0msWdOwwIZiYwMpBE0B08g="
+  "androidx/savedstate#savedstate-compose/1.3.1": {
+   "module": "sha256-I8H6RVmg/LWb6rZOTnCte+RZMGB+Di9PJ1FSm40zccc=",
+   "pom": "sha256-BluruKWnLNBLPemiuGZ5p9VYRQpJ+SN5sYZh9C69CbU="
+  },
+  "androidx/savedstate#savedstate-desktop/1.3.1": {
+   "jar": "sha256-xciQYrqEArj4ZX79VNsf8ZL5HKlfrlnDtBj7xHfD4+o=",
+   "module": "sha256-ojpT27hho7dWpXwBrJXnD6zUEC9SbAIFFR8fJ+YeoaE=",
+   "pom": "sha256-kEAj2DEYw/jOLa5imbljIWCRTOjsZf7MS2lnZOTsPlU="
   },
   "androidx/savedstate#savedstate-ktx/1.2.1": {
    "module": "sha256-lDWRhLK6UcD0mKK5BV03s3IjHvm8xUpJcqyZ8DA6//E=",
    "pom": "sha256-0JVTIR9nA7Ga79YI1gB8dxMtJ6KBVWqOaJ2Sdk7CfTs="
   },
-  "androidx/savedstate#savedstate-ktx/1.3.0": {
-   "module": "sha256-3PZXiB1GNSEoqgv0jzJ3W1XjZhNh6/LSwhftEX+tiB8=",
-   "pom": "sha256-dXVg5ZdSDwcESx4DO73kOb8fvkfuyRYYZzXu0Jmc0+c="
+  "androidx/savedstate#savedstate-ktx/1.3.1": {
+   "module": "sha256-WQB9jTPPFm/f0am/Vsz9IS6YIsBLOnQZZvrOWRhhBlU=",
+   "pom": "sha256-FM7JH3Pd5NTHoR7GYLbF0IPd3zDvQSz2oXQ9wQpipbg="
   },
   "androidx/savedstate#savedstate/1.2.1": {
    "module": "sha256-W7ZW/HYNnjmWtTUWDLtBBgM8n3NukInm706wxml4UGY=",
    "pom": "sha256-DTO8KF3x4S8ieA8WJKbws46iphgbCVXsZkHK9iDFDL8="
   },
-  "androidx/savedstate#savedstate/1.3.0": {
-   "module": "sha256-GdJQHgRMYfIk4k/sWGnLydvyAQkg9kdlkF700ZQaXms=",
-   "pom": "sha256-3FpsQvP07NN0f23+zgzfaLZ4QscJRWhq8Xx0Aw355RU="
+  "androidx/savedstate#savedstate/1.3.0-beta01": {
+   "module": "sha256-cSXarKYzWh7ecm8TpMkpqTdKar88PLgUMk3/kBomPuM=",
+   "pom": "sha256-Ef9nMkmCADvCHHui44422EwMWI1R2wF3VjQvOL5G3gk="
+  },
+  "androidx/savedstate#savedstate/1.3.1": {
+   "jar": "sha256-hKe3x1o77Zb1sTRSR6ege+vvtQFo5M7WVL8pDZkOF7c=",
+   "module": "sha256-f0RPZf6XnogYNnLa1arxvTn5HYDKyXFtPYTgZkyVkz4=",
+   "pom": "sha256-GhLo7FM8a1UtSX37R/rRo5zQuZY5e3S5YDeo4breW1k="
   },
-  "androidx/security#security-crypto-ktx/1.1.0-beta01": {
-   "module": "sha256-+gpmWpePD2jcyK1wA3xbBwUPkii8fioqYaalAXFvuxI=",
-   "pom": "sha256-70LdTIkF/dLyFaPu9wleb/wGrD/A6kOgV+xygQ5xYYo="
+  "androidx/security#security-crypto-ktx/1.1.0": {
+   "module": "sha256-J7p2L3zg8dPvHcx1gfu0P2N7ZpfBY/m7/2eZLHLBWw4=",
+   "pom": "sha256-YKkV9J82jrouGvBHv8RzzG/bQEVom9dFnwDVnxmp6P0="
   },
-  "androidx/security#security-crypto/1.1.0-beta01": {
-   "module": "sha256-EMklI/+N0yhb7aNLjHXRF29lT4q1bt4t7kie24VJk8A=",
-   "pom": "sha256-Vjto/rizK9j1m4J5nqloxfKolp3U0R0vr45DdWq4boE="
+  "androidx/security#security-crypto/1.1.0": {
+   "module": "sha256-KgT3+X9h0gGuOECCywFqPNWOE+NJawUf5zXA9ozY+0k=",
+   "pom": "sha256-cM3r5V6n+E/2O6f9ttxxhkdtp6CAZTHLj4WblIZvFe8="
   },
   "androidx/sqlite#sqlite-android/2.5.1": {
    "module": "sha256-xQPDagvPZuHfq0VnpeP2gC0tNko1FOJRjLEvW+PIkN4=",
@@ -672,137 +668,137 @@
   "androidx/viewpager#viewpager/1.0.0": {
    "pom": "sha256-H3L4NjOdA8brAT9lB152yocHWld1eOtPlfdKOl0lMSg="
   },
-  "androidx/work#work-runtime-ktx/2.10.2": {
-   "module": "sha256-ickTIBoWS4EJzMuTcwXUV+S1Df9lprlpU2EK3RzRP90=",
-   "pom": "sha256-wsxzCqzuMssdfhPNby6Sj9KFhay3IbeQOFTR+Q2UCTc="
+  "androidx/work#work-runtime-ktx/2.10.3": {
+   "module": "sha256-JUj3Ure+k6x5KWSH9eTPz/dNjNHTRipmLOKeAMnDJDI=",
+   "pom": "sha256-yljZ3/3ZvCeaa3OgeybjFzZUgIIZmlNB9A9HWClRACY="
   },
-  "androidx/work#work-runtime/2.10.2": {
-   "module": "sha256-JwysK08uAnmpL/EQLd6ecUnvhOuhzGvzYlzaCjN1V0E=",
-   "pom": "sha256-4kOzw3ucBn6hvehjOSdLdFA0hqIyH9cD53nF29PJQHI="
+  "androidx/work#work-runtime/2.10.3": {
+   "module": "sha256-96vDtojhHHPQvhqU0pzMLQc2l5tlEnboUR8v1VcvShw=",
+   "pom": "sha256-ubEc5U6wzFVDd2l9CaC9BvKyHhpNCzLhdGm6zWLqKyM="
   },
-  "com/android#signflinger/8.11.0": {
+  "com/android#signflinger/8.12.1": {
    "jar": "sha256-wdyixoNjTuGilCmPnHF5V4r2qG4IC9xA+WGRW8XIFC8=",
-   "pom": "sha256-lVz97NSxN0en5/yRESQtxBrZkTz1T4agfY+9OT1s5rM="
+   "pom": "sha256-VjNRzWyTQ5ytodxM+n9/jPuCmPFBKjvnRgsGFjN92EA="
   },
-  "com/android#zipflinger/8.11.0": {
+  "com/android#zipflinger/8.12.1": {
    "jar": "sha256-pqaPA+jZ+JRGiMNsbRbCU+gaYlkwrx0OteWSvSstqeg=",
-   "pom": "sha256-WNm2+ukdPjXs4DY+aUSk6N5vi6m5rcCRR7A9hYcWVEM="
+   "pom": "sha256-2k1Wz8vKWtcAcWjNzSQJMBfnAATsgQJY8BC0Jzx3EdI="
   },
-  "com/android/application#com.android.application.gradle.plugin/8.11.0": {
-   "pom": "sha256-wR/imjMuX+SuYmhoQLtdF3iapXPn5RH1ZniLoQ6TGH0="
+  "com/android/application#com.android.application.gradle.plugin/8.12.1": {
+   "pom": "sha256-hcT5GyILcXvgVb4qaqGSKJyn0l7AIKrOsO24Uex8TWQ="
   },
-  "com/android/billingclient#billing-ktx/7.1.1": {
-   "pom": "sha256-PMPwTqj+PMOAi75eG0Y/3jQzM1RDOqeRERHQzK6Dt9g="
+  "com/android/billingclient#billing-ktx/8.0.0": {
+   "pom": "sha256-bY5SjXTw+txT5tMroHb7Cc/Udp7jiUVtos2HfuDU1CQ="
   },
-  "com/android/billingclient#billing/7.1.1": {
-   "pom": "sha256-S+5D2uFUS1LoqOUCefEyBPcrve1/ECdDCbG4ekhLdgU="
+  "com/android/billingclient#billing/8.0.0": {
+   "pom": "sha256-JZBM85r1BfZHCZSiFrYveNVWxj858Wyh/WkuJhC8alI="
   },
-  "com/android/databinding#baseLibrary/8.11.0": {
+  "com/android/databinding#baseLibrary/8.12.1": {
    "jar": "sha256-eUETcJ2rIbBsJis3lec8twj7rK5hcV80Nh4a9iN6GHA=",
-   "pom": "sha256-y/esFtP9pNnvsu29WRzmQPCBXlE/JcV7gYDGIK33GlY="
+   "pom": "sha256-OA+8rqlMeTfPQl64S9GuJC1e6MOmC9SwANgH46n04Gw="
   },
-  "com/android/library#com.android.library.gradle.plugin/8.11.0": {
-   "pom": "sha256-wf5gq5QB86UxDrdEsLrTWC+MMzOu4huRnnVEP89h58I="
+  "com/android/library#com.android.library.gradle.plugin/8.12.1": {
+   "pom": "sha256-uThAdxRlMjhkwk9yQC5+Ztsx8p3t4CNpqEDtlrKqzQ4="
   },
-  "com/android/test#com.android.test.gradle.plugin/8.11.0": {
-   "pom": "sha256-W7CsRDvGqrU6zVMIqS5CM4dZcbJCsmfKnNS8vYUyAGY="
+  "com/android/test#com.android.test.gradle.plugin/8.12.1": {
+   "pom": "sha256-OlI1b82+4RCxt17VTcEV5INn05fXJRz6u5u2fdVTqv4="
   },
-  "com/android/tools#annotations/31.11.0": {
+  "com/android/tools#annotations/31.12.1": {
    "jar": "sha256-O0u5YgwX0Z5b2RrBmICAVTVztMO3Of3ZJBb0Ly2vPng=",
-   "pom": "sha256-r9OQGrTApjmfliLd7L5qZBoHyEXHUCkzKngbwlLN728="
+   "pom": "sha256-9QjsqPu8MBIacOxR0NUuhlrpNSX/r4i6NKIKiWeH518="
   },
-  "com/android/tools#common/31.11.0": {
-   "jar": "sha256-drHPLe9xlGSrIyYR3JgzVrYlwtUxUnesKDGZ0Vbq0Ms=",
-   "pom": "sha256-/S2zStVQbDPmril6YqhFftbTR7McLRkBbJUPMwNkVwM="
+  "com/android/tools#common/31.12.1": {
+   "jar": "sha256-MOqI208aimlE/Ic44MjyGMxdOFuVTRXtf6zBWOix2o0=",
+   "pom": "sha256-HE1hspEE0sldxzfSDyOZ/+8Dy9OUtd6SJPMWJgxNzQ8="
   },
-  "com/android/tools#dvlib/31.11.0": {
+  "com/android/tools#dvlib/31.12.1": {
    "jar": "sha256-488/3JR3iN7o1bqnbLcqZlcRdLxHQe3w47q5enypDhs=",
-   "pom": "sha256-vfevf/HM+ZS2TVm2LCpIybBMk6DubLho0pTqS2fkI3k="
+   "pom": "sha256-TCztlm4vEbJ+MV2ii71Yn9FmEw6PWcj0GZZC0zJmesQ="
   },
-  "com/android/tools#repository/31.11.0": {
-   "jar": "sha256-CVvsthiTfR0qTXepIdcFY+yf/aBdYuwa/2qbrnAdOdo=",
-   "pom": "sha256-DvfKbaaNygrPmGMeI0yC0PR5Ra8fHVdnHGxeV9Vv7B4="
+  "com/android/tools#repository/31.12.1": {
+   "jar": "sha256-Tt49yWVrpMuHpVfwBzRnr4KSYiaJuoUJH/tI7I4Gw/k=",
+   "pom": "sha256-hihn9gmg4q7HGeOUa16/mmS7R4pQsx10vmQIQG43v1s="
   },
-  "com/android/tools#sdk-common/31.11.0": {
-   "jar": "sha256-RvRkUiLTk8ETG+Hmb9wL4NpNfyqzxopygwg2f5nzvfI=",
-   "pom": "sha256-ekG4TV10Iad3e6OmNZMbMMV1lwV63bkrVkTHL6pTryE="
+  "com/android/tools#sdk-common/31.12.1": {
+   "jar": "sha256-RruNPkkpFFavjrqg79LtIhCLvhgcPQn2eEuADu0wvio=",
+   "pom": "sha256-3O9DipRQczxiuXy0DjwdNJJXNMdzP05sr8Tm1Z7IyjQ="
   },
-  "com/android/tools#sdklib/31.11.0": {
-   "jar": "sha256-0jYEUIEsWwp4XXykkn0CL+5VfEUTKiIOqH5t8kYMN5A=",
-   "pom": "sha256-6WAZeGqaj2+MTqC5uk8cVIKcH8UnMktfeqVVIr5wtTs="
+  "com/android/tools#sdklib/31.12.1": {
+   "jar": "sha256-Qxgd0eHBM/lIlbjgdQ+NO29klo9fIRJKnwDaI120Avs=",
+   "pom": "sha256-hlR+L98/xgkLYo7Oks3uYRudq+SbvkkPWrwIL9YR3yA="
   },
-  "com/android/tools/analytics-library#crash/31.11.0": {
+  "com/android/tools/analytics-library#crash/31.12.1": {
    "jar": "sha256-zKl6wpoTKb0xCj6DK25X9GIn5QGqUpwApj3yF8XX30E=",
-   "pom": "sha256-r+kjvgiQWdWIqFCEnfMO3ZyBdAGn5JV84kbfDBtD6SI="
+   "pom": "sha256-fgf8uExqX5QzTd9r7q6bJNVERGwbt3l2bBySEhTQ6l4="
   },
-  "com/android/tools/analytics-library#protos/31.11.0": {
-   "jar": "sha256-Lnx006VCV+ThLDm4d5zHrjDb50ipwSw2SDXFiS+Sp/w=",
-   "pom": "sha256-7qeKlFiPfROgMqIRS/BmR6yCGBL1g0eF7BoJ1ZKHkVc="
+  "com/android/tools/analytics-library#protos/31.12.1": {
+   "jar": "sha256-ZzdqAWqteYTsEjpNDnKmHCUiQPUWSDeHpDZNjm+3WZs=",
+   "pom": "sha256-R+PwGeyR0NFloz5F4Rc5UGj6GLQpjEVaiNSZed1fkDY="
   },
-  "com/android/tools/analytics-library#shared/31.11.0": {
-   "jar": "sha256-MGNVuvoHJ6sb/8q5S6S2B/jOe5U8m6INWNcrMlwajOc=",
-   "pom": "sha256-UanXMbz111Ny3fPCqe4Uy6Z0DBWIFMyA0y+WoYGAQes="
+  "com/android/tools/analytics-library#shared/31.12.1": {
+   "jar": "sha256-CMNOCfkG2EW0/Ndef6hlrbgYNDrrtbNYGmIxvcYls08=",
+   "pom": "sha256-z4TX/tUy0pfIWO+OPblyE4jFzUBZItzp/ya57XTqzJI="
   },
-  "com/android/tools/analytics-library#tracker/31.11.0": {
+  "com/android/tools/analytics-library#tracker/31.12.1": {
    "jar": "sha256-oOL6G81oJbwcOVTgogbYgIP0a7FhxlD+fImA6xOvwII=",
-   "pom": "sha256-vMf/HCkG48GSeYTwl1aIhex3zemzes9idy9AgshV3jU="
+   "pom": "sha256-fNFOZBSwI6lDVu/OuJn+nX9BsDVSMHndA6k3sfIqOg4="
   },
-  "com/android/tools/build#aapt2-proto/8.11.0-12782657": {
-   "jar": "sha256-gNgZ2tFr9IKRelfEemmtjYca1uN8z/4h3DCCATMxrBU=",
-   "module": "sha256-OQtaYe0x4z69dzUFvjhYtjYvSDos8LwY1pQ+63AaRt0=",
-   "pom": "sha256-ejgzq1F2zAJwbJS/DksTaVVF4QKBAW0+2DGmGHnGFcE="
+  "com/android/tools/build#aapt2-proto/8.12.1-13700139": {
+   "jar": "sha256-xz9ZFEfE2QD7wLCU4mneFj2V2+URSdLh74ePRwNmzis=",
+   "module": "sha256-AO3iTp+iuEK63Byd5yU3VyRXxUsumIFQOU3dRo7tmGI=",
+   "pom": "sha256-ZpLCC11D12wovSXWoK7RJWHXDv/vG5vkQJKzaj/z224="
   },
-  "com/android/tools/build#aaptcompiler/8.11.0": {
-   "jar": "sha256-XXZ95Y+IcHXBEBYivNzeweoBXSXIQBHD9vifIQKC+mk=",
-   "module": "sha256-N/RpR/BmfCvi0yDAL1KieIgiNKfn+tpe6Y9wDE9StqM=",
-   "pom": "sha256-eLw7MO1eHRuGjwZSzLq0En2okVlx+b6oZe2ScVKU39E="
+  "com/android/tools/build#aaptcompiler/8.12.1": {
+   "jar": "sha256-G1MPOQyK+2XdU3/QX8zf14AGPH/ZiXBCBkQwGJ/1p8k=",
+   "module": "sha256-JhH91WLaymecG2GC4yOi0sEe/KWi0S5Xnv3WNmHUSNE=",
+   "pom": "sha256-BAKFUXZOn4PDvE9xHLk38eNcqNN6Wd+piUmZsyXE+4Y="
   },
-  "com/android/tools/build#apksig/8.11.0": {
+  "com/android/tools/build#apksig/8.12.1": {
    "jar": "sha256-wHDtE5RinXRkGqCQb2Cy/6Hud+Y2ah+TQ39ZcXsa64k=",
-   "pom": "sha256-BugrMzgqEkmfLRqZ63k+Q5xj6RhskQ/TY9zAekWpp20="
+   "pom": "sha256-WJgWeGJfk/8P6JWyCSD1deMowd9IUhW4YTpl8P9g8uI="
   },
-  "com/android/tools/build#apkzlib/8.11.0": {
+  "com/android/tools/build#apkzlib/8.12.1": {
    "jar": "sha256-KQkclFclL5l93+r7M91lo3OtRYQBKPlFgy2Or9kRhWE=",
-   "pom": "sha256-8LFTw5o5EpPf/BUU7Rpcnz0odGFF3NyMPKkP0OI63j8="
+   "pom": "sha256-34UqrcBXJttxaoUJAX1rv/BKEEL2ensGugTMPkq7loI="
   },
-  "com/android/tools/build#builder-model/8.11.0": {
-   "jar": "sha256-kiGJm3j3GGikuRibF1wGYUzqOzXNqTuQ0hNAnzvTkbg=",
-   "module": "sha256-7s14ttJuclD2S2Zg/+2FFYTCxfaBuFrQYnRr20TcwwU=",
-   "pom": "sha256-g/1Km9OwhN1CIWdUoUESxSHfEWKzGhnRhtGSHFwpB2Y="
+  "com/android/tools/build#builder-model/8.12.1": {
+   "jar": "sha256-tczLw9MVL4HvxLmH5xMTZtHgb1WVcykZ61adI8Dkpzk=",
+   "module": "sha256-RkfjtjsUuM+VjWTZjsIRIziIVweE9vRJpBlePbDYxyU=",
+   "pom": "sha256-Z5zJ3/JkLGPShI0JD1mACBX0giiJzNoRprzaUTSnmzM="
   },
-  "com/android/tools/build#builder-test-api/8.11.0": {
-   "jar": "sha256-Uo98QTkYdqCRPZQ2cv1qlPjag3RkoZ2hBIRYWr6tgmQ=",
-   "module": "sha256-TpKTKZPSa4TecJVACk4RXYDWGlPLNyF+g2F/L2uj9p4=",
-   "pom": "sha256-YjBBJGHHtI7t/8Wg4bwwZjQNXqExjXONIy0kXuPvbsM="
+  "com/android/tools/build#builder-test-api/8.12.1": {
+   "jar": "sha256-rZmVwtqzKvY/smbxugGgJeC2F+7WYBce8fkCLq1WVLE=",
+   "module": "sha256-RlfxRcMl/rs8u+P3lPu3ASaet2fBaqHmpxX9rMwVvK0=",
+   "pom": "sha256-MY4tdFgSeYg2QrJHz8NZRmonxI+9OytJ4B1c/hIafHg="
   },
-  "com/android/tools/build#builder/8.11.0": {
-   "jar": "sha256-zy3t1TBZfiK5H4NtkLLDxHHE4bU1hagbibK+PEFhTN8=",
-   "module": "sha256-puqtnS6yH5Q7Y4f1nr+0FzMp0eOLh7KY1wCa1CE77Vg=",
-   "pom": "sha256-P4DAqaxBmaRa7BNymW7FU9rKg50GxBe+jhYlrNLgB0Y="
+  "com/android/tools/build#builder/8.12.1": {
+   "jar": "sha256-oB+qzJqVojWm0CKcyS0igWOJpzfvZwUTvvxnoRRhEWw=",
+   "module": "sha256-fCWvbjrkHw8U0P/i5gChcGXfj7dEHcBwrCATccTdoQM=",
+   "pom": "sha256-Z40x5AQ0Y+0s1pJpkjc2yLknuHcdGs4mrF5+In4uJeU="
   },
   "com/android/tools/build#bundletool/1.18.1": {
    "jar": "sha256-pzNBp5RavLDmuJccexsoAb12UAZEfKDSQ3pCYNVyzqw=",
    "pom": "sha256-XE33suMfF/IOS429YqK3hloJpJof0pMaNZ/TlOy5taU="
   },
-  "com/android/tools/build#gradle-api/8.11.0": {
-   "jar": "sha256-PoGbctcxFbYqQEo0DHV0SQorbZ54oW6sfx3vS/wcSRg=",
-   "module": "sha256-7IMDLhw/7PZHyck3F9q+4e3XRtWFmwL4F0AEy0biMb0=",
-   "pom": "sha256-6ZHYIea3dJjpliHFG909fym5122rBq5roMulEwvvgyU="
+  "com/android/tools/build#gradle-api/8.12.1": {
+   "jar": "sha256-uktVMsNqF4fmjlIk8jcKzTlpQSNLfn/+gqX0eI2J7fE=",
+   "module": "sha256-lxUl1mFonEjEjfg4NkZtgnysiu7k0ZX31btq+cQYRzU=",
+   "pom": "sha256-Sxrkb7JoHdbuSmO7VRH5OdtcfVw8Nft4vqbZC6CCE+I="
   },
-  "com/android/tools/build#gradle-settings-api/8.11.0": {
-   "jar": "sha256-5LruQeH/ZxdWe75gQjTH12iBH02gfy65m46a6ME0+CM=",
-   "module": "sha256-OqBaD2nPi/Jowui5sbuX6X/DcZJVBhX0pvtwNwHFbp4=",
-   "pom": "sha256-gFbPEvAMn1nqOgYVssm3w3TC39X/oCN1ciUrvmFmj9U="
+  "com/android/tools/build#gradle-settings-api/8.12.1": {
+   "jar": "sha256-FGGlj+ZyPiyv4twoOKyNlhOF5jnM4/9a9FdU1V0GvE4=",
+   "module": "sha256-EyLPQN0TCYmfmmrdPvVUK1MVV3p2Fe0pkcyOEY6SeFA=",
+   "pom": "sha256-bwzGlXpRe8zh24qtQg3qaieKa0Jyvd0pJtmHSXTQs3k="
   },
-  "com/android/tools/build#gradle/8.11.0": {
-   "jar": "sha256-Nk2Znm57SzNBPKYxyq3ISBWe0M1XH2twlEoFNrdBwQA=",
-   "module": "sha256-0txp+79xmaXFWAE0a13x/HaWJI9cvjRsWLxWBaMduU4=",
-   "pom": "sha256-Ze58jjjKcJ9KQwuxtm24BxBWPpZJzgCIlccApVfhaLE="
+  "com/android/tools/build#gradle/8.12.1": {
+   "jar": "sha256-v3A+jZLFmKc3ZKTOmgb2Cg3d2YNP+QqM4eXhMItQo3o=",
+   "module": "sha256-LueWKT4bwBpajNs/PXcSEAj3IApVtXfn1dwLRokh6Pc=",
+   "pom": "sha256-sH0ZIEaLuH9Z+LLAMHEffzF4y/stzoC6JMtvwz2VD6A="
   },
-  "com/android/tools/build#manifest-merger/31.11.0": {
-   "jar": "sha256-mFivacd7q2qT2y7OPkTgjz9CIhGfFFDj9oL4pu6xWus=",
-   "module": "sha256-EjmWxyxmh9dH1aByyRgGxC6MPcH/Xvn8Ih5r7VSkZ2A=",
-   "pom": "sha256-WxfQdR8pczeHc2DjqshxCwrzhi19LY4JMb8K/ej/evs="
+  "com/android/tools/build#manifest-merger/31.12.1": {
+   "jar": "sha256-kLwm0BRTWbA9fJQWP0ZSrwo35NuPsvq/M47YbKT75hM=",
+   "module": "sha256-6rDO383GGX0YWidjm+YmgQ222ALREZzjvfAiMQBOX/M=",
+   "pom": "sha256-a0NqmJzjcGY1aouwjWrwhUHNUHUIrjiIi76DEM2dNs4="
   },
   "com/android/tools/build#transform-api/2.0.0-deprecated-use-gradle-api": {
    "jar": "sha256-TeSj0F4cU0wtueRYi/NAgrsr0jLYq7lyfEMCkM4iV0A=",
@@ -818,57 +814,57 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/31.11.0": {
+  "com/android/tools/ddms#ddmlib/31.12.1": {
    "jar": "sha256-g5lX+WEQBxPqDu1iioaEzDmqR5Yxw2JJeT5t9+DNY9g=",
-   "pom": "sha256-jj+6/3DmvZW4NQCm6F7A/JUlhweOBV/n1FsFl+fgP00="
+   "pom": "sha256-4lyGu63q8UZyqtVhiiLzxrUJg9jN5Eo/PDkBJdfFRrw="
   },
-  "com/android/tools/layoutlib#layoutlib-api/31.11.0": {
+  "com/android/tools/layoutlib#layoutlib-api/31.12.1": {
    "jar": "sha256-0GvGUCR2MqSk5llrhzEgGfRekAJnxUdsR6W/puP9MTI=",
-   "pom": "sha256-wX1CRCI9RknIr0jaYSY7G+NYNv/idvf8gJuWIkZZvv4="
+   "pom": "sha256-dk21CpI1rQiW4HQDSPz29vh4u6TlaMHPB/DTu7KIjcw="
   },
-  "com/android/tools/lint#lint-model/31.11.0": {
+  "com/android/tools/lint#lint-model/31.12.1": {
    "jar": "sha256-hDZKm/DyNFQdZo1CMYIhUW/Tpyc0Jb7i7huzZ0yOdyM=",
-   "pom": "sha256-gaR9PjmP+MBHLwpHlZRP6b8es+YLCG5/umqyhU5Nn84="
+   "pom": "sha256-ruSt1ZuF2rghi7Aleu4Yfx3RNf8J8zrodqTpMvUJgY4="
   },
-  "com/android/tools/lint#lint-typedef-remover/31.11.0": {
+  "com/android/tools/lint#lint-typedef-remover/31.12.1": {
    "jar": "sha256-Sjujur/Xnm/Ge872R/tOz+r1m0gbEI98LrpNHFxt6o4=",
-   "pom": "sha256-Cbl8bxBvSywU9bbz079EXQzXwGlpXKNKNosc0NVQgus="
+   "pom": "sha256-EsF1c6mJnN0vJFMPOabaRM2RUqlV2rPPYKPZ3sCEQPI="
   },
-  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.11.0": {
+  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.12.1": {
    "jar": "sha256-BHrs3WbhBhN/d6UsRC8bg9t9boSWiZgAJR8gbH853mU=",
-   "pom": "sha256-ci8k2qAx+nbp5EgHLPoZsEZAqS0jI5PdZTwiZAdlneA="
+   "pom": "sha256-rHjCekD4xs97ah+A3yQ4fQNbtMbQ6XG0xiAuih3Qk1g="
   },
-  "com/android/tools/utp#android-device-provider-gradle-proto/31.11.0": {
+  "com/android/tools/utp#android-device-provider-gradle-proto/31.12.1": {
    "jar": "sha256-ZagpFgS/3h9vdcqFMqOBQ57IH9lY8yeCqwBH+2HZp6E=",
-   "pom": "sha256-rUnay54jM4GngZov+eFjsmc+T+VHquEbeb6XdN8fqFQ="
+   "pom": "sha256-vCeYaBVZPkje+BX9j5619/geQFdAL45nMdjFsYoVF14="
   },
-  "com/android/tools/utp#android-device-provider-profile-proto/31.11.0": {
+  "com/android/tools/utp#android-device-provider-profile-proto/31.12.1": {
    "jar": "sha256-PnsJj24+yuMbb3kJw0O07AmqGNion0G/kgd7pLBW9FM=",
-   "pom": "sha256-QmymPDj8CuvPEnzlfHaz4Wjmt3nwFgvR6VUzT09JOlk="
+   "pom": "sha256-bQScpUJnsph9kUZNZ3cZn1wcUJxcM3NagRHx/S87HUE="
   },
-  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.11.0": {
+  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.12.1": {
    "jar": "sha256-a6fmrCII10wbtfHRRkq6/GpF2HELIEVaLcAq34cmvIM=",
-   "pom": "sha256-Oha8JbdkGb3JJr6FbZaTnjME22E7uSdPFOdgBhqdAVg="
+   "pom": "sha256-lzjKw8yrlOqfvA9+Z9bdDZdUYFHKv5i9/FAKTmxWmhY="
   },
-  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.11.0": {
-   "jar": "sha256-RXBdYbIQBuhTPmz4q3lYp95t7KzmjtbAnbit4SFthZw=",
-   "pom": "sha256-LyoAyxc1piFEmm1+meU/CcaSA/8SM7wfCPYcAde11AA="
+  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.12.1": {
+   "jar": "sha256-TythBULpGjWjlrBDaKeEA25CuHhwIUYFULmjSVu4JFs=",
+   "pom": "sha256-0X7hfQ2l34nQbinLSmMZJfqRzpOYWdsrwx1YiSoYU0A="
   },
-  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.11.0": {
+  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.12.1": {
    "jar": "sha256-+oZxmj3F3kZffgwCMYRBTCf4/VOjT9VXKJwL9t80AkQ=",
-   "pom": "sha256-JEuGq6thHpp6QVcan6WfzSF+PAqL2yP4CTeQi57ssRE="
+   "pom": "sha256-zn009lghOuGfOQJXUL2r4ufcW6xH/Fu+hrlZtbjv4L4="
   },
-  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.11.0": {
+  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.12.1": {
    "jar": "sha256-pPNKrg+f+gJtv3FRQ23XrlO+y3JiK0DyxHnKyJQ9kxk=",
-   "pom": "sha256-LRnCJ9hVD1KyvA/3lFFcJYfu9bUV8x6QFx2E4qaKKPo="
+   "pom": "sha256-VYK27fk7nEWHvDQahq0gpRKTFrlnEiZbdLBLSLPs6Q8="
   },
-  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.11.0": {
+  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.12.1": {
    "jar": "sha256-wfbrus2tVZtu/k6qKVYVUrMxVjlfBpzZcD/aCcRi3qY=",
-   "pom": "sha256-hXogYRjeW3HTJ4baEEFRVgQ6Y8s6J/ZnHQqx550miyU="
+   "pom": "sha256-5CZoQl9SbfmVdbMcWL8UPOQ+wtXsfkLV6DIKbHvkO5k="
   },
-  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.11.0": {
+  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.12.1": {
    "jar": "sha256-1Cm5MS3/oFAzgdHuGxipmb2QHnRWYSsvtIxqXVosr4g=",
-   "pom": "sha256-sY7hGE3urySMtAyA3xu6+Z59QGOkwVepym9DQtvGZi4="
+   "pom": "sha256-iIWcDrlrH/lFNvM/mJ/UFZb+Kz+0Em4DCcVFuu2LQH0="
   },
   "com/google/android/datatransport#transport-api/3.0.0": {
    "pom": "sha256-FTe+vUTaLrfjvnP8QlnhEW8qaKUwX0/iPGzqmm+E95E="
@@ -882,35 +878,35 @@
   "com/google/android/gms#play-services-ads-identifier/18.0.0": {
    "pom": "sha256-T7byzYsik6Sujlx1It7Qg4Dsj0/KYP5Fg4f1qvTUhGo="
   },
-  "com/google/android/gms#play-services-base/18.7.0": {
-   "pom": "sha256-aUgeRlsCsMcurtWKy0MQo63h+n2DBTXRNGo86NKQpjg="
+  "com/google/android/gms#play-services-base/18.7.2": {
+   "pom": "sha256-gyO6xQTEJbanm4DM+nKjandXfnVOQBr81mpGQlj7rxs="
   },
   "com/google/android/gms#play-services-basement/18.4.0": {
    "pom": "sha256-Bcp8Cs4NYmCTH5ftMsYM5ZgHH/Vg0/pE9J5vBpXStoc="
   },
-  "com/google/android/gms#play-services-basement/18.7.0": {
-   "pom": "sha256-HsWALpq1fXFyGNOKrKiBrSx7fWOaJuwaOSMxF257p/0="
+  "com/google/android/gms#play-services-basement/18.7.1": {
+   "pom": "sha256-Bz9zJctDBQonNnp0A0i9sqR9WpHCBaBwAmeWWP3CJGg="
   },
   "com/google/android/gms#play-services-location/19.0.0": {
    "pom": "sha256-zOYKDEJQ5b5tM/RlBbpyaQSKaNR4hiyHv3Ycae+E2j4="
   },
-  "com/google/android/gms#play-services-measurement-api/22.5.0": {
-   "pom": "sha256-qtuWUqLgaMVw+khRkJ+VHprA9pZb0TDVtouQDwFVE00="
+  "com/google/android/gms#play-services-measurement-api/23.0.0": {
+   "pom": "sha256-5+xR9imcMKArnTUS02ZkgBnwTkIf1VUw5m/u6iURnZE="
   },
-  "com/google/android/gms#play-services-measurement-base/22.5.0": {
-   "pom": "sha256-o5FaYtA8j6B0G5m1/sdQZY+ayqodgU43tXhk2N8REwI="
+  "com/google/android/gms#play-services-measurement-base/23.0.0": {
+   "pom": "sha256-qmF7u5yuM4RgYt0/shUPuZy9Qp1C90XEvfVdQmwnkDg="
   },
-  "com/google/android/gms#play-services-measurement-impl/22.5.0": {
-   "pom": "sha256-YuD/dmruQqbeDlvMr7HdcUx4spyjdW33oiJ4gKw7VFw="
+  "com/google/android/gms#play-services-measurement-impl/23.0.0": {
+   "pom": "sha256-AUYMQkOE0xy6WQ3QuYlR/eLgHIYSig5dNUzMAaVfcZA="
   },
-  "com/google/android/gms#play-services-measurement-sdk-api/22.5.0": {
-   "pom": "sha256-dT+ZbrBg2wu9eYXLx8ZcIS3wAAiDtNi+N+iQqX1D/KM="
+  "com/google/android/gms#play-services-measurement-sdk-api/23.0.0": {
+   "pom": "sha256-speoQioIxOieMPdCCcHdgHzdbWTzhFBzcTVDDiBO65k="
   },
-  "com/google/android/gms#play-services-measurement-sdk/22.5.0": {
-   "pom": "sha256-GINY/gaRZHNBHCYeSxwxqIrwEldW5/CMsmjOHjs7vE0="
+  "com/google/android/gms#play-services-measurement-sdk/23.0.0": {
+   "pom": "sha256-xafZGVEpD/F1s/oW2+nIABep2QXHTYamR/bBlfdyXqw="
   },
-  "com/google/android/gms#play-services-measurement/22.5.0": {
-   "pom": "sha256-uGy1w0LOQ3D8hfLlN/ztF+BXMDAVMWDK+Erm8R5RtC8="
+  "com/google/android/gms#play-services-measurement/23.0.0": {
+   "pom": "sha256-2Bej5W2LsLiWc6q2QdT/JZlhfULMWZU9R287oslPeus="
   },
   "com/google/android/gms#play-services-mlkit-barcode-scanning/18.3.1": {
    "pom": "sha256-QbW2a8X1FAnADmJ/zDG1WSB2s09Xo2S9iaAcCtlpARE="
@@ -924,8 +920,8 @@
   "com/google/android/gms#play-services-tasks/18.2.0": {
    "pom": "sha256-a5nEioldFV5Yq87mbMIhRtuDq9XYTK9sj3oq6psbzSE="
   },
-  "com/google/android/gms#play-services-tasks/18.3.0": {
-   "pom": "sha256-QqhXK+gsFBiw0nmyH5HCkN/VIM13AdKXqAWXF4u09bY="
+  "com/google/android/gms#play-services-tasks/18.3.2": {
+   "pom": "sha256-KOUpZpypFrcRhKfaWC12GephFqayhz0rGiPC89neHNo="
   },
   "com/google/android/gms#strict-version-matcher-plugin/1.2.4": {
    "jar": "sha256-3xtItno8X+pyZ+nlHSDeR1eBi26O1XZITHTJbqKVEgA=",
@@ -944,55 +940,44 @@
   "com/google/android/play#review/2.0.2": {
    "pom": "sha256-308kkM3bZR/754TIxbl57GmZa8aHynzWeMfV9lsol+g="
   },
-  "com/google/firebase#firebase-analytics-ktx/22.5.0": {
-   "pom": "sha256-Ja0jCyb07RqrylXAVXLgDo+px2Hrjkz2aYyJI57YxzM="
+  "com/google/firebase#firebase-analytics/23.0.0": {
+   "pom": "sha256-Ae6N/Zf0sTXTqjuPQfff7NVQcJqmBnY7pgju72FYmyY="
   },
-  "com/google/firebase#firebase-analytics/22.5.0": {
-   "pom": "sha256-rbTmdQMtspL1TBiclAqnlu2DJgtcsZfVTWt/v6qvf2U="
+  "com/google/firebase#firebase-annotations/17.0.0": {
+   "module": "sha256-Z19xdCWZ2MpuhuILly/DQ5dVpMYDEI2FUl8qrPrbIzc=",
+   "pom": "sha256-eskt/D+7321oyAaO38R1BejHN/7liUZ4jPFBSMF/dtI="
   },
-  "com/google/firebase#firebase-annotations/16.2.0": {
-   "pom": "sha256-CFsRHeSXHLO5OP+QAMyAeQEE/WmlE0doTftybmnoUko="
+  "com/google/firebase#firebase-bom/34.1.0": {
+   "pom": "sha256-oyhReVY6oPd+hY7rBbvv6Ll2+90MqkCp5cd7q5PXRms="
   },
-  "com/google/firebase#firebase-bom/33.16.0": {
-   "pom": "sha256-C4HV/KMtU6f6xMV7WhE0Hcs1Wczqm7ECj1uiRQSdfH0="
-  },
-  "com/google/firebase#firebase-common-ktx/21.0.0": {
-   "pom": "sha256-wn7MtIuViBFtb9MvRle8Wd+FUAJDIpNVjbuX6YeK3rg="
-  },
-  "com/google/firebase#firebase-common/21.0.0": {
-   "pom": "sha256-EcJkYba/8lSadVT9qqWMBwVQq/RyVem9oy3SODJMxz8="
+  "com/google/firebase#firebase-common/22.0.0": {
+   "pom": "sha256-MV2rQ18HKsavNjye/9HpjbFoPS+HpgfwDVA8As2Eexs="
   },
   "com/google/firebase#firebase-components/16.1.0": {
    "pom": "sha256-gyDGcXbUFu3PWLZbLvSRtC+qE2DzzXvz2MLupCmK5w4="
   },
-  "com/google/firebase#firebase-components/18.0.0": {
-   "pom": "sha256-bm3TTUUSxzk+iezdi4KevN0x5r4skx59EQCofVaIAEk="
+  "com/google/firebase#firebase-components/19.0.0": {
+   "pom": "sha256-Rf0ej9Po1DqGiUjuMXcbeNLl/CgbdyVNkKmV4U4plpE="
   },
   "com/google/firebase#firebase-config-interop/16.0.1": {
    "pom": "sha256-IhBbGLF3a2JCIqQUmw1LfnFAYePSh3gxfy15i/n1yHo="
   },
-  "com/google/firebase#firebase-crashlytics-buildtools/3.0.4": {
-   "jar": "sha256-vskyyWmCfVu9ZYd9BTGZ5Rbh9Vxk+k4NCrF+tMXspzI=",
-   "module": "sha256-jLnZXI8Ckns1HjT3TcKlUYk+3X+IDoueh2fQ/mis5NM=",
-   "pom": "sha256-pY0pC1XTprFkj08gkR7pVrzQtnPUdCu4vjlGMjgw4TY="
-  },
-  "com/google/firebase#firebase-crashlytics-gradle/3.0.4": {
-   "jar": "sha256-nR2LYlEy7t8VIedW34+wL73yNSVdC95PSAHxyELFppo=",
-   "module": "sha256-8Bi2qxjl4bg4KPl89XWBXnHYeoiEhcFDK072wUSALEM=",
-   "pom": "sha256-iBVTk6QUfToPLIXAUVdcgg1ixlLcGHzbypkUMVbcv+g="
+  "com/google/firebase#firebase-crashlytics-buildtools/3.0.6": {
+   "jar": "sha256-KL1BJZ2sj8cgDWKH2Or7hov4UTO6vmmi4tTn0mTKo9E=",
+   "module": "sha256-K6eSGcAh0wZEJFdtqxFnqxDAqXeLWvYp2nRSiRh/dbY=",
+   "pom": "sha256-IBUIG+3Y004RkchTFIhP/9O7ZA12tr1A2h/5pbb/mHk="
   },
-  "com/google/firebase#firebase-crashlytics-ktx/19.4.4": {
-   "pom": "sha256-ijdG06Oyk2vlpdKO7p4P0We2XKd/Gj5s9KkShC/Ci6w="
+  "com/google/firebase#firebase-crashlytics-gradle/3.0.6": {
+   "jar": "sha256-UPaCMf+EcfzpCorLspdNXqGoXro182m45HbqDVV4gtg=",
+   "module": "sha256-Vx/qTssBMKrx7Fxw7OTFGkI8w3WIIig0z6DpExMBjdY=",
+   "pom": "sha256-bffzlGPH47rIU6TDnrajmc8gTeGDM7VEk741v2ygvmI="
   },
-  "com/google/firebase#firebase-crashlytics/19.4.4": {
-   "pom": "sha256-91Rbhg1JC0N/PugTERpybi4kqoj7NZE/p0ayy3ZgEJM="
+  "com/google/firebase#firebase-crashlytics/20.0.0": {
+   "pom": "sha256-qi2TNchYPgBv6cA1GJNZrXJ2JQG4M6S7IETi5FOCweo="
   },
   "com/google/firebase#firebase-encoders-json/17.1.0": {
    "pom": "sha256-yCPL7XoOdb8w/tu6Qv8cDIdS49wW7cz30PLl1stpx6g="
   },
-  "com/google/firebase#firebase-encoders-json/18.0.0": {
-   "pom": "sha256-On1ZeVp5loOvpkNZMQZsW7Y0rf69KIOgi0dl84zdPqE="
-  },
   "com/google/firebase#firebase-encoders-json/18.0.1": {
    "pom": "sha256-s6X/GjRyXyvlhsrQKvmdo3zYKbdj6cEYatzg2QhFWk4="
   },
@@ -1005,25 +990,25 @@
   "com/google/firebase#firebase-installations-interop/17.2.0": {
    "pom": "sha256-w+W9Uh+J2x3LCB/01gaTObrZSpKUGtOzmS4qislh/Yw="
   },
-  "com/google/firebase#firebase-installations/18.0.0": {
-   "pom": "sha256-E8ZMA8w8bENbPYUh48hfy8/v8i87fwF4qcpiaYHs2mY="
+  "com/google/firebase#firebase-installations/19.0.0": {
+   "pom": "sha256-edQrO12RGXb6bd91J8iF8o8Kgb1alFrZSDA2sqfPoiY="
   },
   "com/google/firebase#firebase-measurement-connector/20.0.1": {
    "pom": "sha256-exiY9N12nBHKu6lwJUbWiAEV6B191v8ra+JI7hVtyLw="
   },
-  "com/google/firebase#firebase-sessions/2.1.2": {
-   "pom": "sha256-tvW0izoSECpVsrp7jVJQmnIgb82w13qiz3krMC042vU="
+  "com/google/firebase#firebase-sessions/3.0.0": {
+   "pom": "sha256-UfvrbFOxJBDN7JBAARdh73Aj0EbK0BmW3adOx8GGhqE="
   },
-  "com/google/firebase/crashlytics#com.google.firebase.crashlytics.gradle.plugin/3.0.4": {
-   "pom": "sha256-iFfEwc6gbfCcEwq06gHLE6aowrRuxKcrefPQuxk09OY="
+  "com/google/firebase/crashlytics#com.google.firebase.crashlytics.gradle.plugin/3.0.6": {
+   "pom": "sha256-TcBqs+b+SzIGnYHDWGN3AFOKK8f6Z45TDpNS3VqCkB4="
   },
-  "com/google/gms#google-services/4.4.2": {
-   "jar": "sha256-M6xbjCDHycyB6JjZ9Ncvjl8Xo1UFGCaDzYFexpOS7I0=",
-   "module": "sha256-tom98xESY+QuQd13QS5i2ekNttWrm+sYeA5jNF5G6Sc=",
-   "pom": "sha256-a76JZLzWRJhZBaoRsvY7iHgQ7gFK13cSY9KvFxTQLrk="
+  "com/google/gms#google-services/4.4.3": {
+   "jar": "sha256-ZlEmXQzosprc07YMCtp9oRaDaNA/cyjaNnW7qPSd7+E=",
+   "module": "sha256-mOvEoXUKXN7ahXNF2fs6yZVpIF/YBJQ73RSDFqkHeeE=",
+   "pom": "sha256-V6W7qnBpGUdVLUu0kEqc/sugX3avzZhWRQZjN9P1p34="
   },
-  "com/google/gms/google-services#com.google.gms.google-services.gradle.plugin/4.4.2": {
-   "pom": "sha256-Ek7V66l1JrYW7Kc6w4LRwbm/5R66UttX1nGFSkDBgdw="
+  "com/google/gms/google-services#com.google.gms.google-services.gradle.plugin/4.4.3": {
+   "pom": "sha256-szfrFr7ac6wigckAu1R/2yPAg8ELIStMdjAdZKptgcE="
   },
   "com/google/mlkit#barcode-scanning-common/17.0.0": {
    "pom": "sha256-9cr4tnCn8EjBPuY3U28h2lK1m08iGAgd8yCYam4607Q="
@@ -1042,9 +1027,14 @@
    "pom": "sha256-O7RSgN8d0clrmgFySmFFZrfWDTNFP81SwsdB+ZmcOk4="
   }
  },
- "https://jitpack.io": {
-  "com/github/AChep#bindin/1.4.0": {
+ "https://jitpack.io/com/github": {
+  "AChep#bindin/1.4.0": {
    "pom": "sha256-rB5C9SQGEU19Im5mOMCnXysW+Sli5U2P0G2gZkjcOhI="
+  },
+  "Kyant0#m3color/2025.4": {
+   "jar": "sha256-pJ5eHb23YuhGtz589nwhNtlhy+rTE/uj2A8cgnEk6Ic=",
+   "module": "sha256-Zv65e3Fwu1rQXn9/+pRub873r8gelGJJV+fKCjicnjM=",
+   "pom": "sha256-rvCYjtmRCl01BRtLRLgWpc6DNQrXyd8WBbqQVr/3ZFc="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -1072,8 +1062,8 @@
    "jar": "sha256-05mSkYVd5JXJTHQ3YbirUXbP6r4oGlqw2OjUUyb9cD4=",
    "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.2.0-2.0.2": {
-   "pom": "sha256-Awt8WJILvYtxsouoASiiJkzm2zBZbBR3uO3yqGagKdk="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.2.10-2.0.2": {
+   "pom": "sha256-T+2FknJHkOtvEoLC5rmqijStYFrs4iX4FTd/ks3QjeU="
   },
   "nl/littlerobots/version-catalog-update#nl.littlerobots.version-catalog-update.gradle.plugin/1.0.0": {
    "pom": "sha256-GYyQmAuNNhqUfOxCqqunYrNdonBkZ7QktyWucwiPhrY="
@@ -1098,8 +1088,8 @@
    "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
    "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
   },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.9.0-alpha03": {
-   "pom": "sha256-7yv4AbRLZ9pu2jJsRBHPByRxySJi1Du3YhJv/74Y6wk="
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.9.0-rc01": {
+   "pom": "sha256-8oCiSG0FETN2v+hnUEuQ2VEkL9DFwBi2UcC+tcTa6eA="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
@@ -1205,26 +1195,26 @@
    "jar": "sha256-oTtziWVUtI5L702KRjDqfpQBSaxMrcysBpFGORRlSeo=",
    "pom": "sha256-724nWZiUO5b1imSWQIUyDxAxdNYJ7GakqUnmASPHmPU="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.2.0": {
-   "pom": "sha256-/PjWqrmCUof4NLw2FtA08+36m4yxrhIr7pOZcPs4n8Y="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.2.10": {
+   "pom": "sha256-sTdIIkfEScNvyZrspHaNGQ6mFgA4oX1SiMVTAmTZlZM="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.2.0": {
-   "pom": "sha256-kALsce2lmj+9LC/mUmCaz3lOCHEbETyXdeZHrzdyOqo="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.2.10": {
+   "pom": "sha256-Ro1BPeXbtAYyq0jQ2fkZ2+s6Jc8GfWkWFI4NJNyWpKk="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.2.0": {
-   "pom": "sha256-aLQJ3YH9kBMXhLcBP7gFB+tVkOWoYsra32AGU01n0ME="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.2.10": {
+   "pom": "sha256-aX/ipQv31kKnJiZXDqwYXvqWPK35mx6CoTJhnv90nSc="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.2.0": {
-   "pom": "sha256-Mdrm+qWFL2BmZ5hJSZqeKPR24IXZrSwSEdwzQFlDhMY="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.2.10": {
+   "pom": "sha256-bEpk94/uJ/Yk21IBWbvmxmgC3AV30d1TAMAPloAJcfo="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.2.0": {
-   "pom": "sha256-91hYRP+HSUQVgBJIhBVIr15JTORLi/I0ngJ0N0Gg6yo="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.2.10": {
+   "pom": "sha256-I3qJY5hoSgG2/F550Xp6gPOzz8/VIcwMCMIsbMUP0LU="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.2.0": {
-   "pom": "sha256-PJflge73mRMcPp0HA6r0gvBpCjN6tfGb4s82IA80RHE="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.2.10": {
+   "pom": "sha256-5tQYvuGP11dJj0jVHUKcDzO43o8DpC5fhFBWJyAx2/k="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.2.0": {
-   "pom": "sha256-8FlQFQfX64VZTgFOhnL4CYk7eDHDVgow0+GkStxC8OQ="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.2.10": {
+   "pom": "sha256-RTutjQzmH0FHwwdDEkMfc2f7Ioj/gO+k3xWdEHVWi5I="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
    "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
@@ -1234,13 +1224,13 @@
    "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
    "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
   },
-  "org/jlleitschuh/gradle#ktlint-gradle/12.3.0": {
-   "jar": "sha256-alRfYdVA/Dn0v2HOhwzeoe+k5dIh0D+4Jxz2UZ8M8l4=",
-   "module": "sha256-FRP0XReCiy/3wZj3db489QqxUAlgYfBJzILy4LwDQLk=",
-   "pom": "sha256-eJGNQMkiaMUUJpmVFk2p5dUymjCnC8eLzlaR/kEPRAU="
+  "org/jlleitschuh/gradle#ktlint-gradle/13.1.0": {
+   "jar": "sha256-CALfWFu3wo8Wa/ICNocIGyxgGto16tOsPe0kejCJnv0=",
+   "module": "sha256-4cnCTA2MRH2qo26OGqlc+iaK/nugOUUnBI1Tx92r/BA=",
+   "pom": "sha256-FDyk1qAQ5tBCFutj2IbywYV5vRn+up0xT507RtE70FY="
   },
-  "org/jlleitschuh/gradle/ktlint#org.jlleitschuh.gradle.ktlint.gradle.plugin/12.3.0": {
-   "pom": "sha256-yL4/A0jEnBKFMYuu2LM2Zw4+F82YJCDAf0wmLpf8zFk="
+  "org/jlleitschuh/gradle/ktlint#org.jlleitschuh.gradle.ktlint.gradle.plugin/13.1.0": {
+   "pom": "sha256-NGnjl+VFVqkpOpoXHkEzhDXLMYUhVOlysX9gwRqBRX8="
   },
   "org/sonatype/oss#oss-parent/7": {
    "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
@@ -1530,25 +1520,25 @@
    "jar": "sha256-OfNnW5EObpuTgl+ChL7J9K0wRM0gpvfI/54vhpXr8h4=",
    "pom": "sha256-6oYs472WzLjKNrjp57rvLaP7v73CVrrqqMioc5EQdOc="
   },
-  "com/github/skydoves#landscapist-android/2.5.0": {
-   "module": "sha256-DhZga6tpFXWFAk1WcfU4dGujWNFkbLesK0WRnnmkj98=",
-   "pom": "sha256-bMAPADEY3rhS8yyawqLmavBxmEzVmqMYaSxFnwCsHxU="
+  "com/github/skydoves#landscapist-android/2.5.2": {
+   "module": "sha256-YmhywJ3EQF8lcmjDNv5Av8kCXPJg6o6o63+qXojeZMQ=",
+   "pom": "sha256-6BGYAvQ/brkd73zZY4sYL+YNpcRrOqN/r2hLCjNFzeA="
   },
-  "com/github/skydoves#landscapist-glide/2.5.0": {
-   "module": "sha256-xLYTbuIbYBYtoiNum7tKu8S8IlJhp+3scdksAz/5BjA=",
-   "pom": "sha256-G9+wMYnwTnci2u8Y4Amh40TFLvbKrpWiInhr2EhKwfM="
+  "com/github/skydoves#landscapist-glide/2.5.2": {
+   "module": "sha256-7aEVo6/E9HRwA6b1bET0lDXFaBg/hIgj7sVEFs0BTrs=",
+   "pom": "sha256-oVjPl7LVUBMQYJ3qw3zsm04It4IUSysqLNst64S74g8="
   },
-  "com/github/skydoves#landscapist-placeholder-android/2.5.0": {
-   "module": "sha256-oovGTiVvDqAUyqvum+XFEgUaKrBC8rvVEu0zQD5qzn0=",
-   "pom": "sha256-GS6mEziVG4D7YKzkluY4ZApsosCl31QzpInQCYnYoGs="
+  "com/github/skydoves#landscapist-placeholder-android/2.5.2": {
+   "module": "sha256-3SfqI2M5gt9CqHmUy2U7CIdwUdWbfs+ZZSTBQpuVfss=",
+   "pom": "sha256-4T/Dd6jCSu1UHP+sl9xa3rfSio2M/MnGO8rLuVxderY="
   },
-  "com/github/skydoves#landscapist-placeholder/2.5.0": {
-   "module": "sha256-p3W1VB4eEdzFLcnZ7rfJMRdYO+STR0Y9xIa9O4vwU7w=",
-   "pom": "sha256-HfCcEARJb62SNpAy8+4eunNN3eGsbIsaQb0UlLaOkeU="
+  "com/github/skydoves#landscapist-placeholder/2.5.2": {
+   "module": "sha256-GSVaQhRwSXRyzvF4S4G96XisPmXth+8zrUdqhQnNlW0=",
+   "pom": "sha256-XEJKYl8bpNzYxyBus931KNMIfvHTwkrhJadxS7AfTMk="
   },
-  "com/github/skydoves#landscapist/2.5.0": {
-   "module": "sha256-2o/Ks8xb6jx4R3SyCH03QcY8nW8JNyGwY304K9bP+zQ=",
-   "pom": "sha256-5vtcTi4VQQIJCWBci+1tzjc1JWdEItHzmsImZjzmEog="
+  "com/github/skydoves#landscapist/2.5.2": {
+   "module": "sha256-nQ0g+QS4LvpYYW3O9Ioyw3HKwE/x9LuGYfgMFRMYTfI=",
+   "pom": "sha256-E5Rx6eHau+k0lPp8g++zzlIrC2ZvZ0HemFVMNWDh6Ko="
   },
   "com/google/accompanist#accompanist-drawablepainter/0.37.3": {
    "module": "sha256-M/O1/0mKSsp0U3Nccx7zo+X3FBkdEjKijeg/dtNC1VY=",
@@ -1602,36 +1592,36 @@
    "jar": "sha256-8d0j+K40qOkTZnI5kerQ1kmdGj6RY85VDCALAtdqhys=",
    "pom": "sha256-JlupWajhPDoGEz8EtTkWnBAY2v/U0z9TxFOrTLOG9XA="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.2.0-2.0.2": {
-   "pom": "sha256-Awt8WJILvYtxsouoASiiJkzm2zBZbBR3uO3yqGagKdk="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.2.10-2.0.2": {
+   "pom": "sha256-T+2FknJHkOtvEoLC5rmqijStYFrs4iX4FTd/ks3QjeU="
   },
-  "com/google/devtools/ksp#symbol-processing-aa-embeddable/2.2.0-2.0.2": {
-   "jar": "sha256-9VDzX6F6GFKRazyAGvRFjM2SRINsWu/n9Dh4xAJTVz4=",
-   "pom": "sha256-qZFWUgLy+0+T8VGdRAmfo0TIPMx+ZfWzHupPCvZCl5w="
+  "com/google/devtools/ksp#symbol-processing-aa-embeddable/2.2.10-2.0.2": {
+   "jar": "sha256-9YjSqCxG542c/JqkwRWc8ppdeJW3V7Jr3kE9ueMQ8gs=",
+   "pom": "sha256-6PrlqKS72yXA14QsXtd+a7nUB2qjKFvuhzAj8dx1v1M="
   },
   "com/google/devtools/ksp#symbol-processing-api/2.1.21-2.0.1": {
    "jar": "sha256-ayE0FIw7yenPnPI51FAxohzXiZVqIVktGjIx/orjCa8=",
    "module": "sha256-FOy0d2qAcehhKYMzGUMTmbKmnm6b/tyymSU4vaymz8A=",
    "pom": "sha256-ITlIj5MwvlkbT6pX4bgdH7qDaWi1HwBx8JRJ4+0J8sE="
   },
-  "com/google/devtools/ksp#symbol-processing-api/2.2.0-2.0.2": {
+  "com/google/devtools/ksp#symbol-processing-api/2.2.10-2.0.2": {
    "jar": "sha256-WI0XxOqYKxECjCyCyx1zANJpAjqAaACfmun7LJwgxtk=",
-   "module": "sha256-e1kc4hav87nvLcW6YaJILf2yCoCguHKqeBfiF6GUEto=",
-   "pom": "sha256-LpHIxMD1CeqgyvTHvGSQb4xThDGEtQ2vEZzhTmnDU50="
+   "module": "sha256-lupXel8S2WilbRsFA+qItTpAMHruaeslKTU95K9druM=",
+   "pom": "sha256-gOUlWqPkLF8zxm8pRVUoJtS8JUFN88a3tZlnASllR4E="
   },
-  "com/google/devtools/ksp#symbol-processing-common-deps/2.2.0-2.0.2": {
+  "com/google/devtools/ksp#symbol-processing-common-deps/2.2.10-2.0.2": {
    "jar": "sha256-PWQhgL4YRkbs6cbnGEkA2S+E+AgNq4OKbbacD4rN1uk=",
-   "module": "sha256-/rMB8m3ZJ3h6KFOGTCqhbBH58tKM8A7Nr5mLvZSpBHE=",
-   "pom": "sha256-5NfdClANTlkifctlfc6QkXuEqGOdLx/Ji77xxXre0wg="
+   "module": "sha256-0NX38d9NyFF/tXFYrLSOdUYRyXTTEqX47e0SXGYfpL4=",
+   "pom": "sha256-2rNtjr4AKghmSp3zmhUIec93P/G0rGvGpzBdk5plNzk="
   },
-  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.2.0-2.0.2": {
-   "jar": "sha256-DhsXnkmhJCdkulr/OJSjYBv9jQbFk8U/B4Tl6rfSgNQ=",
-   "module": "sha256-/sbV+uNusZSW6M9ByiD8rI6HrpKjfbubj8ed/5zrTik=",
-   "pom": "sha256-Bf3JBIew+Bk3iyS/iZ60AJfG0BXFq/jvipe13vujm8U="
+  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.2.10-2.0.2": {
+   "jar": "sha256-HvOaWiXnWXGcE9/9It0YlXmrzC/yWen4K/GSjrxSuxY=",
+   "module": "sha256-RnwC59N0K2Zte/tZrybSRs50EvuO9ZKHUu+mtfyZ+Cg=",
+   "pom": "sha256-FP72WLwChqvXtKFIB5WI9zVNIO38Kt4OZdA9Nkaqags="
   },
-  "com/google/devtools/ksp#symbol-processing/2.2.0-2.0.2": {
+  "com/google/devtools/ksp#symbol-processing/2.2.10-2.0.2": {
    "jar": "sha256-P3xAhFT7NGkcRjyhu/s9DLyuzjwWiaZf/7IHyzJj0s4=",
-   "pom": "sha256-2vLS9bGuonFklT+wUdZSZz0LoGEwM49oJjw450DRzV0="
+   "pom": "sha256-M4H0cjExD16zbhHD8gDCzPmkHOnHilUCJlMpmA/qX7k="
   },
   "com/google/errorprone#error_prone_annotations/2.11.0": {
    "pom": "sha256-AmHKAfLS6awq4uznXULFYyOzhfspS2vJQ/Yu9Okt3wg="
@@ -1649,6 +1639,10 @@
    "jar": "sha256-FE86771uJ9rsVdN1OyxrE8Gv2vDPBIFs21ZFiO2S8b0=",
    "pom": "sha256-9xOEnCOzSVPoVFZdzoqnlcrgwUFmEbcgwhRhMix5X4Y="
   },
+  "com/google/errorprone#error_prone_annotations/2.39.0": {
+   "jar": "sha256-ryWgTsQWGzyY/Z6MDfY9Y5ADzzCn4eAQ7OVEmLiSVX8=",
+   "pom": "sha256-tjCrKEOIZrYD8Qbge0PdhcVKmMS97oV/S7+QnJcuuMo="
+  },
   "com/google/errorprone#error_prone_parent/2.11.0": {
    "pom": "sha256-goPwy0TGJKedMwtv2AuLinFaaLNoXJqVHD3oN9RUBVE="
   },
@@ -1664,6 +1658,9 @@
   "com/google/errorprone#error_prone_parent/2.30.0": {
    "pom": "sha256-Xog0zMDl7Qxy8wbCULUY5q0Q0HWpt7kQz2lcuh7gKi0="
   },
+  "com/google/errorprone#error_prone_parent/2.39.0": {
+   "pom": "sha256-OHi7TJNnjUzWTGlC+5rCdp+qgr1hfDi7JCq5HiZWYME="
+  },
   "com/google/flatbuffers#flatbuffers-java/1.12.0": {
    "jar": "sha256-P4wIi03QSphYch8uFiUIyU2w3Yb5YeMG7mPvLtqHG/c=",
    "pom": "sha256-yyJrr1RiYHcPIegVKmqoi6FSMNc591DfSA8qZo1D4Os="
@@ -1751,61 +1748,61 @@
    "jar": "sha256-dXv+kGGTuLZR553CbNZ9a1XQdwos37A4FZFQT3edSnY=",
    "pom": "sha256-eEY5mzXHzWQqmzoADD4tYtBOs3pFR7aTPMixi8wvCGs="
   },
-  "com/halilibo/compose-richtext#richtext-commonmark-android/1.0.0-alpha02": {
-   "module": "sha256-oiu6m2uxPHjO6ZuL1sJl5tg+IrLgiqWI8Phkt0yjPsI=",
-   "pom": "sha256-RhHN9E6f67zEL8SDMk/XSD/+peSsie4yJUhLxCrxEMw="
+  "com/halilibo/compose-richtext#richtext-commonmark-android/1.0.0-alpha03": {
+   "module": "sha256-Y8v7EYEf2dcszYYS82yB3FZLsdL99V3ETZbQDuaDZh8=",
+   "pom": "sha256-4/VFfcD0BNKHbEEI9q//RM9+It2JTvd0hNsFPXHxp0g="
   },
-  "com/halilibo/compose-richtext#richtext-commonmark-jvm/1.0.0-alpha02": {
-   "jar": "sha256-s7+Tg8pkKBZDGqpnqzOD6mf1QT+o2R4TeCyT1J1bO5k=",
-   "module": "sha256-G0gtDONMIMA9CJySPkTv/X5CbzZ2dIbF347Ue29pcSw=",
-   "pom": "sha256-Lpb2PwrMAj+VyBmyx9h1Xi1+sRx6TziCZJEqe3x8vSU="
+  "com/halilibo/compose-richtext#richtext-commonmark-jvm/1.0.0-alpha03": {
+   "jar": "sha256-frqJ1buDpoMRGWN4Bf2Q1GIcyrp9vw3zXNwouOzEFdk=",
+   "module": "sha256-cUN2DAqWItiWxFlGdDi0LCRaC9gR6P2IpBB8IJh9ktE=",
+   "pom": "sha256-hDs1M1/4jJJuYxsJWUqfljFBahcSTQXQcIkSVHrKBZQ="
   },
-  "com/halilibo/compose-richtext#richtext-commonmark/1.0.0-alpha02": {
+  "com/halilibo/compose-richtext#richtext-commonmark/1.0.0-alpha03": {
    "jar": "sha256-0wgWu6ON0smuew9D8V5oPM/xjhk3/TAbSKXs2g58Nes=",
-   "module": "sha256-Uw3ImTr2TM4yQoKGdobr1qoSxrWwytMtXIGQ7QH0hfw=",
-   "pom": "sha256-zzHHeabyGDifNPG5gGbin2J5zp9ar+6x5qfxIXdDEKA="
+   "module": "sha256-GhUJL6zmiqMuql1CH1Gg3iceJ1ZOXC+enT5tcDrIfT0=",
+   "pom": "sha256-2AKiHS/LS4NZy0yWk+Fas6wS0kST7eFrwLV5QD37ejE="
   },
-  "com/halilibo/compose-richtext#richtext-markdown-android/1.0.0-alpha02": {
-   "module": "sha256-7NLPAnt/40NJC7LXZGeLzs+nkEnBN7buXXH5TEqguDs=",
-   "pom": "sha256-xaSwRyFO5ZZTzNOJCzmHz99HQOgFDu+h7PSMRo5ErWA="
+  "com/halilibo/compose-richtext#richtext-markdown-android/1.0.0-alpha03": {
+   "module": "sha256-qvaP/oINzfiO18ridXfLS6sPngEzuRGV6ss353f4AtM=",
+   "pom": "sha256-r5xa7owUHAku61X4Xoi3wIIYVBgX+xvOzBRh70H7ZrI="
   },
-  "com/halilibo/compose-richtext#richtext-markdown-jvm/1.0.0-alpha02": {
-   "jar": "sha256-Szxi1fhMNPakGUwze9qb8UdhOlZJHxFf6inFxnQSTSI=",
-   "module": "sha256-3u6k2fpnqeG2CGdZ8w4XKp4uImXcYlaYpQHRR/F+7c8=",
-   "pom": "sha256-+HdRF1bYhEny+6jB7AhAOEQ+JNFEMczdQvPI/VMFL+k="
+  "com/halilibo/compose-richtext#richtext-markdown-jvm/1.0.0-alpha03": {
+   "jar": "sha256-nbD2ZEltTPt7h2xKRSmki3MyzrZBN9klhgijERIsVUk=",
+   "module": "sha256-r7fEAhfX1JEt24TdBiQUWU2p0SPlffkAyrUUx4n+m5o=",
+   "pom": "sha256-BzIv4TQWgha1k0QOS1+/s9fAxiHGGgm2ajguC6rgvrA="
   },
-  "com/halilibo/compose-richtext#richtext-markdown/1.0.0-alpha02": {
+  "com/halilibo/compose-richtext#richtext-markdown/1.0.0-alpha03": {
    "jar": "sha256-tfFk9bx+pZkOGTtUWpIcx2W/Ayb1Nuk+KK8h1LrdUu4=",
-   "module": "sha256-4uwgUC8HZ8mFUswZssCIhsLlBA9xeL9fS759l0vaqBQ=",
-   "pom": "sha256-LV/NjWB2S90D6kiNslIjvYjd9rB7J1a8x/ZDgrrmAjw="
+   "module": "sha256-rGPDm5cRBTdhSONvfrP8lXju+Q4I5Nss39WCPxxy+ps=",
+   "pom": "sha256-b7lrnEjQDja6nNlUzq4EYtN2V2AbxiHHtFcYb3m9oMQ="
   },
-  "com/halilibo/compose-richtext#richtext-ui-android/1.0.0-alpha02": {
-   "module": "sha256-9BMyOwKzVUWutBXeW/uygpfufcoznrf5xpY6Wo4KUN4=",
-   "pom": "sha256-sA81m029iQSqfY3km4OlBz4f27pZu8I8HjaFauachJ8="
+  "com/halilibo/compose-richtext#richtext-ui-android/1.0.0-alpha03": {
+   "module": "sha256-Rk2sVypEQQAl104mweRTlXmkz3Sf8TG3jbLhBWJoFH8=",
+   "pom": "sha256-Yti2Uz2ZIMP/zn1fj+JQvXXueVb+0Bmpt/oMJw2bLEo="
   },
-  "com/halilibo/compose-richtext#richtext-ui-jvm/1.0.0-alpha02": {
-   "jar": "sha256-UFGLCGzyAbFG8h0DkxfaMX/iCa28E6o6PVZINbn1i/A=",
-   "module": "sha256-m8Dsfsa2lmyLC4+WNw7VyFDpvyGUsF1IzLy0jw82pqU=",
-   "pom": "sha256-ARHyYBFgULapd46DRitbhra2VTxUP4Qwr5gdNyWg0PQ="
+  "com/halilibo/compose-richtext#richtext-ui-jvm/1.0.0-alpha03": {
+   "jar": "sha256-e1znhlXob67FshCMbeWLpsQ2pecQUS8pNKTdjIDy/vY=",
+   "module": "sha256-ITcv89jBUxZqmi/gMkmG9kX4AdScyonm5oxB5RXRaS4=",
+   "pom": "sha256-lKbON4FQALkY+KVRKJNQlqlXd8z++WYmBnS/BOQ7CTo="
   },
-  "com/halilibo/compose-richtext#richtext-ui-material3-android/1.0.0-alpha02": {
-   "module": "sha256-uGKdWg/IzuQzO6IuNcEC9ALnpLsl/CNUY9Q8ciyi0iE=",
-   "pom": "sha256-ryOOGBwqlGMtO4U5o491nLfdR1aPVY+XB9aAgbxpl0U="
+  "com/halilibo/compose-richtext#richtext-ui-material3-android/1.0.0-alpha03": {
+   "module": "sha256-11yivUDbS0hrWWT2vb9ktKgGEkNWw+D2CSuC6ptsEe0=",
+   "pom": "sha256-QS7SpzvIMjrkE8M1gzc+lSGWt+esRZrafwxGcaTcZqw="
   },
-  "com/halilibo/compose-richtext#richtext-ui-material3-jvm/1.0.0-alpha02": {
-   "jar": "sha256-ORdIoZea5k04/lC35mSLs2pki9oYD3VhwO0owNMcMgI=",
-   "module": "sha256-OB8qoa5LfeN0imFbf+tmbIEx9rzOeMpwiAZTvmoMA8M=",
-   "pom": "sha256-iDbjqPq89AKL8PyTvA5qkJGpuG4f+NGFmW3evDggsFw="
+  "com/halilibo/compose-richtext#richtext-ui-material3-jvm/1.0.0-alpha03": {
+   "jar": "sha256-X4M7mgjcZ5V76SDARpRmFxEDN50E5sW1ivfh+UR4EPI=",
+   "module": "sha256-fxcOMwFmPWAKkkZlugmK92UaJJhSKtbKvxTBB/CpigE=",
+   "pom": "sha256-Ud/zhCQAFCfnBTuBEVR5ulcdrMD8CLJDe/rt5mX764w="
   },
-  "com/halilibo/compose-richtext#richtext-ui-material3/1.0.0-alpha02": {
+  "com/halilibo/compose-richtext#richtext-ui-material3/1.0.0-alpha03": {
    "jar": "sha256-tfFk9bx+pZkOGTtUWpIcx2W/Ayb1Nuk+KK8h1LrdUu4=",
-   "module": "sha256-2578ngoyEugCIv0BEF94VuvPuHnetu/jH4VCPGpLLfI=",
-   "pom": "sha256-VwE4KsqkYLWU7aqQxKuLNmbKTPx+M5kMWaCzW8KPwvE="
+   "module": "sha256-ZYYL5IqthqYslBJvV3vk2HFClvOfU9AbVgG/0fG2fxM=",
+   "pom": "sha256-M9Fo1pk0WjIJ/G8dq4p9pK/rq/P7Caibx1dyLQ7IV20="
   },
-  "com/halilibo/compose-richtext#richtext-ui/1.0.0-alpha02": {
-   "jar": "sha256-scP6pxFYNbMhVhouO7dW5Og8KRqhY6PzCBDzKX9foE8=",
-   "module": "sha256-BxO3a55WbwkmEQplNsa3uUJ+8zMrKcsirNPBCa3Mzk4=",
-   "pom": "sha256-32eP7bOfbCMto6dOQUa1VE036jXSOLGyMUgr7NYSCng="
+  "com/halilibo/compose-richtext#richtext-ui/1.0.0-alpha03": {
+   "jar": "sha256-lEOCa778oJbAKzCwGu5yfjF1VePnH+2fkfVxhVmmK3Y=",
+   "module": "sha256-uUkDmoujo6zIJqHaSzQXaDsvxjr6iMfiyiA8sRDEBDw=",
+   "pom": "sha256-Gr0Dc855jCOJH3xLcHR8uazpdmEWM/x2pzUDrNtsO+k="
   },
   "com/mayakapps/compose#window-styler-jvm/0.3.2": {
    "jar": "sha256-CgZ+ViJliFOLyJSkiRMCbsy1/M5w9w2z7bG57uIU9DU=",
@@ -1816,13 +1813,13 @@
    "module": "sha256-X8dNSe1IImBLtiMbgqZoSnycSi5TAsB5SFbcnqL/4PA=",
    "pom": "sha256-WjUR8QbYW0UjQSY4346LURnS6EQCbRG1hzpqlenq8xA="
   },
-  "com/microsoft/signalr#signalr/9.0.6": {
-   "jar": "sha256-vV+s9zcEYAuOQJFf2TpHuMg5W8FSs+EVqOqlinNcehM=",
-   "pom": "sha256-7/Ag4At+CRU1hm5cs4zv2sSVgzrGeyUubkhoQKpzlVs="
+  "com/microsoft/signalr#signalr/9.0.7": {
+   "jar": "sha256-K+svAM+NNv71uOU/2xy2pHkfvPV3S5Y0drS1vrhER/0=",
+   "pom": "sha256-/TlWOgjxkz9Q/pVm0in6P3SgQibo7Tf8flucY7yp9e4="
   },
-  "com/microsoft/signalr/messagepack#signalr-messagepack/9.0.6": {
-   "jar": "sha256-cMIAHyPKApLPIQQRDcsfkSMzQzarquRV3OUkMMN7MMA=",
-   "pom": "sha256-dY45cjor/BosAWsU+KOtpcVX20wBVi877hIVXoyGaDs="
+  "com/microsoft/signalr/messagepack#signalr-messagepack/9.0.7": {
+   "jar": "sha256-54C1EDzlSBlIR/rVJ0woKLBTUCMRB20Bo/Lhb0cnifk=",
+   "pom": "sha256-QLV7TQ8+6HBr9NDgNX5t19vcEbByiJdy00Z6UKKCRbc="
   },
   "com/nulab-inc#zxcvbn/1.9.0": {
    "jar": "sha256-OO+uurCRROsfTUyf9lDnnfh1qNbEU5wQWweaYGu32zQ=",
@@ -1865,44 +1862,70 @@
    "module": "sha256-uGqTFURxITGVpEL4XKBG55oAHG1EbEHU0WiTbahW6+I=",
    "pom": "sha256-YbyUJDqTc9mUini25xAAl161EPtvf0aoHq/N3TgeR3k="
   },
-  "com/squareup/okhttp3#logging-interceptor/4.12.0": {
-   "jar": "sha256-8+jV8JA8JQwrVdL0f8/gCOgGNDhdqDhRYcemOq7Qx0w=",
-   "module": "sha256-LiFIzSE7T49U1m0FSKIoBX4fe2czLg+Xmxoc42sidqc=",
-   "pom": "sha256-MVkkh9X6euW87fZ4Bqy93Eh9zPROH9t/z3zlNkrPyFw="
+  "com/squareup/okhttp3#logging-interceptor/5.1.0": {
+   "jar": "sha256-J2rF9o6koHqsf6fv/edWM23JlLds5cqKQoWY1slAF7s=",
+   "module": "sha256-rBiPvGIZOoD8Z/CX7GdpWOMdGCRV8oRri83wzvNWwE8=",
+   "pom": "sha256-QIEx77f+TY3fAF1qgR4IoCKKjQVfx6+lMVpeV09Yq8w="
+  },
+  "com/squareup/okhttp3#okhttp-android/5.1.0": {
+   "module": "sha256-79RV/5LMiIDaoq2rxKSNsFpqrkDoQmbCGFpNzt/bU+M=",
+   "pom": "sha256-KgadhVX4w0b12eYpTqwStJysbvefOkvm7r7NcK1oU7g="
+  },
+  "com/squareup/okhttp3#okhttp-bom/5.1.0": {
+   "module": "sha256-Q4ZC6S5XAws0WG7Sk7jRHaZ57+gAdFzka3bWE62TAjM=",
+   "pom": "sha256-8kla1GUhJpF5geGuSSIezJ3ctP47vCB75h1B69zqB4M="
+  },
+  "com/squareup/okhttp3#okhttp-jvm/5.1.0": {
+   "jar": "sha256-pqrH8V08LDy9Kvfs9W+XQHFkpgSy24eVKZUOMc6mmbI=",
+   "module": "sha256-sulz7WEYTDMNpU5+YuW6STQLZkh1x8PiLfjvSWB8TXA=",
+   "pom": "sha256-aNCp1oSYz/jQM+gJUKihDamZiE6Y07RMiNDpsAUd4nA="
   },
   "com/squareup/okhttp3#okhttp-sse/4.12.0": {
    "jar": "sha256-v/T7yu96rC2RDU/0ba+qTm0V2hJ99rrJchbaRpQ6fUw=",
    "module": "sha256-c+RIzK9gfU9gO4tuZmGHKk/6PCZBGTyLvE1r2h5Ww0I=",
    "pom": "sha256-lKunzO96e5DcolIFhb8LEjNtyO+U1ZGWPu2sV3lnkzw="
   },
+  "com/squareup/okhttp3#okhttp-sse/5.1.0": {
+   "jar": "sha256-OQcuhhe1MnqVEJBZmbnb0w5Mx/EOQ5kb9uuvpviGVu0=",
+   "module": "sha256-DUDRBjDOEGtUKMCqzyJHbEyRL9neROdeMgczJJ0iYqQ=",
+   "pom": "sha256-fsiVbKQHXbrRJmkkCCYgcnSLZetJUfR98okD2siiaI0="
+  },
   "com/squareup/okhttp3#okhttp/4.12.0": {
    "jar": "sha256-sQUAgbFLt6On5VpNPvAbXc+rxFO0VzpPwBl2cZHV9OA=",
    "module": "sha256-YH4iD/ghW5Kdgpu/VPMyiU8UWbTXlZea6vy8wc6lTPM=",
    "pom": "sha256-fHNwQKlBlSLnxQzAJ0FqcP58dinlKyGZNa3mtBGcfTg="
   },
-  "com/squareup/okio#okio-jvm/3.10.2": {
-   "jar": "sha256-/Qp+dsZzHwDpILe8EcBdgjqTIEVDGt1Ujgld4CCmnt4=",
-   "module": "sha256-p4CkJMVx4odVASiuADMjVibf/iFsuNs7ICRkmWrZaPA=",
-   "pom": "sha256-AP000Iv0YxNiofVSLKpXyuKMosfpOS76My72Vs/anUM="
+  "com/squareup/okhttp3#okhttp/5.1.0": {
+   "module": "sha256-9Lg+E7Rr8Q9cccDL82M54X4ttXZwDaNElfulX063g24=",
+   "pom": "sha256-hwO2W8qKgsj6H3DHt4FTtAx5FrKQUS/PmA5/IaZQpzc="
   },
   "com/squareup/okio#okio-jvm/3.12.0": {
    "jar": "sha256-tfXygLtijp9Y+L0557zSsJGdxm2Q8FuA06qyLxuZy+o=",
    "module": "sha256-uN1osQceSgX6MRt25UGlSstzlewqYumMORr0zXE4umE=",
    "pom": "sha256-pAbwPoSUEoYrTDCfayOjrbSQPK6Hg2+A8I8hOCVYNGg="
   },
+  "com/squareup/okio#okio-jvm/3.15.0": {
+   "jar": "sha256-SD3Dg7EEnSIIkjIqDWpDCEJfCbsFtIxD1Oqp/4KxzRY=",
+   "module": "sha256-mJRUqUrvvClwMoiPE1rNoUqf+0aWDn2EYDkl0mkkHuc=",
+   "pom": "sha256-B45C9oykYT/yWX+8VUHFzleM3MSIOdqJ2nynYFGL+3k="
+  },
   "com/squareup/okio#okio-jvm/3.6.0": {
    "jar": "sha256-Z1Q/Bzb8QirpJ+0OUEuYvF4mn9oNNQBXkzfLcT2ihBI=",
    "module": "sha256-scIZnhwMyWnvYcu+SvLsr5sGQRvd4By69vyRNN/gToo=",
    "pom": "sha256-YbTXxRWgiU/62SX9cFJiDBQlqGQz/TURO1+rDeiQpX8="
   },
-  "com/squareup/okio#okio/3.10.2": {
-   "module": "sha256-P94fn79yxsMm1eiktTL0/Z/aLdDLFEK8pODHl9FBI4c=",
-   "pom": "sha256-7lbAIUoPqfER2nExxVDo3ICvDL9WCVbBzNosZtdQa0E="
-  },
   "com/squareup/okio#okio/3.12.0": {
    "module": "sha256-LNVdKix2ILnLJdBBuXHv9JUdC/gusaRYzkIwsXNuzBM=",
    "pom": "sha256-3gtsdWazZJTDnl3+5OWjcHzAYCHyBqbYo4VRLfOYDNk="
   },
+  "com/squareup/okio#okio/3.15.0": {
+   "module": "sha256-EWgmBmzrTTM2p05xcqM3UWF+w0S8UKNPmbDSSVmko50=",
+   "pom": "sha256-LXN4VBFATurDLwRzouB6sVFrmFCpKAzGGgi0eXkMzPg="
+  },
+  "com/squareup/okio#okio/3.4.0": {
+   "module": "sha256-aRc2CEF6IRPm+mr+t7RUCyDfcM/aP6Fsc6qk+nAv+tM=",
+   "pom": "sha256-QOr9s+epasxcFR3pzL7BKFDy37XL53Ph90zrU2JVggM="
+  },
   "com/squareup/okio#okio/3.6.0": {
    "module": "sha256-akesUDZOZZhFlAH7hvm2z832N7mzowRbHMM8v0xAghg=",
    "pom": "sha256-rrO3CiTBA+0MVFQfNfXFEdJ85gyuN2pZbX1lNpf4zJU="
@@ -1943,21 +1966,21 @@
   "com/sun/xml/fastinfoset#fastinfoset-project/1.2.16": {
    "pom": "sha256-kFgkJa3B9AtBNi2vuVFzkxIlrKpeeWINXmvVL2Rikro="
   },
-  "com/yubico/yubikit#android/2.8.1": {
-   "module": "sha256-lomBmHzR2icSn+QkYhpXymi5G1cfBrxvRgFZrH80NOE=",
-   "pom": "sha256-NIap5JG1+GFlUCtvwRRSRtmyTu/E76zmzHJ++fA35u8="
+  "com/yubico/yubikit#android/2.8.2": {
+   "module": "sha256-IBJwMeoIEt2rL+RNs3+jLRWkBZjfHBmmcI7v/5gg+QQ=",
+   "pom": "sha256-vPC8sTd+GEEk8AmNlrBTs54kyYayV9t75Yrfi9M+c5Y="
   },
-  "com/yubico/yubikit#core/2.8.1": {
-   "module": "sha256-PUf3GNMRKSlAbaSiJqxW/Z5Jfh3OmWGPKfU7K9kwohk=",
-   "pom": "sha256-910eH20xQuzXG7SX8H5+L4hF7WiUEhY7uQRwZjvZEVg="
+  "com/yubico/yubikit#core/2.8.2": {
+   "module": "sha256-g2HwADkr+c44YJEEavnFsPMayjn18tJ2L+v6vsKr53o=",
+   "pom": "sha256-dhjMXs2kZBokAkgrZztCmRgVvx1O6pjp7X8Mg1uXfxU="
   },
   "commons-codec#commons-codec/1.11": {
    "jar": "sha256-5ZnVMY6Xqkj0ITaikn5t+k6Igd/w5sjjEJ3bv/Ude30=",
    "pom": "sha256-wecUDR3qj981KLwePFRErAtUEpcxH0X5gGwhPsPumhA="
   },
-  "commons-codec#commons-codec/1.18.0": {
-   "jar": "sha256-ugBfMEzvkqPe3iSjitWsm4r8zw2PdYOdbBM4Y0z39uQ=",
-   "pom": "sha256-dLkW2ksDhMYZ5t1MGN7+iqQ4f3lSBSU8+0u7L0WM3c4="
+  "commons-codec#commons-codec/1.19.0": {
+   "jar": "sha256-XDiB5PVWhV6cUykn7gyd/elMxmdg1YBcAxpZiHBwr18=",
+   "pom": "sha256-4PMmn6I94MgxMMVln1+VFMxUIsC830Xy6uAEp4ufyjQ="
   },
   "commons-io#commons-io/2.16.1": {
    "pom": "sha256-V3fSkiUceJXASkxXAVaD7Ds1OhJIbJs+cXjpsLPDj/8="
@@ -2114,32 +2137,32 @@
    "module": "sha256-0w1VvLHRtgjT13QBNIipFT8J4KUZpZzqiT2JWzRBtNM=",
    "pom": "sha256-0rcanG8PxQPNnr5u5KjxEFcQI3CQOHxH0/Fnc7xSXfo="
   },
-  "io/github/vinceglb#filekit-core-jvm/0.10.0-beta04": {
-   "jar": "sha256-GWZzGFGjSZ+Hkyn6OxQqNjc+0tlhicTua2R6PvaP6vU=",
-   "module": "sha256-qZki67wQ9Got5/APssrPmJs0NfUUKLY5FgRmYMh78AU=",
-   "pom": "sha256-n1PEG4Qvn7qI2uD6PxpmZ7+Pu5cx61P/0XBSrzEVjmQ="
+  "io/github/vinceglb#filekit-core-jvm/0.10.0": {
+   "jar": "sha256-B+C9sdlv+YchT26retqIEevZOliCbsZuJxq7ktwYlNE=",
+   "module": "sha256-T/nu6KRSva2VHO5fT/0N1iuqkXSzTyBnBvftA621vvI=",
+   "pom": "sha256-AwfNkDUTDLJBYwmk2Ry6xYeaZbUCTvS0QrWJ14A4bVE="
   },
-  "io/github/vinceglb#filekit-core/0.10.0-beta04": {
-   "module": "sha256-sp77ASP+po07qDky8cmhGKZOFjRjIOjd3PfqtOQMIvU=",
-   "pom": "sha256-h70rRCWMXJ9kW+kyODBxBxaQgjs7JGMioIdl+Cv59wc="
+  "io/github/vinceglb#filekit-core/0.10.0": {
+   "module": "sha256-CFv9zVJQ9CBD9WI680J1zEgq1lkYxBCSAw2kHQYvtJc=",
+   "pom": "sha256-ANX56u2GG1jhkq6Dee//xNrtVkK2EeBVGHUGpa0djGU="
   },
-  "io/github/vinceglb#filekit-dialogs-compose-jvm/0.10.0-beta04": {
-   "jar": "sha256-DiLQCkaVgQANwgm9TZXFUXYr5mwtXLfvInuEg7xomMs=",
-   "module": "sha256-Dz5FHaaal2XCw5DTFg/j3FCpX5fTc32CgnsjdZcuii4=",
-   "pom": "sha256-mtTfkuOKFGRvAOzWpQhG5pb5TAVBgfuAWjEk1e682eU="
+  "io/github/vinceglb#filekit-dialogs-compose-jvm/0.10.0": {
+   "jar": "sha256-LTc5xKYBv+oH8oVH0iEZ+He/W+YeWQD3hiPvjC2JurY=",
+   "module": "sha256-PFKXCjf6DUsxVGlhzJeUym7kfLJ8rj/17TgsWzJN2/w=",
+   "pom": "sha256-F/j5Oi1JB/Sn6U2nk4SVu5hdNNBKQEvcKkcvpT3sDJU="
   },
-  "io/github/vinceglb#filekit-dialogs-compose/0.10.0-beta04": {
-   "module": "sha256-szIm9+FcbW4YWXYRfd6TZy0i4K7KJQbDA7P3HjoPV9s=",
-   "pom": "sha256-RaoeHArZewK6txlVJAIByOSMhCqDIa2YcJt+E2HrT6s="
+  "io/github/vinceglb#filekit-dialogs-compose/0.10.0": {
+   "module": "sha256-ApecZYFvmuMtds8xxzRKyQ6Pv94+FNaIz/7m9WQy3V4=",
+   "pom": "sha256-qInktya0ValjoW5fXnEq6LvKMVkzCoE2JsSiMxLSDWc="
   },
-  "io/github/vinceglb#filekit-dialogs-jvm/0.10.0-beta04": {
-   "jar": "sha256-esZVgeBxbgIWJA828pqFDrWydodyEFZ6kpfOeOgskA8=",
-   "module": "sha256-th+oYNXh2n8R4dcwX03/CEl7My4iVe2GcuuuSXYJqG4=",
-   "pom": "sha256-uyf1cpos073hiDtP8c2m/JosczjluNx3mW8HEsqsv0k="
+  "io/github/vinceglb#filekit-dialogs-jvm/0.10.0": {
+   "jar": "sha256-WJN6BwwsCgOHNOkqtRYikxz00BxFqvPm/oxWfNpgsgo=",
+   "module": "sha256-JwK74lE55HooRgxl/cy6gvF58ePhSG/Or1kbfFZSxW4=",
+   "pom": "sha256-D/lmImWspNOCdK5ZzxFM5FIcKlYC9xmgHn+sEw8yjdc="
   },
-  "io/github/vinceglb#filekit-dialogs/0.10.0-beta04": {
-   "module": "sha256-fTwlgEILLf42hrg4KL8imhrEVLL47F2JsurahgcVLig=",
-   "pom": "sha256-M9B4GUtHwJNcnSWwoss0wFbs6a1DOnDW+TywjvAei3E="
+  "io/github/vinceglb#filekit-dialogs/0.10.0": {
+   "module": "sha256-w77vxub7r5psgoTHbdXC7MmVJnvHoHGauqWeZ+ja3Kk=",
+   "pom": "sha256-VAe+r5Hx5nKmuyQHz40X2/zcqE3DFcFaSe4OC6NJL+8="
   },
   "io/github/willena#sqlite-jdbc/3.50.1.0": {
    "jar": "sha256-OEuIC9rwojorMvIKrs3KrWiTiWK7Vf3PrLSVJl+g3IE=",
@@ -2181,284 +2204,189 @@
    "jar": "sha256-3Vl71nXqoELz41eGSNkFDIE8RZXF3mhp753btEkAYDE=",
    "pom": "sha256-0g00aMt01WvlXtPUb2PKOO5LygkY2arXJ3pEj24HpbQ="
   },
-  "io/ktor#ktor-client-cio-jvm/3.2.0": {
-   "jar": "sha256-+dUgVhqv6f/QU62e7Q/plRXQk8mZUMWpWfwizO4nGwU=",
-   "module": "sha256-jWtn/ywh22zUkQvedPKnhlTU9/cnixLG9HTRdGEtr88=",
-   "pom": "sha256-qji8ErU/tVgJOacNfWgM7adhAsfYnWyB016Ztpq6wTI="
-  },
-  "io/ktor#ktor-client-cio/3.2.0": {
-   "module": "sha256-+ZrF9L6Iyj3JtuKfbVpn6x4xxWWhf7FQzsttk7eELbo=",
-   "pom": "sha256-nJsHPzRaBLhSsCDD/oUycXzTjaTL7U24gX2WNJScpyY="
-  },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.1.3": {
-   "jar": "sha256-nL9ZFoZF9UqanCHBoPFc1igjSyC7/z7BvWRoDxCqd50=",
-   "module": "sha256-ue7ltgtodNSF5TENEllhtfVfrUhfRDL7NsqpUaejjEc=",
-   "pom": "sha256-N6f3n6aGmPVvO2S5RKpDcKcWPhaoub3Y/G5T75+Qnso="
-  },
-  "io/ktor#ktor-client-content-negotiation/3.1.3": {
-   "jar": "sha256-2yDfwMsmhM5d3xqBIU6ZlvpCNjhqTWr05N6C4q4x8Nc=",
-   "module": "sha256-OoiQSEHdor/Gu9QFQow6sPDWeD6iIjCqWwPM94uhJOo=",
-   "pom": "sha256-nZTCevdBUi4MiWLkZp+gyXg5+aLU7u5LFKHparMl9OM="
-  },
-  "io/ktor#ktor-client-core-jvm/3.1.3": {
-   "jar": "sha256-dG4qPezoc3nWTECZlAGWkAHTc94UWP6FHA0uD4gLQu8=",
-   "module": "sha256-5oB4ORvBuH88HMIDRRt9L5uAhHbtptx2RKhYVIkA07Q=",
-   "pom": "sha256-vlfjAdm/W8CML/w7hstr+TRX4ubqpXtWQYb/KnjKTkM="
-  },
-  "io/ktor#ktor-client-core-jvm/3.2.0": {
-   "jar": "sha256-pGOdN2ghoZskLhOnAhXAnbCOQ8x4HFhnxsRyGIe1lkI=",
-   "module": "sha256-o6s8rQRLasNf4uR81Mlw3DFQP0/suvohStC7zF/XHeY=",
-   "pom": "sha256-TWP+xichdt+jxCR5NoU/IomZoRlafP0x5Bk/ZWjwyMI="
-  },
-  "io/ktor#ktor-client-core/3.1.3": {
-   "module": "sha256-EvDAELJfjLyCEWrqFFw6Hw8RAJXPgJE/Ori2ZTij9o8=",
-   "pom": "sha256-x2jprwXTbd2mJ6sk5p2TvM1Zv9MICg9ejvxzSxAPGA4="
-  },
-  "io/ktor#ktor-client-core/3.2.0": {
-   "jar": "sha256-pBRb81E5q2Vlx7e6xHpq2UTa2y5PFutXgVELGXAFuhs=",
-   "module": "sha256-qqFVvuYjX18n7ugOsW5dS9q8u+D65Ney5u5QvPtffqw=",
-   "pom": "sha256-KODMWQnWGIKu0GWvvyj6AMZW7U7uTdd1QZGva6NKkMM="
-  },
-  "io/ktor#ktor-client-darwin/3.2.0": {
-   "module": "sha256-YsDo7y19SRWLRWWlmUx0Sy1eclE6zDW0/FuW/yfuFNE=",
-   "pom": "sha256-hTETmkmUVC/QsnjH+GJW5EttnGP81+/UYj48QmzuWaQ="
-  },
-  "io/ktor#ktor-client-logging-jvm/3.1.3": {
-   "jar": "sha256-7KvwE7E38aacOc/+rhup42Vlk1eyFojxh27mz1D9ALk=",
-   "module": "sha256-F2osyD61LLv4OvtbziZMsC/j1ydR0mEavSybBtaCY/0=",
-   "pom": "sha256-SUDTWTLAhDTejzYgOcIsbE9+hbaQiy8jl4tegP+o+nE="
-  },
-  "io/ktor#ktor-client-logging/3.1.3": {
-   "jar": "sha256-stMJXu3a7HDmEYkZwlo+cVr79Gu3479xseXEh2a6bWU=",
-   "module": "sha256-dLtV3o5vyS0JlHPWiKoFlT+xVJiKG4R7L1WFS/KImHw=",
-   "pom": "sha256-JA7kBWq5QuoebeezmWi5KpHHbbtRvEeYLb/yYAPBwt0="
-  },
-  "io/ktor#ktor-client-okhttp-jvm/3.1.3": {
-   "jar": "sha256-o8ERyF6ruBScSFwnV2jVfNlqBbWVyhlGeBwNTF+xZUo=",
-   "module": "sha256-ozOgRpTE7HTZqaWPd/ZOFOw8mqw4CZ5d+2YvtZ7rbm8=",
-   "pom": "sha256-dKKanNTXS7j8z7EHdSvyHqRCKe1JgJKtPXzaeXOZafg="
-  },
-  "io/ktor#ktor-client-okhttp/3.1.3": {
-   "module": "sha256-SV8JUadHFmF0eOtfFFnDVjzoK2aGB9hiCzC8gZGtlcg=",
-   "pom": "sha256-5p2Tan8jgFOgWy1v9DaT08rPlANXDO4aIRrHyPopRas="
-  },
-  "io/ktor#ktor-client-websockets-jvm/3.1.3": {
-   "jar": "sha256-mOkOy8uxp7GT2eh59D5wVBBIytE63gIsbWRRj12AJws=",
-   "module": "sha256-9xxqB84CHjXUL6/+6A6VpGalUGcIj5zvc/aUz+p6R7w=",
-   "pom": "sha256-v8mwTaPMfpA87i2PrhHPOiUBkQGA8oKGLtJ7kMysMao="
-  },
-  "io/ktor#ktor-client-websockets/3.1.3": {
-   "jar": "sha256-kaedTZSKg5V+8gireip6nPeO0vzfkuI5vMij6Z5ipXk=",
-   "module": "sha256-4IIc0qsvldXIRdWHAn51dVMGzQvAtdjTc+e80p/R3Ck=",
-   "pom": "sha256-OBV5JptMkfEFPcbwChQuiVsXbKzCZh8cNI4tUDaVSbo="
-  },
-  "io/ktor#ktor-events-jvm/3.1.3": {
-   "jar": "sha256-2nBpxueICdfDfRBOQVYTy9TNXOwe1UozLLZO9qhkoGA=",
-   "module": "sha256-OOQgRWP3P5t/373byAHAmMawHYfTECKQ8sajYuoTUdY=",
-   "pom": "sha256-93csYlM0BJC0293doSvci7K6B+jFvLjAtxvy9rbVgVY="
-  },
-  "io/ktor#ktor-events-jvm/3.2.0": {
-   "jar": "sha256-hf5mvDg6YUDSIYpu6y9FGuFSO/Mae2lW6hIFHlXda0c=",
-   "module": "sha256-arc+z5dYEl5LFADfvwW/A+uE8QDNDKzq9WnN+Tvphfg=",
-   "pom": "sha256-EE2Zc10Qg9s032HhOs0GzjAZt+uvt5bLJK0WJSvrjZ8="
-  },
-  "io/ktor#ktor-events/3.1.3": {
-   "module": "sha256-SrtBkdOeN5QGiSqErN705lqyJiG+hBE5cFn01GIa/vk=",
-   "pom": "sha256-XestkhWtgPoJtSCKhitHo2ydHL0Yo/lM+jgOPUp3GDY="
-  },
-  "io/ktor#ktor-events/3.2.0": {
-   "jar": "sha256-rrBZDG3hvFDTcQK49m/f3Ti9YY5GpotPJqqCVAHUAmA=",
-   "module": "sha256-JxvGfDX8ZvGUQJHiTAOaOn0ygoQfV9E+Xgc224x6J/8=",
-   "pom": "sha256-CpkFNaTY8E0BO0WqGtZWA5CKswnOehw7xDF2wnZqiFk="
-  },
-  "io/ktor#ktor-http-cio-jvm/3.1.3": {
-   "jar": "sha256-sErt4Y6cAIFoCW3FOj/AFhd7YaXsMCSvv4ysoM1dv0I=",
-   "module": "sha256-IX4QLGEQ/ocl/6oSUKN+f0t1teTeERcrnPKzOp+wfAg=",
-   "pom": "sha256-gOmz2o6VeGObSyn/TBTP6/IOzNW5xHEz0U+CV5L+CDk="
-  },
-  "io/ktor#ktor-http-cio-jvm/3.2.0": {
-   "jar": "sha256-l18zlsutoCY75qO6mZsQpbHvXvr7nnoUmKV2cGvSuQw=",
-   "module": "sha256-kAsuhsHpJuxugdKUTM4+/BC3wdqU9ZE6MnoBaBk/YBQ=",
-   "pom": "sha256-tkFwlPF87PBZLfeXdxdBWwB3ymoaqOBnWEpZZd5/ke4="
-  },
-  "io/ktor#ktor-http-cio/3.1.3": {
-   "module": "sha256-iHbg5qXpx8u3jesES57d9zrGdhAvd86GrXIcm3TtOo0=",
-   "pom": "sha256-GI7a2ilETzpIPqUM1yUDesrifyZuP2+dGycMW/pfWMY="
-  },
-  "io/ktor#ktor-http-cio/3.2.0": {
-   "jar": "sha256-n0Kl72BAnCHzg6HE/ce2aKntWWGRr0Wcu2u/zGzCIzs=",
-   "module": "sha256-bqCHNPgwY0g+mDTaThaiZ7m8fQrXRqtwx4aL29AcHhA=",
-   "pom": "sha256-wuJa9Vk4UU8ZljrjtqGaFYoVCXZsDJFCVUEvTnFJ7so="
-  },
-  "io/ktor#ktor-http-jvm/3.1.3": {
-   "jar": "sha256-ilDZS0b5G9VlgLkWknLWzWNvRCAyugeKFB2nBBNGWUY=",
-   "module": "sha256-TspOEQpq9l7faaAXoJJLizyO01cuHvboyhnSp+jOsdI=",
-   "pom": "sha256-+NbU7DyYNRpjYjfuqGVLjC6l2ME9YZR+fbjo+WaOjKo="
-  },
-  "io/ktor#ktor-http-jvm/3.2.0": {
-   "jar": "sha256-xBBAzXvKAMFRBC38pn94xgypmXyVBtall+T/SXMxO+g=",
-   "module": "sha256-evRpN8jgmSUCB5LnLbn5fiCoI5oQNcLGF7O/a0Q/gcM=",
-   "pom": "sha256-K674Stcr4Q6HYainjWJekuGd7J7QnO+mzPdz62zCaB0="
-  },
-  "io/ktor#ktor-http/3.1.3": {
-   "module": "sha256-bBO1SCiBE6ubWCOidWV2CulpkWOJ04GgZXyjn7vTim4=",
-   "pom": "sha256-7idNqX1di1SNU4b3fULG67fKrD79rWPRwstbHLDkfqs="
-  },
-  "io/ktor#ktor-http/3.2.0": {
-   "jar": "sha256-gcr33Wbarrg3GSfpHw6KdW7f6uuExNavWqk5W0ZaxOw=",
-   "module": "sha256-SR+KhaIobe+G9JbvGQO58qQ/C3/pxGnCAP8bSWCUkcI=",
-   "pom": "sha256-DjixGl1n0hZlrEAmW6ixtHJjD7DKH8CGcQwenF+eeLU="
-  },
-  "io/ktor#ktor-io-jvm/3.1.3": {
-   "jar": "sha256-uy+2wAr6o0tTnLMOdYTTe/y6Fxwma725mQ4ANXncJME=",
-   "module": "sha256-pUnfJeuyazKSWYP9oC41YPP++voCniJGncBpPNq7clE=",
-   "pom": "sha256-mNkD8tAjCib7DVxoK61A2MlUq+e5d6FdyMFtENx0tcI="
-  },
-  "io/ktor#ktor-io-jvm/3.2.0": {
-   "jar": "sha256-nudKCHSe46yiHRXRStZD9uwVy1dD3oxxpBPtCtO5Gk0=",
-   "module": "sha256-MTZwCuuI+OWNef3pmJ/FFw8zPIJnLWPSk4EklnCWUWU=",
-   "pom": "sha256-6U/dEZn4IIwfDE1EaQ8Q8lXj/0l3I0yar7qJXss5O80="
-  },
-  "io/ktor#ktor-io/3.1.3": {
-   "module": "sha256-YZ/tWS8/2Z8/x/U99YZuJSenDRzUitwSVxJqYxJ/nC8=",
-   "pom": "sha256-7ktgsFmUplhPYYkmL7F/hTXWSW/IlKM16S7UiJogUk0="
-  },
-  "io/ktor#ktor-io/3.2.0": {
-   "jar": "sha256-iJ00lkZO/l+f2cxqDcLlTx4x4JLHFapfSppnuRhxPmM=",
-   "module": "sha256-I/7VhPg+dVv1X6RtgOxt0IfIUeKDCdLjX81veKqgHzA=",
-   "pom": "sha256-sMol25cahBOaMt0A4cIynaCSC4wLflF/fzhe7g5fX1c="
-  },
-  "io/ktor#ktor-network-jvm/3.1.3": {
-   "jar": "sha256-+k5hZbWtS/XbM369Xxb5tZbcXkAfvqNDud6sthOCQK8=",
-   "module": "sha256-Si6Qj4EHpZBwIUVoR9cHuGxQzp5tOaFrRO/WzPgvEAI=",
-   "pom": "sha256-TFAXZfbtxft4UvcmvYFXJw2lCfKl58xWlR02Muwro9Y="
-  },
-  "io/ktor#ktor-network-jvm/3.2.0": {
-   "jar": "sha256-F60Nw/8lRkCOMfsHbSEnJdkudcX0wKpq3BHhO5H58qU=",
-   "module": "sha256-9vXHFlbl7svKl7lcbsAqpR+yV9zS4rbGUrgVffVUmlE=",
-   "pom": "sha256-HJ7I6R90y7+Tar6N3IeTMkG6r7i3XKJUDmoNjhGFQhw="
-  },
-  "io/ktor#ktor-network-tls-jvm/3.2.0": {
-   "jar": "sha256-9MbDDCTmogPdA9811t+2dIqiV2jg9LFpSXHfvW7V4/c=",
-   "module": "sha256-o32x+onYF78k49z/UEfagTDkn5GJKQ0ET0XmhvzgoCo=",
-   "pom": "sha256-lN4lQ/ggjPDQlanPnm1wgWF/ITwSiuO686LV7M1yWmE="
-  },
-  "io/ktor#ktor-network-tls/3.2.0": {
-   "module": "sha256-uMx5yZk+oI6yN1UEWTzRlLNRoDGUqoplT3Pp5ZGB9r4=",
-   "pom": "sha256-lHCneUsmRfgCcScixbITihhSr2rLaLBP928yWtpmQKc="
-  },
-  "io/ktor#ktor-network/3.1.3": {
-   "module": "sha256-3TRbPopwzopilO5mDnAmO1v2Tkiz5hrJ50dlKpeeZxw=",
-   "pom": "sha256-ilEKTIUHv+XJw7qLFA7eGPWCrBF1+mx46Siiv2XjyrI="
-  },
-  "io/ktor#ktor-network/3.2.0": {
-   "module": "sha256-8MwP5FQIiKopVfyEBCR7GGzRdba/kKDhsTsnJPdDouE=",
-   "pom": "sha256-al9t+HeuujoThzRpQsZBNbo6BqNlatHSbnotLPySt/4="
-  },
-  "io/ktor#ktor-serialization-jvm/3.1.3": {
-   "jar": "sha256-DXBLwRSKj9mh8gBeC1GJza7TAw7+JLgjZFnEHDVvViA=",
-   "module": "sha256-hrLAT4uo4LfDEL2gGGd1ra0iQbfx5Dru5CH6aHtD0bs=",
-   "pom": "sha256-4ZshuXOBpTTKtMJCDaZBdTzYYMffWMvEgfrxfgw+LL0="
-  },
-  "io/ktor#ktor-serialization-jvm/3.2.0": {
-   "jar": "sha256-wsRgZKU6GWBvhSI64lsYUv2FPlBgdjLYEjt8LRYjuRE=",
-   "module": "sha256-6dZR8GDqY1Atgo8WgLAESOb/MpSMYKKc9A3sivDxCFQ=",
-   "pom": "sha256-N+7xUPUNFlIagGnypc5+MK9HkZyFqUEPDXuNcAP6I94="
-  },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.1.3": {
-   "jar": "sha256-tNwvnU0d2o1IGgVNf4M7oZXwZPURX946sN/bi0L2H9o=",
-   "module": "sha256-TQfjPiAej7Dz4Au8iPU6czUrNAARd3K6U8b1T03chLI=",
-   "pom": "sha256-MgXGnrCSBOC1v1UiWvKWtqRfWtFfitvdbs9nU8M5CKs="
-  },
-  "io/ktor#ktor-serialization-kotlinx/3.1.3": {
-   "jar": "sha256-AHj3k3AFwnibzWyNaFwBm/7y74WcHrXgsSzCKg7T56o=",
-   "module": "sha256-yc+GGYze19bUrMkH9CRmMEMaKlPCOvJbAkmulngmeBI=",
-   "pom": "sha256-Apcaj2Ndohz/xUbuS2TLhUzxVSPNKO/Jax9BQOsEQ+o="
-  },
-  "io/ktor#ktor-serialization/3.1.3": {
-   "module": "sha256-cEzCV/1TL86ynz3JxpmKhXw8JVuR5sAtlzXCi29Ywr4=",
-   "pom": "sha256-hn199YlXfKzLAkrZuhD9YFZ8CfpoqsAU6QOZzuSEuck="
-  },
-  "io/ktor#ktor-serialization/3.2.0": {
-   "jar": "sha256-PitxLP02z12azShNXSaWXtOaJ0E3ubgIJnabF5mmbH8=",
-   "module": "sha256-eNALGFWg2hKgKzrtJolTrYy0kMJj8/xM47gDpKnputc=",
-   "pom": "sha256-Or5R/gSKLU+XA5SEB+7XCj4xiKj6t1B8+xY3oGFpVJs="
-  },
-  "io/ktor#ktor-sse-jvm/3.1.3": {
-   "jar": "sha256-oq6KM4ux1EbRbc/qIYnvWlvjGogSOzh5Vit5VWZ6Vjk=",
-   "module": "sha256-rdg6VuF2nwNnQhRnvrsHfPywrKIG5GKlJ9xYePU2K1M=",
-   "pom": "sha256-QOpyqdXTF9TMFZl3/HvSlQED4m5/3C3sRKgxWNyzmxE="
-  },
-  "io/ktor#ktor-sse-jvm/3.2.0": {
-   "jar": "sha256-c+xIcFv6jxPEnp8ehZ7Cy48Td52QrueIj6gt85oFL+g=",
-   "module": "sha256-LYICjTL1HMcKuKBiDyeFJBzObNF8DX4TYi2Ioa0sa6k=",
-   "pom": "sha256-vOu83SOYPEs9Dhl1wczVJZ3AvXab4cHsJ/oz7s+6rv8="
-  },
-  "io/ktor#ktor-sse/3.1.3": {
-   "module": "sha256-y6bUpfymP+8fbYEujnoYIC37tlUfFsrjPjM9aJ3xmmo=",
-   "pom": "sha256-zm3mJKVfOZ/FzYOKH1e4NjEp6x5j851TbCQnpe2AZYw="
-  },
-  "io/ktor#ktor-sse/3.2.0": {
-   "jar": "sha256-/RkfHhBqceA/o9hjMrIZ4TiTEn4gwqsEwQIVWMuj0So=",
-   "module": "sha256-niZmtRNf+NGLBEASWc1SS1gsOUIGw6fo3XGMbsIyQeM=",
-   "pom": "sha256-4QRK0xIdSQvCtY3oYq6gL59Rs604fQDNBVqvCh802C4="
-  },
-  "io/ktor#ktor-utils-jvm/3.1.3": {
-   "jar": "sha256-MzM5N7mPwMjpQ+5LELPqZrSXgt+1acRMFC2k8y2F3/w=",
-   "module": "sha256-lWS9gapHoNIfgfAhNx2KfzP42nJXb42E5YTPe8KCZ7g=",
-   "pom": "sha256-nkoVp9atlvtmX5kPM/TJDIUmPLkxUlDUmzEw3Bxx3Rs="
-  },
-  "io/ktor#ktor-utils-jvm/3.2.0": {
-   "jar": "sha256-pqVaRmqDko/mmamWh14XZHXWmMIQFysWdSSTnfvTZic=",
-   "module": "sha256-DjcuPwEVZ9y/IxBGW8zCgfoR/hdxYoIecfOME7xh3JU=",
-   "pom": "sha256-JDo60kFa861QlOYAqDBxw16zd93hGbfBG/UMXpIDMb0="
-  },
-  "io/ktor#ktor-utils/3.1.3": {
-   "module": "sha256-JZJhaENGuzO48fd5tY0RafZYNLa8SwOxzI6QOaVNFgw=",
-   "pom": "sha256-i3GcmWpfQAiH+9aZyYfyQ59q3DGyS+I8UaOR+Yfinu0="
-  },
-  "io/ktor#ktor-utils/3.2.0": {
-   "jar": "sha256-lxQWBCIsyh5lml1jdVLxYgV2cfCIBrgfbBgLn2rXf1U=",
-   "module": "sha256-zqOLD5vAMUKtBtMH/5kuVdmGQxCtx8n9eWsxjyivhnQ=",
-   "pom": "sha256-yP3bJ/sJjGNUv64EwCtZ3Huskw92qzscxWq1aaMCDQs="
-  },
-  "io/ktor#ktor-websocket-serialization-jvm/3.1.3": {
-   "jar": "sha256-Z/D1ZuLtUXF/btVfbStN7hyEvk6izZb8Y20L3w/UMGc=",
-   "module": "sha256-u1PzbCOOIEp3AojhuUkEpyDqjMmCpBnr0NlthP/2Dpg=",
-   "pom": "sha256-GE/EIEOdOTZc2yOAp9iqWCRQmuJ2WGYLrdUgiLTtRaY="
-  },
-  "io/ktor#ktor-websocket-serialization-jvm/3.2.0": {
-   "jar": "sha256-t9qxpvzUHWG/tkindOgrVBDb3p9mY/ibLjS7pFQuT4s=",
-   "module": "sha256-DpjtsdkZrVh4lZxmS/lFfwcUDgvf2ijpdzpeNK7WVII=",
-   "pom": "sha256-wZ3vaimw48GBJ2gHpURtG0CZg8hHSKmFZNtNuyo9OZA="
-  },
-  "io/ktor#ktor-websocket-serialization/3.1.3": {
-   "module": "sha256-49SsMoW7+o4lNURzq9eVpX2Z28k5wL0+1ZjDH1JHSRs=",
-   "pom": "sha256-ZrLLfZtUa9iXxCSSwsFvresrRhtWEK1tQbLwX9MAEeA="
-  },
-  "io/ktor#ktor-websocket-serialization/3.2.0": {
-   "jar": "sha256-AvGnUHKPUjUy8UcnOKkcnlvnJX0vEEMYJl1CEAHUSIU=",
-   "module": "sha256-CBS0yGcS5Wc4uyQCWLU8DUS4oEvjtsQEK2T/mv/zM3U=",
-   "pom": "sha256-ZD36AJVAfOA1RXtwld5CDInZjzewacDwXeGW++JEf5k="
-  },
-  "io/ktor#ktor-websockets-jvm/3.1.3": {
-   "jar": "sha256-7yi08SBU7hJXZbcv4yMOIVpgtzsv8gcqXCgPzwkykHc=",
-   "module": "sha256-0TNZF+t77kMTTSYVARydRRUdDN3+036GsoZN9N959ck=",
-   "pom": "sha256-wpP8Ln5PBBczeWfnK4iFVsDICmv2vjSdzi9WBAVFl78="
-  },
-  "io/ktor#ktor-websockets-jvm/3.2.0": {
-   "jar": "sha256-nB3Y3DLV40jzaY/nIdfmfYXsYhYrlAIA0BVMmVTg0oM=",
-   "module": "sha256-41Iz6Sol0uBSe0PwvHtDR91V7bAOq2kEPz2rxcrcqzE=",
-   "pom": "sha256-vebMXYTeFEb1FSXOopNBDRMebanIRj27X6Q6FButod0="
-  },
-  "io/ktor#ktor-websockets/3.1.3": {
-   "module": "sha256-la4yLJcPwcxRMttyqbkXOYd7eYEaHHAW4P02P4fTTlg=",
-   "pom": "sha256-nfZPKimVknp58bfTOSkwi/8WWJ36VdYix6hSVIZMDWA="
-  },
-  "io/ktor#ktor-websockets/3.2.0": {
-   "jar": "sha256-MHlCD81rVdgwyL7FkUIbFXsq1qWFg3FKkH0Hv0hU9ew=",
-   "module": "sha256-tE/49kz7lcs6fdk4KSXXcIcTxkPqnyz9dMr9u7USlY0=",
-   "pom": "sha256-GeZ8QawtKG9h7eldsHpDAreWzBZ3zdVrkouByhD3r+4="
+  "io/ktor#ktor-client-cio-jvm/3.2.1": {
+   "jar": "sha256-9OKHKOYX2631cE8lyeEDHWvQV7bUxGkP5M/5MTGbZNM=",
+   "module": "sha256-eAcHGpM2IyAd7Ko/PEAC1+YDiQt6H8DAXm+gpcwuC5g=",
+   "pom": "sha256-GK/9Fl1yoVy/DG9aJ+kD0lXYTSWNHPd+OXu5u0ZOgJM="
+  },
+  "io/ktor#ktor-client-cio/3.2.1": {
+   "module": "sha256-CGArPc8ZxG1gpVAC+CZ5pgxxL70Y7ycjDwCakPl0OUs=",
+   "pom": "sha256-eoIAFkAyn+uRre7KBvOx9Ntmb7mbXVC7lq8rNSRPUAQ="
+  },
+  "io/ktor#ktor-client-content-negotiation-jvm/3.2.3": {
+   "jar": "sha256-wOk4xRcaAMPoo2F9BzZzJdoz+OMVCb1I6lpY8xxGQQ4=",
+   "module": "sha256-Z0ZsqQQm4gUq+yJfktRBNa+r0k+FF2yD0faokOmVeZ4=",
+   "pom": "sha256-aBIUWXb7jKDjzXBwyrhmOtSIHAzZ7fItw3uDBnc082s="
+  },
+  "io/ktor#ktor-client-content-negotiation/3.2.3": {
+   "jar": "sha256-LxptI4eDqkopfe4QSTpaszhJw7GoWTPxHCcPaSGWiSo=",
+   "module": "sha256-GgoBfCIaWPi1VAFiUsCX+qkiIcdchTzPheEAj4O/snU=",
+   "pom": "sha256-7ArhYCMcP7aWJXuNsJ8FxPMcWl3otARb2bG7s2V4zac="
+  },
+  "io/ktor#ktor-client-core-jvm/3.2.3": {
+   "jar": "sha256-3w8qPeIkXvswUwHeuusWnY2s8wTBlS+NaDQ7TWdH7hU=",
+   "module": "sha256-y+SKv9Hi8T0b9jFj4ahIlAesW1nKi2+gxy4LnHMagKw=",
+   "pom": "sha256-A8TSXImAZu4Wmyv/PIhl8X0J0M8S+drx2RgfF+7+U9Q="
+  },
+  "io/ktor#ktor-client-core/3.2.3": {
+   "jar": "sha256-NN+8BT8xrQwxi5C7HAEsHRT+WlLdfmVn34xrTH7zrLo=",
+   "module": "sha256-gDCDZMubXzfkfBtPZrZxdKpQrzT1eqqZ/Quqt7uK1q4=",
+   "pom": "sha256-nH9OPK6DF4DLi6T16dXwVRbJIjyku+BAdTvMirMZXik="
+  },
+  "io/ktor#ktor-client-darwin/3.2.1": {
+   "module": "sha256-BLoSg4rPiEkr3z5n3+zFxHrwMzQ0A+cNIXYpWU+EpDU=",
+   "pom": "sha256-KpY5iKi4zNnf3jJw/+olHQeKZx1RK6MvkZWOQLd/IwQ="
+  },
+  "io/ktor#ktor-client-logging-jvm/3.2.3": {
+   "jar": "sha256-aef7r47suAspV6e6vHV2JNYNueNXtxVbiO82S968nDc=",
+   "module": "sha256-t7EcUxr+OYes1+YAWNxaeaQY3tkaBmr9xAgKtNod7IY=",
+   "pom": "sha256-dSEliWanPyIkE/aqgHnWG8njK3/I2jiDv957GfzpDTA="
+  },
+  "io/ktor#ktor-client-logging/3.2.3": {
+   "jar": "sha256-yZ1JZTztN7x1HJw9vkr98ALfD2O4X8+pFUK0viluXZM=",
+   "module": "sha256-L34IeMZuUGtXT270k70Zv41yWCISas011/IuturcoCI=",
+   "pom": "sha256-sdNWJP6tkO03i1nAi5Zni/qVfbao56at53W6r7XcU7w="
+  },
+  "io/ktor#ktor-client-okhttp-jvm/3.2.3": {
+   "jar": "sha256-tfcsp1OU4BL5DttbzG+Frmazfycqo5b1ZSrU+QSs+LQ=",
+   "module": "sha256-8/OLQN3O6S+8hkooDJMi+4oHmLDM3tl+9ONqhK1L3+E=",
+   "pom": "sha256-E/gG1gjTGDBDPe3bukyVMLZ2AOuNFLVR2i5RzxPc3Bk="
+  },
+  "io/ktor#ktor-client-okhttp/3.2.3": {
+   "module": "sha256-9riqyqWjOuT/vPWVk9bTTK1IYTqs1eikgkHH6UA8kI8=",
+   "pom": "sha256-QsWNeqdKprFwBr/P2o4znS2EoAH2eZCzw/VP5tzs9nY="
+  },
+  "io/ktor#ktor-client-websockets-jvm/3.2.3": {
+   "jar": "sha256-q0h8E4ZObwjb2As3jNbB4YHEIhcoD/DmfsCnPlEZWP4=",
+   "module": "sha256-p9L+qBvWen6VMG0IqDPjtIuEnwlX/RRMQQedXEijix8=",
+   "pom": "sha256-AfIR1rRD+S8b19Z0zUrQ+mEvtODgdBtg5FkpGQWNY9E="
+  },
+  "io/ktor#ktor-client-websockets/3.2.3": {
+   "jar": "sha256-oWXFYzA4xJndmTG6YultPtBhJoKjba7qz4hbFthqC78=",
+   "module": "sha256-RBvKVMaTS50Y+0F2Fd3l9KBu6za7m1O8MEDXCqXNQGU=",
+   "pom": "sha256-tm/hcPzMqyeIh1uh+XNyx/+cUYifDkKlY4iLXkn6xZA="
+  },
+  "io/ktor#ktor-events-jvm/3.2.3": {
+   "jar": "sha256-glzrZ/fNkA3hBWG5Q7Y13lFRvghB3SGl+YaJbUK+898=",
+   "module": "sha256-Gt7aw68ILkhJOTIKVYkJUfAEh1BU4VPvhXuXShTjcO4=",
+   "pom": "sha256-LpjFng/rdJBrnXb980B91GpyigNVcY5fK+MUHk8yiDM="
+  },
+  "io/ktor#ktor-events/3.2.3": {
+   "jar": "sha256-RNGble5oTCaIntVgCM1w+P4szzE/ZnbGU9DjZtUaCd4=",
+   "module": "sha256-NjnGkDzmbBh6U1YDaG57ui5DV51Y6Jt/lNLb7cP3pgc=",
+   "pom": "sha256-tCKt6liEZnCtRLb9PWoeXxoCEodkdvvdHLpi9J9dm/c="
+  },
+  "io/ktor#ktor-http-cio-jvm/3.2.3": {
+   "jar": "sha256-bwu5H6YB+NScctNH/k1W46UuXcQf0lZm4YfLq5SkVkU=",
+   "module": "sha256-Ta4BEgf8e5XCYf7GOBFfttQk2mYPgwZjkIP70KV92Xg=",
+   "pom": "sha256-51n19bi/bpMh7uDfwzmCBHQMi9uh7MtQ22wiAd3gokc="
+  },
+  "io/ktor#ktor-http-cio/3.2.3": {
+   "jar": "sha256-1b7WTQERStzCuwtMiVPhREUR1lLC5DdSWNHFa1unAf8=",
+   "module": "sha256-iRZ0zz684HTi5ogTXomApTD6YLRikK5UMyuZ0zn40ls=",
+   "pom": "sha256-iI/OYohyl/DhTNdHhFGB5+khfkdWeH8O6m2C+3ez30A="
+  },
+  "io/ktor#ktor-http-jvm/3.2.3": {
+   "jar": "sha256-KfevHrbjUH5rmsrab3lmTLAvmcBQsBNoS2ZLl954zmY=",
+   "module": "sha256-e/Ec/3p8oZ5vtkXaGqf8f1V+Hy1pgqXdpN40mSq9PwY=",
+   "pom": "sha256-izf/ET+zQPxv2BQWtwhxUPj1w8TriVlbNGp9SqHFRVA="
+  },
+  "io/ktor#ktor-http/3.2.3": {
+   "jar": "sha256-x3/cJqXTGYbHzfp9hzQou3WqGFiH3hZwzuVNHQL0E/o=",
+   "module": "sha256-MbHdY9iYOZSJnGXaubg3Kw7poCpjdx/fmYWgKzKQz6M=",
+   "pom": "sha256-JeHVt/xVCXcFosSMvv3ncwcU7ZMeDLcx46gZHcGYTA0="
+  },
+  "io/ktor#ktor-io-jvm/3.2.3": {
+   "jar": "sha256-MraE+2yW9I4YoPQYThm7HLfSdTHwSNiIx+0TdP+dfMo=",
+   "module": "sha256-P5I4nG9SxuXHJiGnboME/WY5tznlYxrt7ZemFdF+iI4=",
+   "pom": "sha256-DdPxJPyvEPxWbOkaXG5VUrFuUzjGcqu6MG262Fpcw4s="
+  },
+  "io/ktor#ktor-io/3.2.3": {
+   "jar": "sha256-D8DTgLacMG+LqytwHIFLRjoBmH+JjhSUnPmyaNo2GFs=",
+   "module": "sha256-m5hOGq7etcf7F16M8q4lqP24yGi5H4g2CKDGvhBO7nM=",
+   "pom": "sha256-V/8clI4crk7eAbLmAfcKR4QMdA+ZiC8LGx3pnOvLtQQ="
+  },
+  "io/ktor#ktor-network-jvm/3.2.3": {
+   "jar": "sha256-iFRnMhoFbq+LtWLnOdNYYEujHpeztpAT3k5PYUVwPO0=",
+   "module": "sha256-cba/HBklacZm8sfuBlZ90f4oHlW4mMjENAn/AqQ4nfM=",
+   "pom": "sha256-k6PhLcih8BbdaNhWzq3Ur77cpqk3R9ombdrEb5ux074="
+  },
+  "io/ktor#ktor-network-tls-jvm/3.2.1": {
+   "jar": "sha256-ysIy2fZw5gpZHmblxaRAo7+niYwq25CJXunyTgc+RCE=",
+   "module": "sha256-WXCC5t8bncYhwcEDoHjiTmskqTefofeDn+zjBkVSAGo=",
+   "pom": "sha256-Wj95AtDhiawvoHxq6P6fwbVi1wRaOykZfgIjsVLVyZY="
+  },
+  "io/ktor#ktor-network-tls/3.2.1": {
+   "module": "sha256-jB5JUHzuqeh82FApg+g/4dVwrmjoZ8kehpQTI6Z5B+0=",
+   "pom": "sha256-X0eKpXJScypB/XAJuYmfWx5yRYU5NZNonYj3cz4YxVs="
+  },
+  "io/ktor#ktor-network/3.2.1": {
+   "module": "sha256-xr+czwCWvErz5m1zIpVhlFrHUzHDR+fGsz76UhX5e6s=",
+   "pom": "sha256-S2Qkr4/SG+AuPBvw59kJte/RYQhPOIOVQINmY1GBeIw="
+  },
+  "io/ktor#ktor-network/3.2.3": {
+   "module": "sha256-Zhr2MX9Vmx3MK+c34kV534EtZDs1/99KdUR0Tl5H5ms=",
+   "pom": "sha256-2sBuNQnO2a9k9E0lYg1YlvCCUKEyGli1n91qJsgjYew="
+  },
+  "io/ktor#ktor-serialization-jvm/3.2.3": {
+   "jar": "sha256-vva+Uo3zqLtYS71jGUakbECy0iHvASH067S8F/Nb7nM=",
+   "module": "sha256-ci01sc8mYTIccMUJCohwZm+Tu0bPSbmF6lwqx0K76YE=",
+   "pom": "sha256-/Dt8q9BtH4z0bMqSA1QqcZ6rEh50art7kOwDGOSJadw="
+  },
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.2.3": {
+   "jar": "sha256-JbV1lcOymK4/rBGmIE1evkHW7SfZuLObk9T0V3nD5bQ=",
+   "module": "sha256-mZLrukTMaYwDvhiyiERcAQGgoFTxR/AWqzhPvQ86euo=",
+   "pom": "sha256-rOHmALhR7LGRJZ7+tUYjmxmwKioECHIw6ig/Eft7RNA="
+  },
+  "io/ktor#ktor-serialization-kotlinx/3.2.3": {
+   "jar": "sha256-VFjF3RTrUGLufH+u2FZfQIlvnRQ/JNqa2S17u3AjmGc=",
+   "module": "sha256-64t6hmuhn5cRsuiSrOyc/Xk9vrphFK5YBoZt+Vg3+LA=",
+   "pom": "sha256-HMxuxZBvYNUd4Pq8wEsBRKv0a6Z7lGunBYaiEKDiQ2g="
+  },
+  "io/ktor#ktor-serialization/3.2.3": {
+   "jar": "sha256-z86bpgDZCbhyIYQP8mcmhdkczac4vWJ6fHExj3Muo7M=",
+   "module": "sha256-RyPlaOzdRmewojyhLetlCAArXhDgx1jGAxl2zNhXtps=",
+   "pom": "sha256-j57KKp2qdmA+xx0QPegpOLrTigkXN6rfxZayjbySn4k="
+  },
+  "io/ktor#ktor-sse-jvm/3.2.3": {
+   "jar": "sha256-iNZ+NsEgg9VXvTnirzz11h2/GNHZ/mXiyEBHurgV3ok=",
+   "module": "sha256-QHveEwI30SrYD2NNtxJ8oqLTfm6dyiO5u++8qPz7AbA=",
+   "pom": "sha256-4e4BdECvN+r7BI8SSUFSr0EmZ0f5lwkZ0sVjw5CoS8s="
+  },
+  "io/ktor#ktor-sse/3.2.3": {
+   "jar": "sha256-v9hOEB0EWPlspi7NUPfSf1tkRBqAey/BBfNHccOEHg4=",
+   "module": "sha256-5Se+i4AACL4MEWx5Mef+dUvS7PGTB9y4teE6a5Ll1bE=",
+   "pom": "sha256-ogw2EZXBmOfBVG7sm7qkpaX6clOLh5E0kID43o3Yuss="
+  },
+  "io/ktor#ktor-utils-jvm/3.2.3": {
+   "jar": "sha256-UM2PfITl0NM3WcScOLkgpCF8Vwvx3SK5BwZc6tHZdDo=",
+   "module": "sha256-HyTK4coloQjwfH84Lz0l4xYh8YO18VNHK4/hEJYCWNM=",
+   "pom": "sha256-vX/XqrN3QoCAHUfwtQnYP5n1SIumSCn57hbTplbMZDA="
+  },
+  "io/ktor#ktor-utils/3.2.3": {
+   "jar": "sha256-HlWv1H3xXDylUn2CUhdM5s9dccSvdCukqBQsZ8YsrvM=",
+   "module": "sha256-eAav+kVPrf388Vur+934BW+CP8hVqevIHxBqEEXmZwM=",
+   "pom": "sha256-ruj4EZTVhtWm5kOb+Wk3jrRi83WB5FwHHE9gPOmIHI0="
+  },
+  "io/ktor#ktor-websocket-serialization-jvm/3.2.3": {
+   "jar": "sha256-ZVNsfjWbD2Z5gfUWOSzO+BiT7V1sQpz31Y84FB2Zsu0=",
+   "module": "sha256-xo/mmsi+h35Nt6v9eSIyWCjaBipTy/XKBppyqjwVALE=",
+   "pom": "sha256-IcCYA80Tn+qdGM0fE5WAMj/IFfrJ313/mFMit3ff3zw="
+  },
+  "io/ktor#ktor-websocket-serialization/3.2.3": {
+   "jar": "sha256-jtZhH/yJ1u4+0/TcFz8D/u2F8GHcKKNEHRlYyC7+5bQ=",
+   "module": "sha256-W5JtCN36dLfIlo8xtbuuM0dm92QpNR7N0zyXrkuK8DU=",
+   "pom": "sha256-EY2YxBXB9YKCug+/gf1JCOyFFHnqArwgCzxpjKfDiCc="
+  },
+  "io/ktor#ktor-websockets-jvm/3.2.3": {
+   "jar": "sha256-0FFZjkqL0dM+OwvTOWaKQ7yPZoPR8CQOekbtrnqgKvM=",
+   "module": "sha256-qetx7b3i46O81NiqDqaJi5VuwoLMlog4SxG56vu1IE8=",
+   "pom": "sha256-s4EaAh/HPYpo85KReQKqOdBrvpK3TaS3HAX0jIisRyc="
+  },
+  "io/ktor#ktor-websockets/3.2.3": {
+   "jar": "sha256-gqld25uvFj5ANu4tZuaKKDFcX9Lu65fqoh2ApF8CTog=",
+   "module": "sha256-RHymLZzr6nFMHHZjTzOjUCre03MthPdA/krNWqIyWv8=",
+   "pom": "sha256-2KXN4Z3BNv5rr4nhbvqiwUO7Ezu2dknfSg+oUxYQShw="
   },
   "io/netty#netty-buffer/4.1.110.Final": {
    "jar": "sha256-RtdOeRJarMBVwx8YFS/cXUpWmqjWAJEgPQuqgzlzrDw=",
@@ -2536,77 +2464,77 @@
    "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
   },
-  "media/kamel#kamel-core-desktop/1.0.6": {
-   "jar": "sha256-wG4IrBw+CkpBIPcXferQDdUmtGfaxBfIZ8NSWOiZk8M=",
-   "module": "sha256-VU3MpwVYR+SNES3xh8zQIDnwhmxH4VzfdLwmVP3SGfI=",
-   "pom": "sha256-kXrYBmAYyQ5NhsQwPulfExtWbZzulBO3WGsGJ0bx0Kw="
-  },
-  "media/kamel#kamel-core/1.0.6": {
-   "module": "sha256-DaLGNhTtGWftAZ/mjdvBBzSeLNEFHRvojL1j1eSt5dA=",
-   "pom": "sha256-ahgVUCdCeThwK8vNI6MV7kUPxO5rn7x9grKnesBhRFc="
-  },
-  "media/kamel#kamel-decoder-animated-image-jvm/1.0.6": {
-   "jar": "sha256-giSZznA98anVSB+1IvvIdrB+dJ5nPWILpMHe20V4rvE=",
-   "module": "sha256-N+E4a4sIujiZntQ20G9HHUDIwHUvPL6pj6Tevdpk0a8=",
-   "pom": "sha256-dewkQjnaCed6CeXx/74cIFK4BYQoKC1XFhiwVsrb42A="
-  },
-  "media/kamel#kamel-decoder-animated-image/1.0.6": {
-   "module": "sha256-V6xa5gPkTBBMngoEBXa2td7tUNsvXWCEz9P4/95dqls=",
-   "pom": "sha256-hdtSPMrKRoeSBeYX/2hmYzS4Ld5RR6xbARjuOb3jQLM="
-  },
-  "media/kamel#kamel-decoder-image-bitmap-jvm/1.0.6": {
-   "jar": "sha256-ffbNwUGJzQci12Ist0EnDnNGkg3pBUOUCcy8iJxWaIM=",
-   "module": "sha256-3R0ghY51yny+QEjNXTg6wocSw9lTDBR/ypCSemvzTg0=",
-   "pom": "sha256-MYUhuWiAwmS+vHz6wndyiXYtrRpvJ5mZT31g5cxq87E="
-  },
-  "media/kamel#kamel-decoder-image-bitmap/1.0.6": {
-   "module": "sha256-taT4tHDPbUtpvhdMVJOzouGwa7ScvWMHs3LrNdvzqS4=",
-   "pom": "sha256-T+S0yX0oV/MpirfznMg0lsZLGnrBq4y+kaQAsQjeuNU="
-  },
-  "media/kamel#kamel-decoder-image-vector-jvm/1.0.6": {
-   "jar": "sha256-QDl8F6hdO+TV8Z1fkjzaWOorg4Co5A0SyGs1T6XaNQ4=",
-   "module": "sha256-pXz3e8u47T4qNXoG6kBxfBLo+fSlBK3EmmRMyHAbXpo=",
-   "pom": "sha256-yB5nwtxoScAx74mi7di0rasVlDgK8IadCNIubAFQ8sI="
-  },
-  "media/kamel#kamel-decoder-image-vector/1.0.6": {
-   "module": "sha256-j2klK86bLaDiDONfHxADU/TuWmP/7YSph2nWKhgDMKo=",
-   "pom": "sha256-AQT12E5njjyg32cMra6T4dfUjsAgCyatBExBO2pjqIc="
-  },
-  "media/kamel#kamel-decoder-svg-std-jvm/1.0.6": {
-   "jar": "sha256-mJVQHQuB0g/IdMJc7jXk7jV/hgCqQq8GiDrIokcjufQ=",
-   "module": "sha256-+k1g+pk+hl8qJ3bwPsMJP/X5t7ivumZhz99yCCYjnUE=",
-   "pom": "sha256-+QOIGeLL5OV8DHN14dzZ/7XBfD2ECW2d/H9g9Tz7Qdk="
-  },
-  "media/kamel#kamel-decoder-svg-std/1.0.6": {
-   "module": "sha256-J44sHpthTT/+fBxxfTvzYFpYGRV+Tf+2cl2PX08Gkp0=",
-   "pom": "sha256-LsZWOB0SfQvNMj8n2Go7NOvmDyxP8oXztONU7pQz/5M="
-  },
-  "media/kamel#kamel-fetcher-resources-jvm-jvm/1.0.6": {
-   "jar": "sha256-/3adsLLAdoG8GTfgnJIlybdk5tvg2Bl9HYOfp10VvXA=",
-   "module": "sha256-uDdBrTc2uYtoHJPeUdeksn7A7INCnicmvmKxxBYPHYU=",
-   "pom": "sha256-iV9UUY/VimW4AT2xKAG3MzoLqJZT2Y4mQFNSsSRYfMs="
-  },
-  "media/kamel#kamel-fetcher-resources-jvm/1.0.6": {
-   "module": "sha256-DsjkR1UZJc9g2VbOXSRHGfIPdh9itF0FxsvP/2pVyo0=",
-   "pom": "sha256-R70vqGd7vTAeYgSLcNNgRutJsBhNRd49+VH4j6a6/JI="
-  },
-  "media/kamel#kamel-image-default-jvm/1.0.6": {
-   "jar": "sha256-Tifld5YlHAiEb3v826fMV5cZAxljoji4hENz/mkCxYk=",
-   "module": "sha256-asUCT+h96ZSOCLEjXtfGnKlUIj014A9pSVA84R4vssc=",
-   "pom": "sha256-Xk3ZX14k/qUfLV2d7lEhTs6BKXmLEHSKh6yuLHjUBYw="
-  },
-  "media/kamel#kamel-image-default/1.0.6": {
-   "module": "sha256-IuS2LmfZmrIGV9Fa0MCR0ch5kVAaNmANAyI/jcw5Rck=",
-   "pom": "sha256-+8VNbXDBeGHtMc796pwYjyBX+5ATim4v8SIqM12AxvU="
-  },
-  "media/kamel#kamel-image-desktopjvm/1.0.6": {
-   "jar": "sha256-4/p+EV9eWAl+cnYVz+N8ChJIS88fttFiAgt3lE1Lk+Y=",
-   "module": "sha256-/Zf+sUALQt24O8ORr3N/tVZm+F4LWW8UYXRiiLxebxQ=",
-   "pom": "sha256-IJieYj9byYcRnSvrIZW1/9fInjS/RipM0tq/qk28+qc="
-  },
-  "media/kamel#kamel-image/1.0.6": {
-   "module": "sha256-4kwxLZt9IGZUEnnRBhYJw+ALoflb9cp0rdC/mbAzZ/E=",
-   "pom": "sha256-axT5/CG3kg4nUH2pJHnj4cQ4USFv5rZ4rE+gduYwLKY="
+  "media/kamel#kamel-core-desktop/1.0.7": {
+   "jar": "sha256-Yg4cS5FTDy3+8yfDs9cKhjzQZS8apujNsfSeRvXDmzk=",
+   "module": "sha256-YeSKKX/iEgKCF+civK5yJbFiPUR9axwzNB3EZxlJCx4=",
+   "pom": "sha256-ynupzdbr+YXJ/UJbu0lQUOPw1GnB5AqA3klUv0dEJwY="
+  },
+  "media/kamel#kamel-core/1.0.7": {
+   "module": "sha256-0C4cd3afMfG5MYfBq3v4tz+pto3p3Hm25aSG3GR3G9Q=",
+   "pom": "sha256-pxujQdPkjk9OSmiRs+nA8hs557Ttb/OO3wZTWi/rAhs="
+  },
+  "media/kamel#kamel-decoder-animated-image-jvm/1.0.7": {
+   "jar": "sha256-uFFeyWH79TrqircXANoT7G6JjUuPmr/19jKf8tLS72c=",
+   "module": "sha256-eQ2SY9ILYiRzbxVJZ4JqSmCX4CPhO5vvNhq7K/hCGF4=",
+   "pom": "sha256-JBzOh2aWWCUt5n2qlgGXAeO7MTmS5H+Ky/bRdDgU4OQ="
+  },
+  "media/kamel#kamel-decoder-animated-image/1.0.7": {
+   "module": "sha256-0SCRZyll+Kz6swjAooLUs9WEghboBZa9t4IbYyu2rEE=",
+   "pom": "sha256-1Lcr/PV5Sr0L4Cu73GgIyAc1uS3lG3YE9svlo/GrdMo="
+  },
+  "media/kamel#kamel-decoder-image-bitmap-jvm/1.0.7": {
+   "jar": "sha256-gMHMbEUjUPdt7pWNqJs+ljvqtZZWLo5aixuncMWKwj4=",
+   "module": "sha256-umagCCgvTqlufVf5OMlnDnMcWrTJNbN4rY0YgD+WP8U=",
+   "pom": "sha256-XMyGNWy4R56xYVOPYauRFyXaNCY/MQoE4iIrm1Zfwww="
+  },
+  "media/kamel#kamel-decoder-image-bitmap/1.0.7": {
+   "module": "sha256-y2mAWkcCQdz8kgJiAxcB2q5Q1FJX70a6S4DFBVJw2vo=",
+   "pom": "sha256-QteKSjFw58AoCyeSqDhAw9LjlJi3s5QfeEDFWrnzwBA="
+  },
+  "media/kamel#kamel-decoder-image-vector-jvm/1.0.7": {
+   "jar": "sha256-I4CLp/AnTA6NKD7QCY8trbGPcoWuxli2IT8rdYY5CQc=",
+   "module": "sha256-G6JcTAmTyhomY/oLwv08iJiNztHwhmocM2SrDyobH+Q=",
+   "pom": "sha256-tkvT9a5An09j/ZXAsrtOtPZDJAPLX1ExrVdFUQwSYAc="
+  },
+  "media/kamel#kamel-decoder-image-vector/1.0.7": {
+   "module": "sha256-Os07rIwyWuwU9okLq+T+IZL0EURU3SzSZzriT2o+bLE=",
+   "pom": "sha256-WOfIK/cHSM46Mg4p+YLQYhYTJ42nkSEpzVlAjAanG8g="
+  },
+  "media/kamel#kamel-decoder-svg-std-jvm/1.0.7": {
+   "jar": "sha256-EK316jKn1c7DgbpaTd3T2nwnYt7+V3Qe0GH8/+wyxbc=",
+   "module": "sha256-zpC7sj9S15vIIg9bXxcGC9BVvmj0c7+mCPSUxeoRdDg=",
+   "pom": "sha256-UuFbO32UjYXGZR/N6LUEIxFQnzME5su95rSUkQ0az8s="
+  },
+  "media/kamel#kamel-decoder-svg-std/1.0.7": {
+   "module": "sha256-4Rh+vEibBLJNgSkSFvofwcPuYSuOUCdFLiLhffm0S3Y=",
+   "pom": "sha256-VH386nVfHXs1/mniS7mbnzDhMkaSXsSUgzMZ5dhzsoY="
+  },
+  "media/kamel#kamel-fetcher-resources-jvm-jvm/1.0.7": {
+   "jar": "sha256-ZZqjLlpOMVQuuNCQRoHUv1YBF6q43hrv39r2CStmbHw=",
+   "module": "sha256-qCtom4Xk45RixEIgs3vqpHW2Xv6H6Rdu0a8Qg8j5En0=",
+   "pom": "sha256-gy87wrWehOfkbJtY3TzewiQikPmxhhO5PzUmb6ryRs0="
+  },
+  "media/kamel#kamel-fetcher-resources-jvm/1.0.7": {
+   "module": "sha256-KezbHH+4RrNPUrts3CuJqp/UjEpJKolFBhWbqHtF4NE=",
+   "pom": "sha256-0wv02dzfeqp6iaNRhA2DSImP/YRhUap9mpjQ40q7Loc="
+  },
+  "media/kamel#kamel-image-default-jvm/1.0.7": {
+   "jar": "sha256-w3zdJUxB73y9yTf6yg4A3BQzrfxjy6z8FDQpSfmDu6U=",
+   "module": "sha256-qHFUPAKn0mwzJuLg/j3VZBo7GJGIqUMkFiG0f/DMaVI=",
+   "pom": "sha256-PUQ5V8Y5KtFw7WfaBHSoRWw24WIL9Cb6ldJXw/92wYo="
+  },
+  "media/kamel#kamel-image-default/1.0.7": {
+   "module": "sha256-DXTcOZBFm5d/Gompgq3npl0CcXZu/zuOh99BpqQ2FWQ=",
+   "pom": "sha256-UsI+AYAqZLTgLsTQhI9BTDwUi63gmKJQrrKaAK4ec0M="
+  },
+  "media/kamel#kamel-image-desktopjvm/1.0.7": {
+   "jar": "sha256-apJePBHRSMzruRriER5Y3Jk+lNw2bVRw8KjpHnWC3ks=",
+   "module": "sha256-kmMbFbErrYaon3GdfC8QOoliLKOxy2haACuz+oshm8k=",
+   "pom": "sha256-yqwqaxo4j6Exw1drJhuB+KciP4MS8PYuuDYXLP5cQhk="
+  },
+  "media/kamel#kamel-image/1.0.7": {
+   "module": "sha256-cPHPFVyNSLnCOZJKfIAW+9XLmQH3YZ4fd6NCpZY7v6U=",
+   "pom": "sha256-dp7aUt+NchkrcaBXx/yw0li+6qwL0bPIU3DJ+ibVp1Y="
   },
   "net/harawata#appdirs/1.4.0": {
    "jar": "sha256-5ImfxeiiZ9P4LUl+4BtIEKSxUCPnqBrwqlR5HFe8bBE=",
@@ -2670,9 +2598,9 @@
    "jar": "sha256-8ChUbXAya5MxSk9EjP0he1C4AewgMTzUYCipRgT0bWY=",
    "pom": "sha256-MgwRUMLF3ECTdCP56IjhDZ6LLU4TRsNJhkgWuir+Of8="
   },
-  "net/zetetic#sqlcipher-android/4.9.0": {
-   "module": "sha256-KI2zYC7myBnECW+3Saqb7imwCi55WR9+7jEm/0+Tnhw=",
-   "pom": "sha256-dC8AWva9vXMh/0e9Ql0Oc76OVzSsb00eUe70prT4SgA="
+  "net/zetetic#sqlcipher-android/4.10.0": {
+   "module": "sha256-IcKF/OPwL1QtsYPV6+Esxm1B0FqqQ1ON9n7k8yzLgMQ=",
+   "pom": "sha256-PcYk3175luf2TtOpLV6rGd8FfJi4oLOfX2Gujv43nos="
   },
   "nl/littlerobots/vcu#plugin/1.0.0": {
    "jar": "sha256-kNqd+zfMHidMTDImKE4AFIbPcz2XwNp7kvwiRlECT0M=",
@@ -2700,13 +2628,16 @@
   "org/apache#apache/33": {
    "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
   },
+  "org/apache#apache/35": {
+   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
+  },
   "org/apache/commons#commons-compress/1.21": {
    "jar": "sha256-auz9VFlyillWAc+gcljRMZcv/Dm0kutIvdWWV3ovJEo=",
    "pom": "sha256-Z1uwI8m+7d4yMpSZebl0Kl/qlGKApVobRi1Mp4AQiM0="
   },
-  "org/apache/commons#commons-lang3/3.17.0": {
-   "jar": "sha256-bucx31yOWil2ocoCO2uzIOqNNTn75kyKHVy3ZRJ8M7Q=",
-   "pom": "sha256-NRxuSUDpObHzMN9H9g8Tujg9uB7gCBga9UHzoqbSpWw="
+  "org/apache/commons#commons-lang3/3.18.0": {
+   "jar": "sha256-Tu6ujSDAeKu2SwFewVit04OsWBVxzdxFxo8MmuAjByA=",
+   "pom": "sha256-qiVLNztvbUa8ncqGMxsHKoq4brJeqZIf1Dlhg5LpihY="
   },
   "org/apache/commons#commons-parent/34": {
    "pom": "sha256-Oi5p0G1kHR87KTEm3J4uTqZWO/jDbIfgq2+kKS0Et5w="
@@ -2720,14 +2651,11 @@
   "org/apache/commons#commons-parent/69": {
    "pom": "sha256-1Q2pw5vcqCPWGNG0oDtz8ZZJf8uGFv0NpyfIYjWSqbs="
   },
-  "org/apache/commons#commons-parent/73": {
-   "pom": "sha256-TtRFYLB/hEhHnf0eg6Qiuk6D5gs25RsocaxQKm1cG+o="
-  },
   "org/apache/commons#commons-parent/74": {
    "pom": "sha256-gOthsMh/3YJqBpMTsotnLaPxiFgy2kR7Uebophl+fss="
   },
-  "org/apache/commons#commons-parent/79": {
-   "pom": "sha256-Yo3zAUis08SRz8trc8euS1mJ5VJqsTovQo3qXUrRDXo="
+  "org/apache/commons#commons-parent/85": {
+   "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
   },
   "org/apache/httpcomponents#httpclient/4.5.14": {
    "jar": "sha256-yLx+HFGm1M5y9A0uu6vxxLaL/nbnMhBLBDgbSTR46dY=",
@@ -2860,24 +2788,24 @@
   "org/codehaus/plexus#plexus/16": {
    "pom": "sha256-aNTu1lo9u8NC7YDdE4++nGfLf7TCq8T1IBzbW59kWGg="
   },
-  "org/commonmark#commonmark-ext-autolink/0.21.0": {
-   "jar": "sha256-PNV9XR295yTmcAxTpZBTS7JPPiaV/zUF66MtxMd4G6k=",
-   "pom": "sha256-1OMcYi/1xtxZ/hpD4QiajBEETj33kLNAGh+IkrT5HhY="
+  "org/commonmark#commonmark-ext-autolink/0.25.0": {
+   "jar": "sha256-bf+1o+HiR/EF91iZh+kRAw+cnr16JYkXAcdKrUHSEZE=",
+   "pom": "sha256-PC+K66Ua8IjGE+xEiwxz2TvFS/G3WOpORdzH7iAcoyk="
   },
-  "org/commonmark#commonmark-ext-gfm-strikethrough/0.21.0": {
-   "jar": "sha256-te1voYIU5YjlAjhdleh4qBUPEix6h0p1o4loKDe5Bvg=",
-   "pom": "sha256-YUcbBbnr15yb1LM4cRjC0Fs6Qbq4qUC9iACg7r5CcUQ="
+  "org/commonmark#commonmark-ext-gfm-strikethrough/0.25.0": {
+   "jar": "sha256-3kJdmyLXeT9AYmCOhVkyewp0nalM8KVHZcAgKJkaNgk=",
+   "pom": "sha256-vG1yNgvC8DypEE8Ko6lCM2KmJ4YogMRBarDkX4mKzyc="
   },
-  "org/commonmark#commonmark-ext-gfm-tables/0.21.0": {
-   "jar": "sha256-/AX+mR8iVKsMj2zLnwtuwcK23zUDie0+QRrG9S56deU=",
-   "pom": "sha256-tXXUmiG++rihilgOkhInJCCwaK/tfJSYSIoI0bZUIqg="
+  "org/commonmark#commonmark-ext-gfm-tables/0.25.0": {
+   "jar": "sha256-WylmICcsSz7rxB4atwIDPJeUJYeEqKQNwP90FrqtlKM=",
+   "pom": "sha256-BR+9ZbynaMvuel0Q2XRKRX/9uFWa5KHe3KOVIXqRutc="
   },
-  "org/commonmark#commonmark-parent/0.21.0": {
-   "pom": "sha256-qeGddPQOEj3jbHAaUlIg2r5eMjVDZUfbek/TwJi31Qs="
+  "org/commonmark#commonmark-parent/0.25.0": {
+   "pom": "sha256-GhJxBZgsR4UFdYK/VwahgRMnKN74cMFXeCdpTYxXs/o="
   },
-  "org/commonmark#commonmark/0.21.0": {
-   "jar": "sha256-gQhKcDUEb+MG8NvxbvV6aNCO5clwBOqGfmK120bpivs=",
-   "pom": "sha256-RhGg7TfAGTzGANRRrUxFfT0NVBxaxlbI2ANL0s0NB1g="
+  "org/commonmark#commonmark/0.25.0": {
+   "jar": "sha256-CB6Jsjpz3DrzH455T0Fm5hBLJ7K5mbs6nOtFc/krjPk=",
+   "pom": "sha256-OQXRuldrIwZJb3P33+dfyaTlVfEBNZ0D9iV28bajpyU="
   },
   "org/eclipse/ee4j#project/1.0.2": {
    "pom": "sha256-dJWgenl+iOQ8O8GodCG9ix/FXjIpH6GOTjLYAx3chz8="
@@ -2924,25 +2852,25 @@
    "module": "sha256-JSQodP/N+XImI4vyCkkBbDugM+0nzr8hVTyx4r2VQqc=",
    "pom": "sha256-Eyk9XaBexAvYTGIVtKh/D3lpgv1ys3r2UoaaXx7P0kY="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-common/2.9.1": {
-   "jar": "sha256-0sTLm7NwHRv9Izy5jVK/zBztX5+qpOq/ForlxvJ02Dw=",
-   "module": "sha256-9neBOxw+XHHZZCkIDTkYVWCpyn+ZfjSBWM1ZrJWuZhI=",
-   "pom": "sha256-vBN1vjbDHQs01oBWkDwK3/mq9jSv5P7Q8qdJGX7OrLM="
+  "org/jetbrains/androidx/lifecycle#lifecycle-common/2.9.3": {
+   "jar": "sha256-shoUn+KMzMfs43tVCY0QAnq6PS4Nsx0S083JB97SNoo=",
+   "module": "sha256-udS+g7s45A9Gpl/Md5LNXpFUnT3UhZBoxzT8s0gcTQM=",
+   "pom": "sha256-7Rtqapg9bdMkhkv347+Xvog+C/OkYbE+/wc3vnXK8U8="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose-desktop/2.9.1": {
-   "jar": "sha256-LwSR0oCzdlHAxDeCM2lzo2MXkfd5sBChOUdfiUnTvuI=",
-   "module": "sha256-/NM5ff+LWLop5nPaDQexzZoITgqOK9mlx4y4KKwNJM0=",
-   "pom": "sha256-Cfj/T6vDe36+QR+1eSDfbspwZnBQs/9Iq3h2aoFxuCg="
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose-desktop/2.9.3": {
+   "jar": "sha256-oHi0QUV+wOEAB9zRY/+fLAQ3+bNfvJ7Gzq2C+OmFiU0=",
+   "module": "sha256-7CnWyd32NhS///QFC3W7/2RdzspYTAZ+xkGl0NKuLuo=",
+   "pom": "sha256-KzfOUlzjiFjClukcb9X0oDi5GyAyuQXwclqHwda/GP4="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.9.1": {
-   "jar": "sha256-0XHCh559LlG0DAQ/2lOYTE+YCCbYV/TqMRBbrOwdJoQ=",
-   "module": "sha256-Wm3gGfDp83OirTPFkrT04/Z0xj2H46NtHUeoK/qQGos=",
-   "pom": "sha256-jYivhvs6kPHMyv4POI9l/50esZttGFNdgXMoPZ4w8Mc="
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime-compose/2.9.3": {
+   "jar": "sha256-eAu+niVntidEIisqARx7cG8eZD0ssC/uD19IbphmptQ=",
+   "module": "sha256-9waQMltDiE7N2tJNv8U52FWiRk8TFgYx+3hwA75jT6Q=",
+   "pom": "sha256-P2OX8IC3eNkb/SVhW/5S6ObERaNlAj1ZOuZ7U4/2w5Y="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.9.1": {
-   "jar": "sha256-vsAz0KgkwwKKrh2EAmYwNyjWGmoWbBVyjYXnd39YpFo=",
-   "module": "sha256-wVlaSfTDIGpuMAJVn9hJkulaOD0VI4h3DZnyQodeO60=",
-   "pom": "sha256-Yc3EJIHM1WVpql5dobIRZ96//qDNZO/egrYli07nwc4="
+  "org/jetbrains/androidx/lifecycle#lifecycle-runtime/2.9.3": {
+   "jar": "sha256-ogx5laTNwqpuG1dr7SMmFvx3ydhNK578uznPLlSlV3A=",
+   "module": "sha256-5nOwadQMglzYZIUTa24O8vcTTmzyN/k5KnETWvnAiuU=",
+   "pom": "sha256-uUxH7Pbm36BOVcBgEmu4J3l3ZJZ7QePHhmpBfmTMwfc="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel-compose-desktop/2.9.0-alpha07": {
    "jar": "sha256-vkeGqLdCblmyj1KvZPQ6diQpTVnLFYoM4t6DCxz5w2U=",
@@ -2958,140 +2886,135 @@
    "module": "sha256-IhSBsiLN5Z8D/vG1BApj7DCAUCslM4XPY2kYc0egdLc=",
    "pom": "sha256-6PPn/FQM6/R0hW+mUl86X5ZLBafDgj1J3V6m0vVEBHY="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.1": {
-   "jar": "sha256-FVO1mFLR2dOSThWEq+4BePApbBT1QLKicq5TrD1A+Qg=",
-   "module": "sha256-9T5oUt0bJFkHvZRSHFF8EgqlOZ3wDw52ooezKTq916I=",
-   "pom": "sha256-icp4x+aBDQ7XeuTJs6bkxqkOxThbb7YSpdgf6MFDQdI="
+  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel-savedstate/2.9.3": {
+   "jar": "sha256-JrCC/VHwloa2kE9iZJ/LxuEtlRC2tYlkrFmkrzqVdpE=",
+   "module": "sha256-bAl5vBNyhJXzWcuqjIi0HsaMLZZOQj8dVCXhlRwrCCY=",
+   "pom": "sha256-p4YOa5TVEIJnyRpScphQO/jQgAHY2mNX3hsOqR9eBpo="
   },
   "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.9.0-alpha07": {
    "module": "sha256-ogKf+yqg35isaSjr4jAquLtMAyeECgVTs7tOzXScX+M=",
    "pom": "sha256-97MFxfdgLXWiNLhbl//+ybLpUOqzjOinW5x04tfA8ms="
   },
-  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.9.1": {
-   "jar": "sha256-h8uDwbpEXCseWwok/3COvvZtDufwgrGnVzmKXgX3erM=",
-   "module": "sha256-8eJo0eHkdxwlNYlwIkIof7RxhW3kXbaTvS4wLkYrZxg=",
-   "pom": "sha256-CZ47yqhbe6b5LC46lUOuAgY23kUJQ/GpHRa3QMfakog="
-  },
-  "org/jetbrains/androidx/savedstate#savedstate-compose-desktop/1.3.0": {
-   "jar": "sha256-zd0rFznOPGXKigQft74f78XDnWvbNXy6Th4Jd7ZNHuE=",
-   "module": "sha256-cGzWO1cvg9ExZ/c3qqBK3l3NIEz/Iyr/EdGZIj6i/UE=",
-   "pom": "sha256-0JHFbSr12E3ejcXVIjEDKSuTdTJhv1KqvvlxCko2M/8="
+  "org/jetbrains/androidx/lifecycle#lifecycle-viewmodel/2.9.3": {
+   "jar": "sha256-ns0rxhNl+0+j9vKEq6khSNv9PRrKOGYq1UvOysKrVUY=",
+   "module": "sha256-NBI6Ep3zf3FkulRH/BpXxc0x0R6p1NJKGeXjEumozqM=",
+   "pom": "sha256-nced8Pwa1DbF4ZsEk0Q1kYbT6UB7so1BIyjUqk50b7k="
   },
-  "org/jetbrains/androidx/savedstate#savedstate-compose/1.3.0": {
-   "jar": "sha256-/7aXRfiP+9jDcD1+s1RTm1fy6PZHvUOld0ZoK60OHyE=",
-   "module": "sha256-gpPnTuhPMIgv5sBmqntF7n6nIXnYK0aqlCmm3Mw+Ox0=",
-   "pom": "sha256-gtXU7jI1Zj6tA0qTgR2fFmH+8uKg68b086+c+z9l0c4="
+  "org/jetbrains/androidx/savedstate#savedstate-compose-desktop/1.3.3": {
+   "jar": "sha256-UijQcyEoARdHyNVvZRVlBaCy0psADTmMbxl5vA70IRM=",
+   "module": "sha256-4IZE/hJMXQnSIYwhgUg9oGT48jFqXdPwOD2jL198Dtg=",
+   "pom": "sha256-udiiFRffiLsXnWMDj6diAUmzSp5+/pPXrf0uDwJz6gw="
   },
-  "org/jetbrains/androidx/savedstate#savedstate/1.3.0": {
-   "module": "sha256-Ket3goGrNRdUC9N7BY8fmULH9FxsLN/nrN0t4z4ACs4=",
-   "pom": "sha256-twZ8PcH2q2hj1Q1ATaRiMcDoQZhP6OluUtpjwAFOxBk="
+  "org/jetbrains/androidx/savedstate#savedstate-compose/1.3.3": {
+   "jar": "sha256-WL3GXW+eQsq2sw0gy5I3EZOHXHHxtW+EaaKtVFtJPko=",
+   "module": "sha256-Z8M5WP5thMS+oqxLKuWgsI/mQJqYOLGnOqUa2VKO0Zk=",
+   "pom": "sha256-Ls7xBzwUJUfOMOhYms15fugAzG+BcINEksrwhNww6B8="
   },
   "org/jetbrains/androidx/savedstate#savedstate/1.3.0-alpha07": {
    "module": "sha256-cpaL/Cb6AotpCQc5zbZUJ0mWdNz9PnugwwVtATp2Ad8=",
    "pom": "sha256-g97jMHoGE1PdIJ+2g9hEBdlDN5caUcik+AxskVJnjmY="
   },
-  "org/jetbrains/androidx/savedstate#savedstate/1.3.1": {
-   "jar": "sha256-4E6yNhq2AcIMJE0lN4zmqD8I5pReKGTEh5M7D40pQSo=",
-   "module": "sha256-/dTQsApcRZbDUCNANv8P7F1Vf+v2KJIveyEJfHNd73w=",
-   "pom": "sha256-6b8ow0KDlRDGW0r429kqsMe+Ppl2u1ERq5Xzd6mhm8w="
-  },
-  "org/jetbrains/compose#compose-gradle-plugin/1.9.0-alpha03": {
-   "jar": "sha256-jVzHR6cqnFo6m4yPLmvAG+K1wqDzw4bjN/3jacAjzdA=",
-   "module": "sha256-sLr8MXo86x0PlRk8JYXo1WRybngyiq+bHnjukRArAKU=",
-   "pom": "sha256-kUzLRPXTWRMnNg1pZ2egFTsvEPwCja7sLwqBnQPLz3s="
-  },
-  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.9.0-alpha03": {
-   "jar": "sha256-pxy4JmCpR6MKK6+88ErFn3MNZkmV9gMlIxdnWvZdw9A=",
-   "module": "sha256-nTl8MLYwk4y5BbsXo34SZt81FWj15XjohABh7ka2RNU=",
-   "pom": "sha256-EoBQ5LWrFwqJgDSoVbxI3dVsp7ogMeQz0NfFEKVqNpQ="
-  },
-  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.9.0-alpha03": {
-   "pom": "sha256-SZbhs91nmOlHLPxXpX24Bs7ZcB1dGaEQmoSPmJq46yc="
-  },
-  "org/jetbrains/compose/animation#animation-core-desktop/1.9.0-alpha03": {
-   "jar": "sha256-fwA1UvOrLsgHyoXejmSBSICKIAL938SC9VHavtsgl9M=",
-   "module": "sha256-o0W3rLJWenjv3B1LS68EEtO4YjzjLLIUC2hJOTJbueo=",
-   "pom": "sha256-EZl4r3MFn6zT3FwecidqQGFa9/8E4S3hrhrM1m4Wnis="
-  },
-  "org/jetbrains/compose/animation#animation-core/1.9.0-alpha03": {
-   "jar": "sha256-E/dpyAeVnkCu8DankSQ8pcereFgTn04Ose+6AH1RHTk=",
-   "module": "sha256-oVqIZ88/6G2gNfzUBc/uv/IIlmz81gaHBTgRp0R7McM=",
-   "pom": "sha256-uE4tzjDEbHBJCJCuQCzBKfB2ejMed7Z6Q4gRcKjxHsM="
-  },
-  "org/jetbrains/compose/animation#animation-desktop/1.9.0-alpha03": {
-   "jar": "sha256-XAirRSJ7zJw+ftS+Hd/zBlTkFf0Xv1Vtu+2lGjeiDWI=",
-   "module": "sha256-ttx4+LqR4MB3X/g0RqcF52lpQUahoQMZEJ1Vce8WNEw=",
-   "pom": "sha256-OqFaPIyqNr6lM+210MOUj2CMTwia3xYpRxP9xrAEPC8="
-  },
-  "org/jetbrains/compose/animation#animation/1.9.0-alpha03": {
-   "jar": "sha256-bcGb2vnawue+p2Y0Xgvqxcg9iIvmMV9XotugTGwhbuk=",
-   "module": "sha256-79LyWWPFjpDMF0E0vFlCsE9IURRpurTkXmJ23Trqqy0=",
-   "pom": "sha256-HMUrWBoNVKYVWxGl3pWmc2HTSXnoJi+is6GWkKpU+Ss="
-  },
-  "org/jetbrains/compose/annotation-internal#annotation/1.8.2": {
-   "module": "sha256-6tQ9Tmx0RuQ3H8KpGRhBKUJXKCApYhbsE/hAOj0w9Ww=",
-   "pom": "sha256-GSS3emTUqvyOwlr6mUXq2MRmTSJGrKmU0vq60CxbsDE="
-  },
-  "org/jetbrains/compose/annotation-internal#annotation/1.9.0-alpha03": {
+  "org/jetbrains/androidx/savedstate#savedstate/1.3.3": {
+   "jar": "sha256-Pvh1iZismEb/1ftUz9bJjfMQrD3uHKmmI1SUGnYiLkU=",
+   "module": "sha256-rHan+1uyxqJPtRU2dPCsFraRv1FSANX3SFiY/zzaenQ=",
+   "pom": "sha256-Fsh3uoaj3ecWcsE2Fx3E9z5EjtBtG5u5qKSTEt1RpiU="
+  },
+  "org/jetbrains/compose#compose-gradle-plugin/1.9.0-rc01": {
+   "jar": "sha256-bpsGIl4Ea7v3VOdGUUzkkdryIjE6yHh3YBf1wRZ+tVE=",
+   "module": "sha256-EAn6PQMEj3hlfmiQ0PDMxSyyyVPxeMlp30EjyZuM13g=",
+   "pom": "sha256-EspFhs1PoewF+SGVFshoVh41lMt1eO3LydSKoGGEjII="
+  },
+  "org/jetbrains/compose#gradle-plugin-internal-jdk-version-probe/1.9.0-rc01": {
+   "jar": "sha256-hst3gjxVIPoFzXRaFhb+sz7OsiGWwOx1UhvJAoK7e6Q=",
+   "module": "sha256-S+BA9zzsdWc39Dw5vc+Sgq07u1epPCY91KjCQJwdKq8=",
+   "pom": "sha256-4SglRPI9e+/vUsV3uoksJ6nW1qsK1bpFTjWVBFm/7l4="
+  },
+  "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.9.0-rc01": {
+   "pom": "sha256-sCvqNXH1s41noeo+ffjHlIYwtmbZR+2WI1/j1enPgnU="
+  },
+  "org/jetbrains/compose/animation#animation-core-desktop/1.9.0-rc01": {
+   "jar": "sha256-ds9NCbUxL5qeRugKJwx2pxV6k4GUk/63B2+cjJhhBgU=",
+   "module": "sha256-sP6TQwH8JoC0Kt6eTO3M1h2XS+dyqnQ9BF1j5qGHZUQ=",
+   "pom": "sha256-tAPHF7X16SApkN61CJfAam9bn7KQeUj1HzVOShUAQvA="
+  },
+  "org/jetbrains/compose/animation#animation-core/1.9.0-rc01": {
+   "jar": "sha256-1+4Cj1mMGH9IebX29ma7CHJyIzPPbrlM5zcc0xO3c1I=",
+   "module": "sha256-O5zpdqH1AbeVMiapgatVdKZD627AJE4Sk7uf8QZ3mjQ=",
+   "pom": "sha256-sX6T7ERbKy2ZQ79RgxViYJ89P4Rrp2QHlAvnW7juPrU="
+  },
+  "org/jetbrains/compose/animation#animation-desktop/1.9.0-rc01": {
+   "jar": "sha256-+LkLWR0fjCyLVHzd2uo3CpmJsLLHG0IDi2f9so8SC30=",
+   "module": "sha256-LCk4R36csy7fNbYqjFhevf1xmFSpyfiVillfM+yhfKo=",
+   "pom": "sha256-NOurXZZ96jXtn58NcNin2EZy+BpiLHad6EKftvHqA88="
+  },
+  "org/jetbrains/compose/animation#animation/1.9.0-rc01": {
+   "jar": "sha256-N4ELMtWUSn5XoVTVi+IMKVpuEJjdvxTLimPLWFJIbIw=",
+   "module": "sha256-tcQGGdfeAhWsRzCdkBcSqddemnqHEiEzsvo0p9ttPQM=",
+   "pom": "sha256-oonMYM+7TLR9feAnbgprLakc/4xuq9GQF3+820J85Qo="
+  },
+  "org/jetbrains/compose/annotation-internal#annotation/1.9.0-rc01": {
    "jar": "sha256-WXuJPt69fsPuZvPGPJHjwjcz+JZ0XRe8cq72YYpHpo8=",
-   "module": "sha256-jynnbrJ+DGkNIlOLmNgyQsdCPirzJoGekHL+RJBNMYk=",
-   "pom": "sha256-JMKPMEwBk0WIFoVEUpI+i1TedxJwi9IEfKeFd3zfUoU="
-  },
-  "org/jetbrains/compose/collection-internal#collection/1.9.0-alpha03": {
-   "jar": "sha256-rZiL5OyWp1tRHfMM2U6O9cFPDZqedQjM7wkvW06hkKg=",
-   "module": "sha256-fAeQwQjS81TT04V1dSWyygP02+sWkcH5BebHDCeGQw4=",
-   "pom": "sha256-8O2JETJGxFxUFbkxzcM5G+nKJsNwPYkei26PIsQrHj0="
-  },
-  "org/jetbrains/compose/components#components-resources-android/1.9.0-alpha03": {
-   "module": "sha256-6z6NDmpXvxLESUy3yNxmg2lTC+BZTo489S4CyKyb+BM=",
-   "pom": "sha256-w2/QViDyUIy5im6xGAUjQaVpo+9DnNrTpqtVFGLDgAw="
-  },
-  "org/jetbrains/compose/components#components-resources-desktop/1.9.0-alpha03": {
-   "jar": "sha256-K/lUcVwRmw2B1vAVn/tdVcnEUco8k/ICTqwhD0218tM=",
-   "module": "sha256-HmifMdhLmmp7NMBhfir4KoUJuvck+usOWYg55qnTbD0=",
-   "pom": "sha256-OcJ9wKZMbKwaE5yQ5DZSiTJWxqeePFGlHpdKKuJOXOQ="
-  },
-  "org/jetbrains/compose/components#components-resources/1.9.0-alpha03": {
-   "jar": "sha256-dAsS2pRpOm3Re8AdIztq48wMCfMsfcsz3c5678XahpY=",
-   "module": "sha256-9/8MqLeFHAvgQO8daAg3EW5w6FBvkTmOIpF0MdlOUic=",
-   "pom": "sha256-/VttSxC/oP75WoOtnk9kT4wc7o4P5smEMr0qH06BXqc="
-  },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.9.0-alpha03": {
-   "pom": "sha256-fsc6zPPAJjZrooSv7zFQ7kT9gP+qyexbDUt12AJHfCM="
-  },
-  "org/jetbrains/compose/desktop#desktop-jvm/1.9.0-alpha03": {
-   "jar": "sha256-k80y7cddL32QX9x8/Y1Ei5pLuxiE7Rgy+IbcngP1NII=",
-   "module": "sha256-bvkZY+SAuwO7OUmd1rE8P2Qnr7UQes6NNfWvg42wIm0=",
-   "pom": "sha256-rGcq+thNI750798l6a0pSsgoPlFhlwFF893THOWwzyE="
-  },
-  "org/jetbrains/compose/desktop#desktop/1.9.0-alpha03": {
-   "module": "sha256-Vk8khI9e3AbVGowaTHDAdhXOKUIlFBOD1c/Kjl4bzqI=",
-   "pom": "sha256-0MPwCkfTHQ4Zjut16/8rYlcIHJaI/mVbyi+ZPtxbnyc="
-  },
-  "org/jetbrains/compose/foundation#foundation-desktop/1.9.0-alpha03": {
-   "jar": "sha256-huRib2U3e6fM9lnOVXeZRb8fJSnWQwzJmeJoHpYzgVM=",
-   "module": "sha256-t8U78S2lT1H+YDNz/O462Ib8M8fhn+c1IYilYb3jAXQ=",
-   "pom": "sha256-eWaImXsLeOC2zjXX89Q+lmdxb7Ta6wY+I84qvzoiaoo="
-  },
-  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.9.0-alpha03": {
-   "jar": "sha256-1QCK1yRxZDw+S56ik20Q8oq9PTZ34WaS4SutN74euqE=",
-   "module": "sha256-3IYh/Qi4n97Iv+Lwy2+WCj7gOSE1w9pwPagHptCJNNY=",
-   "pom": "sha256-X4t0SGJzgnjvonY4cW1pDnfT2n+ndLWf3fJ85wIyVL4="
-  },
-  "org/jetbrains/compose/foundation#foundation-layout/1.9.0-alpha03": {
-   "jar": "sha256-lH5CQN9TU1neyllQUUl/4cHGV21vYdTwFqcH4J4ocIo=",
-   "module": "sha256-sI+jgVnNgSRB25DslIbUbZ1EZ05Sfmoy9Pb7lngaXzQ=",
-   "pom": "sha256-8B/IJ0RjZZQoWE7m1p/NRuC8x6AeqHiVwizXh6PfRVQ="
-  },
-  "org/jetbrains/compose/foundation#foundation/1.9.0-alpha03": {
-   "jar": "sha256-TktA+oAzMqxVes9DpyVs1Sae4bS5Xnq6Fr4Db0glrNg=",
-   "module": "sha256-VdXaem+ADcA46C/iE/+yh5VD0CYzSKJKg508uCrzuDo=",
-   "pom": "sha256-OTxYq00EOHyUv69vs6ZbQMA4s4/AmrsccEGosW/zbjw="
-  },
-  "org/jetbrains/compose/material#material-desktop/1.9.0-alpha03": {
-   "jar": "sha256-eaxo+FEAZsc3sVbxyRvcfAx8NRbGb4snPULMcHynRBI=",
-   "module": "sha256-u8AoOC/FbKrwHGb+Zw9TqwVGFyf3xGAJiK2WTHoEmmA=",
-   "pom": "sha256-a/tsYA33utjoBcmYgb0jMRfdJQDbWcmjDUek1pwz/d0="
+   "module": "sha256-8eoJ9hhGWDPK8ZD5F+8UPLU9LLg8HrZfuIJciZXDDRQ=",
+   "pom": "sha256-J0szWLglRkeXP+4YtteNtyGnJOiPhfVGf/xbhseWlZU="
+  },
+  "org/jetbrains/compose/collection-internal#collection/1.9.0-rc01": {
+   "jar": "sha256-UiD2N5L8aOAASzO4i3Domh1dRqlKA2zrTsj1OrSz9B4=",
+   "module": "sha256-aQnU0LjMtdjGuJgdHOmWar9S7VpHWDi85p3oNMTus2w=",
+   "pom": "sha256-0csqK/OjVnO5ClejszvsIUhNQIp9MEb80jvd65d380M="
+  },
+  "org/jetbrains/compose/components#components-resources-android/1.9.0-rc01": {
+   "module": "sha256-d8NwtqiuiBO0BTGQatlbZpuzg8JdhOGJjqSqXJ33xhQ=",
+   "pom": "sha256-JR93qPKfDKZ9JtUBcTT3yg8sbQrUbH0LR7QVWTOErM4="
+  },
+  "org/jetbrains/compose/components#components-resources-desktop/1.9.0-rc01": {
+   "jar": "sha256-87jzMba7QxKnTtFte7NlRCfPpzcopYF63b/2TG533+w=",
+   "module": "sha256-4I4SMz4ll24sJI67zDBibJXvGUlj6m5yPS/AMOYlBMA=",
+   "pom": "sha256-8wXN+2Rg3ktkt/itFTgO4cVkriETmXU9AQ79VM9SuoY="
+  },
+  "org/jetbrains/compose/components#components-resources/1.9.0-rc01": {
+   "jar": "sha256-VYiUp4nWocZriEXkcaA/AbwI3c/iD++P/uklo2iB7OQ=",
+   "module": "sha256-45BnSM9Yum+26VDutaHfnWSNMV4rD100xtiUNOWL0U8=",
+   "pom": "sha256-1jRySJyOHRc8cl7KCOsp3pEPSNKtjyFUHiYEfha0nWA="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.9.0-rc01": {
+   "pom": "sha256-e09tu81j3LKZImj28yO90KfpNcWNX1tdOeH7S8eI5Xc="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.8.2": {
+   "pom": "sha256-S290UtIXCU0UQhfHocanMKEPZ2oLfu/nhdcmMuotNMQ="
+  },
+  "org/jetbrains/compose/desktop#desktop-jvm/1.9.0-rc01": {
+   "jar": "sha256-winFLJW0xNc5hMiPQPhHXAfRPSkI003wKeQktroambI=",
+   "module": "sha256-8D2XeXpufZot43A5itH7RY+rQVV3QxS1gC7rNQWY9BM=",
+   "pom": "sha256-MQmRqVjPI9ecO0igRrjB0oIURD2JHYY/X4yHeVZb3AA="
+  },
+  "org/jetbrains/compose/desktop#desktop/1.9.0-rc01": {
+   "module": "sha256-+iekkYeYjKXJVvdN7NJkfpscg6Vw/fSkg5UkSvUeXg4=",
+   "pom": "sha256-3iF4kg6OWJ4rRbrKWztZQ2DWVk5iQNvcEFKfI+o89GU="
+  },
+  "org/jetbrains/compose/foundation#foundation-desktop/1.9.0-rc01": {
+   "jar": "sha256-CzobXwhb5sDOlTVKRzmzXp6oLgD3kEl8H1PHLqUTQvk=",
+   "module": "sha256-lV+b5aMJMX1jg1pW2OCEP5pXgUb79lScmu0++vMn9SE=",
+   "pom": "sha256-aUCkgZ8T5rvMIl+vleGuQhPAa23tjHHkOHmDZs7nUrk="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout-desktop/1.9.0-rc01": {
+   "jar": "sha256-WVDOHhAlmuIZikbhaB2Vnxa81k2LXQKJ4XxQhjrz+O0=",
+   "module": "sha256-juG3ZPhT1VTpjcFjGVUbUUGM9kdOm5+oAa7g9yKlmfQ=",
+   "pom": "sha256-y7jMJvAu2bszo78UAqOQ6A/GAguAB+K1nx0FH2zGP3I="
+  },
+  "org/jetbrains/compose/foundation#foundation-layout/1.9.0-rc01": {
+   "jar": "sha256-ekZUzdQju97+qRPRrTefmq5vcgEzK4N6p0QxJrQrH1o=",
+   "module": "sha256-USCSHraB+16Tdj8je5MYZT8eZ1n9zNv6sKIxp5y7lIQ=",
+   "pom": "sha256-PJdXgmZKWiGTvThofVQtY10ZfFS6gS2UB09RfEj7Hms="
+  },
+  "org/jetbrains/compose/foundation#foundation/1.9.0-rc01": {
+   "jar": "sha256-Hy1AHQbalz+WrTjL4r5Ao/O039MqniWhK+yMq+ImLoY=",
+   "module": "sha256-/STOgbdc1HUvKERN208+qN7+87JKT0hqUhbOqeKMeqQ=",
+   "pom": "sha256-CpFvHsTns64WMvd1//ekrbcqFb9943Oo4y8W+StyhEI="
+  },
+  "org/jetbrains/compose/material#material-desktop/1.9.0-rc01": {
+   "jar": "sha256-WgTR4pWWAj/dXK/e20UQpKb6ZRIuhBm1ogSlFtyJR4c=",
+   "module": "sha256-KkIiGEoAN4cnvZ5TqFXwXP22+7lY7ySx3+oWkIiGHvU=",
+   "pom": "sha256-80mF2i6Bg86A4rd8oK7IYbfw2a194hKOCFPF08LMtYU="
   },
   "org/jetbrains/compose/material#material-icons-core-desktop/1.7.3": {
    "jar": "sha256-vPbIU7bbL/FI0tOq07en6lTZP8e0Lgr9hA622vGhxoE=",
@@ -3113,185 +3036,201 @@
    "module": "sha256-sfqa12veAdmGn5uwxxKc0rByeU8jfgTRXj73yKZqSHI=",
    "pom": "sha256-3NyiJy7t6vlAZmO5s4zMl8cXnoWqHKeJMuxhIuVZlYw="
   },
-  "org/jetbrains/compose/material#material-ripple-desktop/1.9.0-alpha03": {
-   "jar": "sha256-IEkYkCt0SNFHNKXEnxKjLnmSWSpDLezUtPx9CyuLJWI=",
-   "module": "sha256-IMCWAeS9OdERnHf3LoD6QLPiujUw/l5jMTWS63VWENI=",
-   "pom": "sha256-hrPbhwV5/xIhBGAWAUq/fz5pDbK89/zr4fqe5DLBOxk="
-  },
-  "org/jetbrains/compose/material#material-ripple/1.9.0-alpha03": {
-   "jar": "sha256-1Rauza5e8iXD36C/0dP+gjpAvCFRLLidMP2/E+SnKpI=",
-   "module": "sha256-j3oA4nV6oohqzvrzBKc+7s4JXilwjbvW4GIce5+Kf1w=",
-   "pom": "sha256-8VVa0T5I88JVn+xnrenp2v3NQAYs82ByRlJMuUwjfeQ="
-  },
-  "org/jetbrains/compose/material#material/1.9.0-alpha03": {
-   "jar": "sha256-zxN0LszL1Hor6f2Z45Eej5XdvaiwmKesLLtdJFfBBp0=",
-   "module": "sha256-qsd8DfuRWcLfsta0KIr8WkiiGrPBWs/jxUQ/FMo3F/k=",
-   "pom": "sha256-huc1Q+af6kFcfPz6NGi670jU65f8D/WHorM/sI6RDso="
-  },
-  "org/jetbrains/compose/material3#material3-desktop/1.9.0-alpha03": {
-   "jar": "sha256-tTCqqXOayBgD4tuBIu2+wPde1IT1dd5MDleB4i4I7k0=",
-   "module": "sha256-FoE6TZrLAK8758THZUikdnm9dRw467rcqViw+f1GoBk=",
-   "pom": "sha256-/lf3isc4uuN5xWliOSNnG7iBkcKBSzJRYZS4lOweFJQ="
-  },
-  "org/jetbrains/compose/material3#material3/1.9.0-alpha03": {
-   "jar": "sha256-vlzkMfNTmmOFSVIOs+tG4WGp/oRGh85M9T0WZXy5Z/c=",
-   "module": "sha256-iec93+F/anId32BdQeLJSC7hyhvuhMTo+QD6MYpwEPY=",
-   "pom": "sha256-hAL1vIE8veAjG8C1QyRzwGPipIcH3nBZryHNU8CL6Go="
-  },
-  "org/jetbrains/compose/runtime#runtime-annotation/1.9.0-alpha03": {
-   "jar": "sha256-g9uhumkk50pl84RxOhvRjXFmtvdtd6LLhm2LKZCxr74=",
-   "module": "sha256-GmsF0heEh72c8Z76nPiCFfDi5B51GignLK6MsX09ABA=",
-   "pom": "sha256-vQUZJ2fxupyBAIvxj7MYkC1eHpQzDxF/bYzBo+HQtC8="
-  },
-  "org/jetbrains/compose/runtime#runtime-desktop/1.9.0-alpha03": {
-   "jar": "sha256-OqjQ6PE2qqP13fK/2JhHDUVkYbLgJKVhZc1tadOLk5M=",
-   "module": "sha256-bT7kqMJYC2dgFreCYouHJjUD0KuLsPY1tFGRGykRmHY=",
-   "pom": "sha256-BRgrq+KEVfFL7/amgWfNlSRr378x1YJgqGxQL7Lbq18="
-  },
-  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.9.0-alpha03": {
-   "jar": "sha256-R1UP5BF5RIk6NYv2L2gy/ucQhEjUa9GoYv62FLiIx/4=",
-   "module": "sha256-uGD2LtNmVhxF5/Y1B1BzEmovzQfmMPHsD6dd8rLw7dU=",
-   "pom": "sha256-/+7Reyx0LlU09+c6pgJMKCuPzzkcgj4gixeTLWrazKA="
+  "org/jetbrains/compose/material#material-ripple-desktop/1.9.0-rc01": {
+   "jar": "sha256-JAfZ6Dxv2EuQsSPMeuYpH6ehi7QJOK0hD2deTIZCXIs=",
+   "module": "sha256-hAP9CaSvZbXTbeKmXOQUQShvEhFFYXj+UWbma+rZHPg=",
+   "pom": "sha256-pBgWpgwhS+X353wXYozkyEZRQBzjp6h3ShlYucPYEoo="
+  },
+  "org/jetbrains/compose/material#material-ripple/1.9.0-rc01": {
+   "jar": "sha256-KS0rP7u8wkuzJvP2QtrJqM1V4Y1bUYNlusbayiOlz3Q=",
+   "module": "sha256-meGMP8uJkPW4GAMgIMkHnsul8yoBAvHiNBf/PWANzpM=",
+   "pom": "sha256-4QQj1qoWFI5o5PV3IXEzmNYddQworCTW2+6b2CaxNag="
+  },
+  "org/jetbrains/compose/material#material/1.9.0-rc01": {
+   "jar": "sha256-fHw/pFknMO3F1G1mDGwyUF8QG3O5w3/fJT2pToyCfuY=",
+   "module": "sha256-4xjDrIRj75sEr/82e+irprigZgt2L6V9BjA6rVeOkIw=",
+   "pom": "sha256-Wb9dHmKsTjibe9Dy5nmRsUqsWyaPYPPb1180vzJBQX0="
+  },
+  "org/jetbrains/compose/material3#material3-desktop/1.8.2": {
+   "jar": "sha256-PgFota97rNusxB6dNv9PbTmouYn9Y7aOOzBftqTSq1g=",
+   "module": "sha256-00fR/8tIGIzQgLUdIaRbyTi7wRaKoFhXqmUvnujPoZY=",
+   "pom": "sha256-WdF4UbuYtEfu+CrRrR0TPSvNfAVqDlQ4SKcqqteSbH4="
+  },
+  "org/jetbrains/compose/material3#material3-desktop/1.9.0-alpha04": {
+   "jar": "sha256-QagptJ9udH/FHz655sMhzvQwf/cE9wrKyg7d9WPrv00=",
+   "module": "sha256-U7gKXKldmQyIM5VCXB80mSuEL/HoD+LDC9xrfl7PBB0=",
+   "pom": "sha256-1gKNbX734J2J5kuPAvKeS5xi5MT2qa8i5AHm5+w4Hlo="
+  },
+  "org/jetbrains/compose/material3#material3/1.8.2": {
+   "module": "sha256-ecEjW2d12MzzwJkrYDrBUPkMkmUyLAwg7rHCKTSCZVM=",
+   "pom": "sha256-BcrLqe9FofHCyT3MhTbmvl/p4Wo2s2PIqqpjraSZrWc="
+  },
+  "org/jetbrains/compose/material3#material3/1.9.0-alpha04": {
+   "jar": "sha256-Ebss5lrkxzFa5HtJXbiAJzdd71FyMFmegiXkQH0l04E=",
+   "module": "sha256-fKOAMs9gicolcofHRatPRJHoK2Io5uZRQ0A+KowfJ74=",
+   "pom": "sha256-+05EyJltSGwlJL0fbQFBXQiJXPLuAs37xx88X6xWpA0="
+  },
+  "org/jetbrains/compose/runtime#runtime-desktop/1.9.0-rc01": {
+   "jar": "sha256-BfVXDAp+qK3db+lQenDyk++n8UUNi5sW3DyP7iHMYSc=",
+   "module": "sha256-6yuobdys/TUoe/l1uQu7Yt0S36UsV98S0657bEmXAps=",
+   "pom": "sha256-ujhVnCPbSwWB+RLgOU0szcrUV8QulKeWjmdNmtBA1Rc="
+  },
+  "org/jetbrains/compose/runtime#runtime-saveable-desktop/1.9.0-rc01": {
+   "jar": "sha256-lgpiL9h17cPFmPJpIQHm+STvePuvvpQR50nRhK+49i8=",
+   "module": "sha256-x/bQT9rJfBLH0T+905bNcsc5/uo3Wu9mTvwzI18akzM=",
+   "pom": "sha256-W+/P+sku44lAJTvDS2w6lL79oKGtF7N78UqyxyDUN9s="
   },
   "org/jetbrains/compose/runtime#runtime-saveable/1.8.0-rc01": {
    "module": "sha256-omkTSIkqQd6WrRyMiJg5nBjBjoIqw7/9wzf8Z/oSV+k=",
    "pom": "sha256-qo6egoMD5MH1T5/EDz0Q9++ZFulL/qOYL99XbAOyGos="
   },
-  "org/jetbrains/compose/runtime#runtime-saveable/1.9.0-alpha03": {
+  "org/jetbrains/compose/runtime#runtime-saveable/1.9.0-rc01": {
    "jar": "sha256-yCH0JcECYF+7CDcYFXoEqh6PswLxHAbxztfnbXd2Ga0=",
-   "module": "sha256-f2854bD2nn69uhjgxUhx5BuKTRiG0GN49Nd3ZUjKfIc=",
-   "pom": "sha256-oIf38+TKATldX/gwTQAJHgGb8X+NhF/M4ob0n9d9JTU="
-  },
-  "org/jetbrains/compose/runtime#runtime/1.9.0-alpha03": {
-   "jar": "sha256-2TqEbLwQ8SSZG89ahxmwQSHNOAomo1y7rTs09+JOuYg=",
-   "module": "sha256-tFHN49zaQTZK2uZhg4xKFsEEsB4R2zSDNZG5WBq4wTs=",
-   "pom": "sha256-iTWSjkk+CszISZONV9oxd2AM+ag6a3vQ0kiIrg98kdY="
+   "module": "sha256-xR4lsFdsRsNKEX3B4C3f8NbrUj62c8II8wAV/cVuNz8=",
+   "pom": "sha256-VgWOemIATCUJmadJC3dG6v1bj/4YI9mUu8GKXxCrycA="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.8.1": {
-   "module": "sha256-XPdA/uuCIYL5QQxvqO21R6xKIF/e7GJoluBDzZiK4Sc=",
-   "pom": "sha256-Dbtc47X8X/H+SqFX7/RUutblh0SHmBjxWDzAq07NjqI="
+  "org/jetbrains/compose/runtime#runtime/1.9.0-rc01": {
+   "jar": "sha256-tdAKPSINLPYvisb3oEZZfnmVljYE8Blv53fdL/ImFWo=",
+   "module": "sha256-JK+ZvXN1A1PF6q08/slRjSJ/V+O+yjH+lr/pvZ2lcJw=",
+   "pom": "sha256-ixrB9Og3soT7o0C+dh6QLVr3WLLYOs5+oxx4sR1wM1Q="
   },
-  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.9.0-alpha03": {
-   "jar": "sha256-1brC8xkt7EGxxEXfcE9Nrn/luIwCPTlA08xDMMRMCQM=",
-   "module": "sha256-+r0DFp3NNI9gxhAdjCcidT/DPuT3hskPCIYCLmkcnu4=",
-   "pom": "sha256-byyf0tFBBz0gracPpm1MjPoCPq2Kvt5i9xjt45lH0J8="
+  "org/jetbrains/compose/ui#ui-backhandler-desktop/1.9.0-rc01": {
+   "jar": "sha256-N9Npc3xo770nsUuDXOKIzK5FaTzBUCy161gxo09Eo9A=",
+   "module": "sha256-gr+gZZP792HQ8NcsVCiZiCN2aAsRCQxsO67JMYl3ohI=",
+   "pom": "sha256-jDR/g24eYP1glQ1HpuDs8I1v2rnhtyEF8aShXVAZIr8="
   },
   "org/jetbrains/compose/ui#ui-backhandler/1.8.1": {
    "module": "sha256-YqpVDszXiMXuiQVR2rd5uz8ncrXBywMQTU7zpBAtsI8=",
    "pom": "sha256-rprTOa5BXBozKwyLI8/FWKLKMSj66D3pdyipFNSSgqw="
   },
-  "org/jetbrains/compose/ui#ui-backhandler/1.9.0-alpha03": {
+  "org/jetbrains/compose/ui#ui-backhandler/1.9.0-rc01": {
    "jar": "sha256-VwXXAFPXlwM+nV0G3Olul20ENCwafyBHpwVuo9Tsrxw=",
-   "module": "sha256-lhbk5n0duVkzWzV4HzvfgSZ+usJw1443M9enGhK2gHA=",
-   "pom": "sha256-vhqeoOupI0VEk94ZVcWfkEIdv317upClxVKfPIB+g/k="
+   "module": "sha256-bzJ7ST0iKcxWjmjd6+uFN8JRDqYKdm0d00aTStIEYPg=",
+   "pom": "sha256-n6cQ1KNQ9yC4tZ6D9w2CXcqV4uqA5h2ejH/eR9/oXRk="
   },
-  "org/jetbrains/compose/ui#ui-desktop/1.9.0-alpha03": {
-   "jar": "sha256-EIVYa/eCEr+CyIu9j6MbeAcaPKD14j36bpH0mGgl/AI=",
-   "module": "sha256-hYSykRDhdgTesgC0aEbpefN4Y1sUWzs4bLvBNA6Dv6k=",
-   "pom": "sha256-zKGYEj4wZKDCS/Ogy6hYmUsSrHv6hVDU+hR6meFk3JQ="
+  "org/jetbrains/compose/ui#ui-desktop/1.9.0-rc01": {
+   "jar": "sha256-c5clOZPo1RLGE7dyOeIOUFLaghj2sLZMzeLDexS1QNw=",
+   "module": "sha256-K8dMyONqCU+TspbdCyEF7aAc8OwNp61a4JR1qEzsy2w=",
+   "pom": "sha256-49JyW0sVC5h2C6a61EDQ4js1Z8jQDaVe5PhafwBuFfs="
   },
-  "org/jetbrains/compose/ui#ui-geometry-desktop/1.9.0-alpha03": {
-   "jar": "sha256-FkiBiAs7cfKFTmIOsjl4HhMH5IlaocTv4WFbbMtLgF4=",
-   "module": "sha256-Bo0meGaHhZn3N22GMAcdps1OztBVpsmkhst9EepTd/Y=",
-   "pom": "sha256-9yS/WoTL2hCwA+2Qpu+VePp++VWCvmXOS3FfY9kpHDk="
+  "org/jetbrains/compose/ui#ui-geometry-desktop/1.9.0-rc01": {
+   "jar": "sha256-3qD2dSTkNJY3yYXg+iIE/zVJIvOMZcyPgQZJ0Njp+uo=",
+   "module": "sha256-t0DuDHuLMP/5f8uK7KczuIsRT9WTtHloHRi9ZS6OT4c=",
+   "pom": "sha256-/oXeFoLfIHL+pf+xLINMvhazUANeFCaK9saEZpVPvDQ="
   },
-  "org/jetbrains/compose/ui#ui-geometry/1.9.0-alpha03": {
+  "org/jetbrains/compose/ui#ui-geometry/1.9.0-rc01": {
    "jar": "sha256-BI/7fplRkB+wvzk0UAEodIfoWhlbKU19R9MRP7GUXTM=",
-   "module": "sha256-6fexhtOxTCjoBVV68CZYbyJoBRWiz3NphBaAZdkRwX8=",
-   "pom": "sha256-1lgIgUDiQaYx6UXSC4jGH0co0SRXvMTFCwL6iXdr3N0="
+   "module": "sha256-3WleckM0eTKOuhE2cVlpfuBnVKSOp4CSF4H8iulvScA=",
+   "pom": "sha256-LqGWEuAvdVsTlZuCyjJVYPV/fSwpPY2PEN2Y/bREhKE="
+  },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.7.3": {
+   "module": "sha256-mkUUyustRiJHaaj8jZ0CgvAV8qz/Z8OzkJ857e3FvE4=",
+   "pom": "sha256-q6uhwoYnhBmyjJLdMl08uw5b/zolvd3Ylw0G7vighcs="
   },
   "org/jetbrains/compose/ui#ui-graphics-desktop/1.8.1": {
    "module": "sha256-10fh8k6ZGHpWH9f01g0sNwG5tqFClNVQJInzpkUodOg=",
    "pom": "sha256-wQFTGOOQi644STxMpKFcc21va27R6csez3FN0R5W55Q="
   },
-  "org/jetbrains/compose/ui#ui-graphics-desktop/1.9.0-alpha03": {
-   "jar": "sha256-GP1pekpruFCRwFxGEY6EBoaeTLmO0IB52ZJ2tv/Kyjs=",
-   "module": "sha256-uCK9FqM0XEbbD8JXzAYBqFi4szmLXbpnXG/fI5EBK9g=",
-   "pom": "sha256-jHitpN7wOLVeazuL9Ikmr9XBAXxEZfiZXgVZC+Xm85w="
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.8.2": {
+   "module": "sha256-VKdWGvFbAenj1reymZfgvN5/VhMgTzwWaaYhBdZ5b4s=",
+   "pom": "sha256-Q8xiGyDTZPIimJ4bva2fkSoice/WjDX5SJlczGX6emo="
+  },
+  "org/jetbrains/compose/ui#ui-graphics-desktop/1.9.0-rc01": {
+   "jar": "sha256-D4vlJjaE3TrgPCPoIhoejmlypQjsmuzXd/iYR5jxUfg=",
+   "module": "sha256-kWVR0OkXgzpUopt/pf807wFoCOf5D15Ygda3I2Kjyw8=",
+   "pom": "sha256-AeUjVGsRJEQ9K8ZZHj0pv2GDsaO7rB4fe0FTxztqg18="
+  },
+  "org/jetbrains/compose/ui#ui-graphics/1.7.3": {
+   "module": "sha256-dMm43c/QPjFGCJ5dreV3iQiby4hIzYuWp7MBOjNFt48=",
+   "pom": "sha256-5IDn7ysq5YcxdCcrd/hjAySc2v6fmmiPobN71RFgnTA="
   },
   "org/jetbrains/compose/ui#ui-graphics/1.8.1": {
    "module": "sha256-/JzRAPnnp8t8vAElAFyqY3qnYitVykg+82eF55IT9IY=",
    "pom": "sha256-iAy52I3mMELOvd3u6+n4TKqpdriVMIhWR3H79pGCkxA="
   },
-  "org/jetbrains/compose/ui#ui-graphics/1.9.0-alpha03": {
-   "jar": "sha256-5o07XCWFGl8nAnKsywOoW1bUx1LYMC1GP7cRW+Lwps0=",
-   "module": "sha256-0Q1zK3zEaj1PUsPX5cO1nhg4FYUHohxKE9MHvxPKCUE=",
-   "pom": "sha256-WJ4WJVCGvjqkFgcs4GZtAY05zGxuN47Yl3ifqI5uOac="
+  "org/jetbrains/compose/ui#ui-graphics/1.8.2": {
+   "module": "sha256-ah9EbiXhhsXFXUOG42zKGnadejS0QSN6vWxmSrPrPiU=",
+   "pom": "sha256-x7BcaNcE2k5LXbxB9z2f17jwZRjHgjcQqHuohM20JU0="
   },
-  "org/jetbrains/compose/ui#ui-text-desktop/1.9.0-alpha03": {
-   "jar": "sha256-aRXPnOofDRpE7Zv3FiZUBlF/ykEGrd5oENMnP42IlyI=",
-   "module": "sha256-UzZBUc5/hT3KX+jhFWHpaDzs4PHnCKphOdvvscmNOmY=",
-   "pom": "sha256-iGr3AHviKMYo1C6kIqmIij8NAeW0Q87MgVKaSPe/e1M="
+  "org/jetbrains/compose/ui#ui-graphics/1.9.0-rc01": {
+   "jar": "sha256-eQCYIJWc7udtaf6sPE5Agi87x3iyxWhMpd7Y06QnBAE=",
+   "module": "sha256-zgHCA0tKjwGS9PNUqGhib7g+Zmvrmhq5CsayXaPVKfw=",
+   "pom": "sha256-I3r2RjYINyszvN0imIoGczi2BJueBW88dfEcbvm+a14="
   },
-  "org/jetbrains/compose/ui#ui-text/1.9.0-alpha03": {
-   "jar": "sha256-dQKWV4sw/T1kw3iFyHJJJc9p74+u/rJ4+n9IAlWjiX4=",
-   "module": "sha256-CEWH12E9TxIdh2S8lAQYjQe2VWBNgh9ZiEPLhbS09lw=",
-   "pom": "sha256-hz2re7S7XYQHOqojcPUm4T6NY/lZf6lFlXqQN1k37ME="
+  "org/jetbrains/compose/ui#ui-text-desktop/1.9.0-rc01": {
+   "jar": "sha256-M3cgBxAUajU1hOtz6/6t19ZBANNWuvW/hgh24Rgij0I=",
+   "module": "sha256-y2orkvwXJkOWs1atIN4K076p/14N0fZZfw1EuvV3L5I=",
+   "pom": "sha256-hqONR7WpHtO9zfDOPRwpEVzgnurV/tqkGPlYP9AWAnE="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.9.0-alpha03": {
-   "jar": "sha256-eohirZEZhP91HQSZwyI+agxxqCG8t1qZ9mlk7tqmfXg=",
-   "module": "sha256-Ft4lkGe7k1UaowVcOAjMj7isZj6xlFGK3JIwgoVUth0=",
-   "pom": "sha256-g3Jib31C6l/wznrF0gdcv280Q+Sh+Ydl9Lic/2OJB54="
+  "org/jetbrains/compose/ui#ui-text/1.9.0-rc01": {
+   "jar": "sha256-C8OAZ+mOUkO/1EPkx7iy/IPCC8JWv9thtFp9fh4FWtA=",
+   "module": "sha256-tk2edbFzWSr+PwLWI1Uz+FBpqwy6rbCHuc0ZifPS/K0=",
+   "pom": "sha256-G0MRiG2jsSD/PuAbL32izc5vXBkXbM47ERqFRbxwbgw="
   },
-  "org/jetbrains/compose/ui#ui-tooling-preview/1.9.0-alpha03": {
-   "module": "sha256-xoleUSc4gnEUFFnvDGgw9OMcTAd2KFb7dvdujb6rKSI=",
-   "pom": "sha256-zbOWWtFN260IRo8EPpU7d0oGi3m2k4TUPKCNnTOD1Wo="
+  "org/jetbrains/compose/ui#ui-tooling-preview-desktop/1.9.0-rc01": {
+   "jar": "sha256-qyghEVDLh8RtZzfiyGyb9E2sZCqV7SbbLCAKDi2vJQ0=",
+   "module": "sha256-+NjkZ2CtaVpBTeA4NfSOGgOQA/ugV5wMXQGA09e0WMQ=",
+   "pom": "sha256-w6yojAQHxqX+IOSj4Wf5zMiyRZsnWRyQx6uvGDtJec4="
   },
-  "org/jetbrains/compose/ui#ui-uikit/1.9.0-alpha03": {
+  "org/jetbrains/compose/ui#ui-tooling-preview/1.9.0-rc01": {
+   "module": "sha256-lys61ccGdQTMF6FVU04GuETCruLs641DglpYtH19OLE=",
+   "pom": "sha256-MX1QnHoasVYfmuMxZqyknlxOt+ul6iTkcdnKWJzuKTk="
+  },
+  "org/jetbrains/compose/ui#ui-uikit/1.9.0-rc01": {
    "jar": "sha256-GhOzmt860nZ/ln92S6Cg0u0qLQnu8xDyLSwDBNe9pss=",
-   "module": "sha256-8e0MhyDhn+r9/8IQRURNXHhSzodwr+bEcRKr4TbH9mQ=",
-   "pom": "sha256-8GudMCzkSrxv2C79omBsYE9Ne7crbRZGfick1yKmlEk="
+   "module": "sha256-EpLCGcXBDeux0T1FFKBX8hYX8vdPQPMB99vqnTVSmK0=",
+   "pom": "sha256-Cd41vA4VwLPmwJSnwYvRwDdaVc1JwUORtYRoW0dMuCg="
   },
-  "org/jetbrains/compose/ui#ui-unit-desktop/1.9.0-alpha03": {
-   "jar": "sha256-VRFEG5JHn2Tu1+iSX7nqj8g2BtS06BGdCO7WZCHewF4=",
-   "module": "sha256-fy2nNBJf5dpeDG3PPfrAxKStp+VPXCgsZmQX/yAVFds=",
-   "pom": "sha256-q3cGeeffTPLnLXjZSYKQFjyqAVutneWOf6MRsx7ZcnU="
+  "org/jetbrains/compose/ui#ui-unit-desktop/1.9.0-rc01": {
+   "jar": "sha256-EV99ATZ/4ddX9G8+WIJXzBLTmiIiprOXVIfKDuqGFuY=",
+   "module": "sha256-iwghFopf4cjiFmPSAv2wc7kPL6VZQYZgI2jjZ0KzIco=",
+   "pom": "sha256-UpmUKC+2m9AiJG1aNKOYu9Xc9+Hkp+tEjwkAfwfo1Qo="
   },
-  "org/jetbrains/compose/ui#ui-unit/1.9.0-alpha03": {
+  "org/jetbrains/compose/ui#ui-unit/1.9.0-rc01": {
    "jar": "sha256-jdPYcS1ATiQtxaDU9CozatE9oeLvo0Y2IevYMT4O/8s=",
-   "module": "sha256-1rK00VM7yOilTej/zP7MqUJ+gxdlM+bA9kwIF0lJgJY=",
-   "pom": "sha256-7W6SArJAzWKYchLeWTi71Htdkt2zVxwolCeYNOobWfc="
+   "module": "sha256-R8ro1fPSgQ7PC8t+U8QkRyhimvqQJmZEBzG2aCGg+HE=",
+   "pom": "sha256-HEBoxsAZbszfPtE6TOVkFpfxEiGMUjzGg1PEqnuuvIY="
   },
-  "org/jetbrains/compose/ui#ui-util-desktop/1.9.0-alpha03": {
-   "jar": "sha256-YJPfHFvDGd7YzB8Ux56qTuAeQu1MqN2ptS3RM4yqclA=",
-   "module": "sha256-zl0GELVQbrnGMK1QxpLvv7EMwoUSMTOzNBQhJD2lgbU=",
-   "pom": "sha256-rDQeR4LxgQj3HlW2lJdLpibD2X8Rf3yGaiQFJMIvioQ="
+  "org/jetbrains/compose/ui#ui-util-desktop/1.9.0-rc01": {
+   "jar": "sha256-nLACuJI3L6IDCX6hHSFz3z4nEPZAzPeK2NBfPprx9xY=",
+   "module": "sha256-suG7xpnqZeJ+ocLuV1JeKctx5AAcvhaa5HMEafy+HP8=",
+   "pom": "sha256-nyvVYALF3yxDyAxlU/jPgupk1uWduM35B/SpmsBKDtU="
   },
-  "org/jetbrains/compose/ui#ui-util/1.9.0-alpha03": {
+  "org/jetbrains/compose/ui#ui-util/1.9.0-rc01": {
    "jar": "sha256-aUd5BWjrlAMSejcowWlRrHxzWlUN1+pVZGDgtXmsTBM=",
-   "module": "sha256-37yGlB6QxD0QPKacWu0edFCHBtnmGwo/gd7a+2UPtdM=",
-   "pom": "sha256-RWs2d8CUreW1Zx651Rlx8NBkOw42djFFewrZnJCQODM="
+   "module": "sha256-I3sAzNeI4V9PjJZbS2yq0ur74QXThxN76g50oOOOh6U=",
+   "pom": "sha256-9k3thQlcEPpzl7GgDMawzEUxqmvTp/nk3IyMe/7Lb7s="
   },
-  "org/jetbrains/compose/ui#ui/1.8.1": {
-   "module": "sha256-1bMY7+7p4EnrrYbGyGOshwiomCsixLRjmKy8kLyzRYk=",
-   "pom": "sha256-XwzZmppbK0Dz7k4el6sJUvVWVygS/6r+tVRCQXuuEjM="
+  "org/jetbrains/compose/ui#ui/1.8.2": {
+   "module": "sha256-fI8CBQvAcwJreqZQYw1y7xyaluJrzmABgnvemem28PE=",
+   "pom": "sha256-rmWkRWgrtqPr5k5NdVwwQHvXXUtakfBJH5u5wcBy4c4="
   },
-  "org/jetbrains/compose/ui#ui/1.9.0-alpha03": {
-   "jar": "sha256-CtcyeE6GOHBDP53qTb1XZOdI/mSF4S/Ujn7J2g1/P3w=",
-   "module": "sha256-R9MerXfuarq5HnZkOumgTfrxnzpNvrueMqiIyN81f+0=",
-   "pom": "sha256-2XbLixVcWXHCRhIeJw4+3yznoP+lh4ZmlKwOlR9yfb0="
+  "org/jetbrains/compose/ui#ui/1.9.0-rc01": {
+   "jar": "sha256-+jbf2t7Jf9avlQhCDwDRJ+LpXYvj8vUA4RxmtQq2c2Y=",
+   "module": "sha256-WgEx2RHeA+4EfdtupAYzp8eCzIVpYsB4jtDuqttL4Ic=",
+   "pom": "sha256-a1eP77jqXQIyjIsqTrCKFPbMYu7fhv6ivC7MFzhwgNY="
   },
   "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
    "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
    "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
   },
-  "org/jetbrains/kotlin#abi-tools-api/2.2.0": {
-   "jar": "sha256-hxeDiGZkLjvdR+yeAmC70wdujH6GvgXirahoMesq+Qo=",
-   "pom": "sha256-UwmmvuGytgrDtfXTXMS2zDiKFzOA17jeqgIJ6wgUnpA="
+  "org/jetbrains/kotlin#abi-tools-api/2.2.10": {
+   "jar": "sha256-3ps06brNodD2hX0+AdzShSyUmPZhGoMsWAf7rMfBzNw=",
+   "pom": "sha256-xvN33PA823OF+ggsoRyNLQiSdT8i6r5dU7GuiwGvLWI="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.2.0": {
-   "module": "sha256-yujfY6oQEBSS5bomvTsxfEQ8CEb0YFYmyg31Pqp2kI4=",
-   "pom": "sha256-QLUrE0gN6thPU5glVtmUINr+crY3k655OZRb0nfe4uI="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.2.10": {
+   "module": "sha256-98fDUuzhsH2H4XK9tulVz1jYIEdZYAwcMc90BIas9ow=",
+   "pom": "sha256-f6ZFLRvnNMvNbiobvtChbi3+ITeEBWI2+N0TiMyR19c="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.2.0/gradle813": {
-   "jar": "sha256-9z0vg2MAwCLeASLwVkL/UgcOAifzrNPjaxPXF+R7FSM="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.2.10/gradle813": {
+   "jar": "sha256-c21ZWITIfz+4jfUMDW/f0LZR9RF676yuq+sZxPOxWxo="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.0": {
-   "module": "sha256-5d0u34ivdW30d1ra13xS0AkDUav1EZLPGdP+YsZnyrg=",
-   "pom": "sha256-Qejc6FcbX7TuAzURlYL+IoBQqP8ZPiRg1SmMX5Dj1nU="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.10": {
+   "module": "sha256-HM3Hlg3Lox46fciIW4nENHx6hWhbzWZNVb+JNHuWF2w=",
+   "pom": "sha256-0vJwIkBlSBa3BEhWuli2r5s1jwKw6/IJUbCXgOBrSZA="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.0/gradle813": {
-   "jar": "sha256-0M+f8jrTjCEO7QzCWlExWjhOYf3BWlP+uGwAvuaRqug="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.10/gradle813": {
+   "jar": "sha256-W24sN5y4Pz7tGAlPPeXh4Wj3G+c/JrZhjvzTnNkDJMM="
   },
   "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.0.21": {
    "jar": "sha256-VNSBSyF3IXiP2GU5gSMImi/P91FQ17NdjnMKI34my9E=",
@@ -3304,106 +3243,106 @@
    "jar": "sha256-cLmHScMJc9O3YhCL37mROSB4swhzCKzTwa0zqg9GIV0=",
    "pom": "sha256-qNP7huk2cgYkCh2+6LMBCteRP+oY+9Rtv2EB+Yvj4V0="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.2.0": {
-   "jar": "sha256-klfy37x4iCf2AnUPrijX6UWTLq2QQVP3f09sTE2Y5RE=",
-   "pom": "sha256-8Uct+ZZDqe4VJrFEka0vaNz8Zunr9WywFuSFzaj69sI="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.2.10": {
+   "jar": "sha256-RlCsjQ070VYzQ9ZvA1cLQ3iHyCCUNN+yYe47qrIgF4A=",
+   "pom": "sha256-Uk8GecyWWXoCvtXcOmjigCloklqnU2q6DbOUQWvUTe4="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.0.21": {
    "jar": "sha256-j8orSvbEzyRWXZp/ZMMXhIlRjQSeEGmB22cY7yLK4Y4=",
    "pom": "sha256-zL2XaTA2Y0gWKVGY5JRFNPr7c9d4+M1NQ588h7CQ9JQ="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.2.0": {
-   "jar": "sha256-HezZmyKUN3QfNqAIxnip2PrjBxbodyFRMI9W9owQ844=",
-   "pom": "sha256-I6QFgttMPijHq6X8fpZHvI1e/d+dAFWp5CyaCJbVzjM="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.2.10": {
+   "jar": "sha256-b1yjIfzHTg+LDHMiiqu14vPiK63QfrIUIJJH1cvz4T8=",
+   "pom": "sha256-A4OcrD7XXKGznK/KnC3JeNSmSKNhpK/rOTFQkdLSmf0="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.0.21": {
    "jar": "sha256-um6iTa7URxf1AwcqkcWbDafpyvAAK9DsG+dzKUwSfcs=",
    "pom": "sha256-epPI22tqqFtPyvD0jKcBa5qEzSOWoGUreumt52eaTkE="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.2.0": {
-   "jar": "sha256-SofzwCcvFyhdYOmGQ+whn1Ppta1aI/O8TFQ6hkT4bxc=",
-   "pom": "sha256-6DgEIFq2l7pyL0YiprG1GS70ejDL35ApdwFJQ3hQTv8="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.2.10": {
+   "jar": "sha256-EwXBfV3/Xp7mv+gOKWKpuIcWQkaHwlH7ybuP78T/wKg=",
+   "pom": "sha256-CAlZZdW3tj3AlHdnZxk8YTYykw1s2He8JoEB/3NDiZw="
   },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.0.21": {
    "jar": "sha256-n6jN0d4NzP/hVMmX1CPsa19TzW2Rd+OnepsN4D+xvIE=",
    "pom": "sha256-vUZWpG7EGCUuW8Xhwg6yAp+yqODjzJTu3frH6HyM1bY="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.2.0": {
-   "jar": "sha256-svdD6luhL2ng815djUYGnXTI4oYQh1SKfg4Up4S8TPE=",
-   "pom": "sha256-FqFd0ZfPJBNJT3iMuWFE2aFGJnw9b38cFbejweBSNGo="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.2.10": {
+   "jar": "sha256-eWKP1dZLRpKmL5iWK6qwDpB2o34s/9as4zzQt759HN8=",
+   "pom": "sha256-uKxQzI3LO3xjpAWzzxnoPKX9GVX7BAWWyNlhoXNMtIs="
   },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.0.21": {
    "jar": "sha256-COYFvoEGD/YS0K65QFihm8SsmWJcNcRhxsCzAlYOkQQ=",
    "pom": "sha256-+Wdq1JVBFLgc39CR6bW0J7xkkc+pRIRmjWU9TRkCPm0="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.2.0": {
-   "jar": "sha256-kHBq6Gcd77oBQI3RxUG6MJEskHDN8d3aGMUero1nkwQ=",
-   "pom": "sha256-iQfZfcaLv0CgrmZ5RZAvDtwWYdvPdDuuDf2nw7mp1Mg="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.2.10": {
+   "jar": "sha256-asFZ8XVRC/gZiah7A897seeQ6WH0itDghItYyHeF5Sw=",
+   "pom": "sha256-8fFh4QcTBPVe5rlCV2wmv+lFQdhvfjuA3DAvtzNUWy4="
   },
-  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.2.0": {
-   "jar": "sha256-gMZU83asR02r+w8zRBpB6wgxQ5I9S3tVpgrDZETkP+U=",
-   "pom": "sha256-dOsGBCFCF6Ve/V7J6sQn/sRlg/sDTGQVIYShg/fG2Bc="
+  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.2.10": {
+   "jar": "sha256-8K9o032R+MOkxg9bt6jucemcdokx8VMXob4uIpz6RoY=",
+   "pom": "sha256-Ira1Xu8u1gKSiTcyPuQiQ/SOamXNuyBQ+ZS8gXdr41M="
   },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.0.21": {
    "jar": "sha256-Nx6gjk8DaILMjgZP/PZEWZDfREKVuh7GiSjnzCtbwBU=",
    "pom": "sha256-8oY4JGtQVSC/6TXxXz7POeS6VSb6RcjzKsfeejEjdAA="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.2.0": {
-   "jar": "sha256-ISk9oBbkuhKhKKwm/ZIKdOi4f1dM+bxDxgo9LnZFp64=",
-   "pom": "sha256-HESKBvDKmGiVi+CHesnof8TgG8uTaHp8rBLTxNCd7uY="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.2.10": {
+   "jar": "sha256-LhjMua6DiKMsFsn+5oCT16IE/3FP03F0I4JLi4U38N8=",
+   "pom": "sha256-PTz5KTWxbO792bIUPVzNLF1UdqT03wVOq6BtEL74Lrw="
   },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.0.21": {
    "jar": "sha256-saCnPFAi+N0FpjjGt2sr1zYYGKHzhg/yZEEzsd0r2wM=",
    "pom": "sha256-jbZ7QN1gJaLtBpKU8sm8+2uW2zFZz+927deEHCZq+/A="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.2.0": {
-   "jar": "sha256-omzI4thhkZfMTRFb6ndm6aqODx54duoETuG58wVlRgE=",
-   "pom": "sha256-vSrk4skWBWVKilUn2nV/KyJ2WA0fXq6+q9M0OvjVxGc="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.2.10": {
+   "jar": "sha256-sxVz1BiWH6CAdg/tz8kNaK1nqF6vokXHP+PVUUdnd7o=",
+   "pom": "sha256-/srI0t3AijgxW/gJzAbGaucxLGN6ghqHeqZU1yLTB0M="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.2.0": {
-   "jar": "sha256-nRsH2uVVnD/JwtzhW9hcNtwedt/zd/ExJIm9ZmDBZUQ=",
-   "pom": "sha256-uvxt1O1fRcLhvCgXfCxkDie/t8WQEZ6GW7nkCZOLrEA="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.2.10": {
+   "jar": "sha256-u4RQXd9fPWeI8DAN6Z82XGLJilzs8qBYJ4RRqhAwADY=",
+   "pom": "sha256-1ouANg8jGhe+FizW1fdMd3VhsLlsB1ijbhYnUgZXnq0="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.0": {
-   "jar": "sha256-u6au4h0YX3LfiW80jw6nsRdcEc1mNzeZid+JnLSMl+E=",
-   "module": "sha256-AmOgtdQFEGmmFjJYOK5CGmxNAG3JsVWnpCkmYIiAC6c=",
-   "pom": "sha256-iG8sRJ+dvmQc0kPxk3FNegQlNrMCrEHHLVYOWmZmDIg="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.10": {
+   "jar": "sha256-lBG+c0XEFhqX05eWBB07TF6dcM6nREBPGBGZJWJlv7U=",
+   "module": "sha256-0eEwamJ/jidmQjMSiSvWJ6z+Vlup4xqx2Gv929jA1TA=",
+   "pom": "sha256-RrTmcmCeenAX+3Sdxi3qpG/fj5fvOtwtgsCykdQlKaU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.0/gradle813": {
-   "jar": "sha256-u6au4h0YX3LfiW80jw6nsRdcEc1mNzeZid+JnLSMl+E="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.10/gradle813": {
+   "jar": "sha256-lBG+c0XEFhqX05eWBB07TF6dcM6nREBPGBGZJWJlv7U="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.2.0": {
-   "jar": "sha256-QY4hdjJ20qlGFr6ZCCanRdWdTF2WY48LviERDSxWSTs=",
-   "pom": "sha256-w5AgQre9S2t3oY8+4f6ol9N7vroloD0Uqe7//hWCXn0="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.2.10": {
+   "jar": "sha256-76mpHBf0ZNeXPeInO3r4VxzTNCALqsEHuR/ITv/FTB8=",
+   "pom": "sha256-k1v6aUiU6Z+N1WMM03gfAa4ZANY92fbtIUVcl4nvRxA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.2.0": {
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.2.10": {
    "jar": "sha256-7JacXwsJn4I4RiMiOPm9ZPPTdB5i6pBQrS5DL6150KA=",
-   "module": "sha256-r+m2AUJwBIVJuyAySjGdYkoFoLnmtBfmm2kHldfPDUs=",
-   "pom": "sha256-/ewxpJDZDsNuf5qj12xVDgqVq9Otg3lTvUn6E9pwFQ0="
+   "module": "sha256-v2kt/wrzP0GZuCgwOt2DGMk7z4teUdh8oGzct52R+1I=",
+   "pom": "sha256-vnTx7wQOHvoINC140clM3zR2/h9Ge2sQTfmt2UV4Sj0="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.2.0": {
-   "jar": "sha256-Z6FKxCSqGWo0ax3Jn0QqbVc0WCrXt+epzN8oqc0rIJs=",
-   "module": "sha256-LC4w2DDqdpq6iX9PlvGeHoLY1qI/UzaJugn0GTMASYY=",
-   "pom": "sha256-bBzMOzcGY8KHIUn12briW/fpLqcVFepzxSlwlzbKMYk="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.2.10": {
+   "jar": "sha256-kL46VyvmzuReXNZfIW1EayaUKw5MWqe2y4czp5/VqEw=",
+   "module": "sha256-qDG76+7EVHk6Pc6uATfuxMsQgMfcH9dvRtoozsY5jcY=",
+   "pom": "sha256-GlysdkekBFTkKydK4N+MCHGe2E9+nePtGzBkicPd1JM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.0": {
-   "module": "sha256-Y3w/yuVyOnQnAmwO2z3GeW3T/nmQ3CKG1PdJbt9dKYU=",
-   "pom": "sha256-E2FqOVx9n8Xc7iclKn9ocX2MaZTNEldL0dsxelGG1yE="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.10": {
+   "module": "sha256-0KpUkVxbV0B6PBdAsMUwz5ZXv1h9bRAYt5qPpn9qiCE=",
+   "pom": "sha256-LvrFvkcJWDd3slBeomA7qOHXvPn6Yz8u1wVNZRGxxKU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.0/gradle813": {
-   "jar": "sha256-g1xNwYoHMl9XkwUMfy52XSNcWWdJVo5HtZe0Sdhnlo0="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.10/gradle813": {
+   "jar": "sha256-vWuXvZ5WO7V9tVqY6q1DBuPws5yKD5vnbkdrIq1R87g="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.2.0": {
-   "module": "sha256-ur08SXopcd/GjlAlT/lwZak6Ixg+jto8OY+E9gzsErI=",
-   "pom": "sha256-2cRaL1cw6E6bhPpCxkoYdNy6ZmjyEsT+KXvqJdwAeHg="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.2.10": {
+   "module": "sha256-5LfdC1VwqnrmWX0fR5vOqU544Sc1+ob4CvqV5wFO/tY=",
+   "pom": "sha256-wKWiGk5u7E2LtqLEkfrELzWrnwjdKva+2whXFayAUpY="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.2.0": {
-   "jar": "sha256-8FcCw6bq725+hCNTvmT1jTMHGX4Vp/F5gE08VQcZ7mk=",
-   "pom": "sha256-6R0DUNf9G+4pyP9OP9bxcZBS7P6V98wXZtnVwnD3iQk="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.2.10": {
+   "jar": "sha256-zGsyeKFt8epvdyDNwRJuoha0rmQvNFTep6NrfZA66kE=",
+   "pom": "sha256-V4pxbzRCIehTlueTh2pIU5kvJ1z+VZDwnjKGYq8iI+w="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.2.0": {
-   "jar": "sha256-pOlvczba6EnznPK2NKU20CoqvfARS3M5Wty4yIGFDp4=",
-   "pom": "sha256-DafPXrsb0m4u/IkRhLzqM8tPKxwpNYEnr1MGHNataZY="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.2.10": {
+   "jar": "sha256-mMcjHIVh/nvvs1UA8nCxUOHuDoM7+wMJFjOE8Uh43eY=",
+   "pom": "sha256-AMd6328a+ieK8Y0tPEOUQYjG6Io0K8yoY6c6xNKOpz0="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -3425,74 +3364,75 @@
    "jar": "sha256-nBEfjQit5FVWYnLVYZIa3CsstrekzO442YKcXjocpqM=",
    "pom": "sha256-lbLpKa+hBxvZUv0Tey5+gdBP4bu4G3V+vtBrIW5aRSQ="
   },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.2.0": {
-   "jar": "sha256-Ttl/0eDJux0JSO1eY8yRRWMTpZUYKVuSssFRSu9VYVA=",
-   "pom": "sha256-5QdIv0Z09lRgPnsbuDBjTsmevZwzDeukytzuwHZ8u1Y="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.2.10": {
+   "jar": "sha256-wwSmfbpqYd3lYOYxCSC+10YwfDhU9mdcKawpEUcxtrA=",
+   "pom": "sha256-jAbH1/JHjJ/y2xlBo7kom3kwKm4qqeAGlGmvCaXkk64="
   },
   "org/jetbrains/kotlin#kotlin-scripting-common/2.0.21": {
    "jar": "sha256-+H3rKxTQaPmcuhghfYCvhUgcApxzGthwRFjprdnKIPg=",
    "pom": "sha256-hP6ezqjlV+/6iFbJAhMlrWPCHZ0TEh6q6xGZ9qZYZXU="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.2.0": {
-   "jar": "sha256-fJrISZ+pGyAep4NlN8Yl3VKoJUnlfms/F1zAx56atgQ=",
-   "pom": "sha256-1M1vjH2tiOZ9iVzT23qNTH3I6N3Y6WeOH1619gHZsO0="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.2.10": {
+   "jar": "sha256-FiV/wA1iXBefQircLgAOxTMkQ15l2bZ9Ar5y8eTQE48=",
+   "pom": "sha256-bEU/65vZTQKRL1zIDAbuIZ9wlhXW/irDCkq5mV/0m58="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.0.21": {
    "jar": "sha256-JBPCMP3YzUfrvronPk35TPO0TLPsldLLNUcsk3aMnxw=",
    "pom": "sha256-1Ch6fUD4+Birv3zJhH5/OSeC0Ufb7WqEQORzvE9r8ug="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.2.0": {
-   "jar": "sha256-ksfW7HxfBdisAcN+dHrGd9iS6ZusDeXlFmg7jzZAdys=",
-   "pom": "sha256-VjapUSxI/NqPgm+ypKwXPCnW6zV0ZHE9VNJaTUbsbBM="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.2.10": {
+   "jar": "sha256-7JIIbZv9XE/VdGIYTPCiP8jVyjjXliQkLXqV8XjmKV8=",
+   "pom": "sha256-ExhZP9wl+FuNIXxAuVT7nwtTzvwnXoI7toEkwugMnZg="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.0.21": {
    "jar": "sha256-btD6W+slRmiDmJtWQfNoCUeSYLcBRTVQL9OHzmx7qDM=",
    "pom": "sha256-0ysb8kupKaL6MqbjRDIPp7nnvgbON/z3bvOm3ITiNrE="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.2.0": {
-   "jar": "sha256-HSbL3a7rb/1FgIU5bs6gsID8Io/gBtz4MD2ldxHzN0U=",
-   "pom": "sha256-oeMpM4wq8LRweB0ECGnpsZdS+KTesi9D9qiR68dPH4I="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.2.10": {
+   "jar": "sha256-aZQGWMIHfBzKu/nqmo5Drxs1FDQEIGdsxcIsY+Wj6+c=",
+   "pom": "sha256-jSN/7gkggI5ypUpgkHNdVohRS3piSppV85zbTAbkRNs="
   },
   "org/jetbrains/kotlin#kotlin-scripting-jvm/2.0.21": {
    "jar": "sha256-iEJ/D3pMR4RfoiIdKfbg4NfL5zw+34vKMLTYs6M2p3w=",
    "pom": "sha256-opCFi++0KZc09RtT7ZqUFaKU55um/CE8BMQnzch5nA0="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.2.0": {
-   "jar": "sha256-YKjHQtYfRPIxH73IqGt2fRcboJ2XvnLWukUNN/fj/b8=",
-   "pom": "sha256-dii0nV53BennadESYAZtmmlXPW2Av4Iw0FRvWo54yJ4="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.2.10": {
+   "jar": "sha256-JYDegcfL6UEuQ9mc7CB5Sa/a8Ig6gSaWNaNhjbS28uA=",
+   "pom": "sha256-vk/z10W/ulfcuiSzhcGrjNLMpxfS6n4SSPwiiD7qz3k="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.2.0": {
-   "jar": "sha256-+1QsLXi5SGrYr9rC5f5IHizs0f9qwNXlVReBkgX7hp0=",
-   "pom": "sha256-/LYda1u7sX6VC98rYhYL/XeH1GTLnp8HLtUwMCyVuwI="
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.2.10": {
+   "jar": "sha256-xwpZKASllSW6HjFFecAaI+zIVmEZ/iHNl39aKQ0ov6k=",
+   "pom": "sha256-cr2P1EbT8c06dXdfmTqTsTHXjHS9ZrMotbxvGoWUaXg="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.2.0": {
-   "module": "sha256-J5YzW2kaW1kRKQSJD7mEz2miukJrlLArTT8Nbrg27GQ=",
-   "pom": "sha256-JWhP7DcwFNjDuuH09/FKz74Rk9u6KSuiF7gJ59+0eoQ="
+  "org/jetbrains/kotlin#kotlin-serialization/2.2.10": {
+   "module": "sha256-4ZjOpME7evt0zzyaEcowNsrJYghZsI5SeW7EjEaQzJE=",
+   "pom": "sha256-7y9BfPkOxLUyEMBxXqZqGQqqROUNNucrTIyaA9/tB2Y="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.2.0/gradle813": {
-   "jar": "sha256-5OpAsyLJqmsdT5K44bm41SNObJyxhPM0NMonqCth/yQ="
+  "org/jetbrains/kotlin#kotlin-serialization/2.2.10/gradle813": {
+   "jar": "sha256-UEfM+UMPgCd2ficjldBO8DaB78vggrbK50Hv8t50qUg="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.0.21": {
    "module": "sha256-b134r2M2AKa5z7D8x2SvPVEZ83Zndne5G2rugWsdMKs=",
    "pom": "sha256-X0As+413MZW5ZwUBJMnom1+EsXJGThiUkpeJv1xMLyk="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.2.0": {
-   "module": "sha256-WPwNZk/Dpn5+a+n9vq7b0hLfo+Un90T4YeeSzacsDkc=",
-   "pom": "sha256-U3q0BzqEelm6dtmaZFqGCbU4L/pdJZGjVLL6MR9JlzM="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.2.10": {
+   "module": "sha256-M2r7UShSAosdpdXQem+4M8+aeX7kszUZaU0xL2gyJ8k=",
+   "pom": "sha256-4ZmwT3NvDHM07V3rc3iZIzRCs2I4pZMQeQsha2k0wGc="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.3.72": {
    "pom": "sha256-nVoT2avDNEXhNm0livCnfkLwGUWs73wJF7nVOYVOL84="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.0": {
+   "jar": "sha256-TIidHZgD9fLrbBWSprfmI2msdmDJ7uFauhb+wFkWNmY=",
    "pom": "sha256-36lkSmrluJjuR1ux9X6DC6H3cK7mycFfgRKqOBGAGEo="
   },
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.20": {
+   "pom": "sha256-NiLRBleM3cwKnsIPjOgV9/Sf9UL2QCKNIUH8r4BhawY="
+  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.21": {
    "jar": "sha256-M9FI2w4R3r0NkGd9KCQrztkH+cd3MAAP1ZeGcIkDnYY=",
    "pom": "sha256-m7EH1dXjkwvFl38AekPNILfSTZGxweUo6m7g8kjxTTY="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.8.22": {
-   "pom": "sha256-T5WKqZPVmE+PXr7UFGVipfOp9pW2BJyfKHOBN5ytqzM="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/2.1.20": {
    "jar": "sha256-U0O/eVeDky5fpTiwvKBa+BC7ByE+25uqdwx4QGj1eGc=",
    "pom": "sha256-3PPeG6Uzk6RJx4nx5RX5qojGA6bTVqSA6kL/fUqYtzc="
@@ -3508,15 +3448,16 @@
    "pom": "sha256-6vPC0+N6UU9C60yVVhpGVpFaJldJeWr53K4ox8pgQ1g="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.0": {
+   "jar": "sha256-BbYoBEQbDJoZILa31c9zKaTiS2JYR44ysfBGygGQCUY=",
    "pom": "sha256-K7bHVRuXx7oCn5hmWC56oZ1jq/1M1T2j/AxGLzq1/CY="
   },
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.20": {
+   "pom": "sha256-OkYiFKM26ZVod2lTGx43sMgdjhDJlJzV6nrh14A6AjI="
+  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.21": {
    "jar": "sha256-PbdSowB08G7mxXmEqm8n2kT00rvH9UQmUfaYjxyyt9c=",
    "pom": "sha256-ODnXKNfDCaXDaLAnC0S08ceHj/XKXTKpogT6o0kUWdg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.8.22": {
-   "pom": "sha256-ko8hhyF0djE8uBbUgHC8dlSqO5pa6B0/xfjCecyPjZ4="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/2.1.20": {
    "jar": "sha256-7SIhe13AlAoGjYvpRAu+L3+fUcRmzdEYXiOFzewZ8jg=",
    "pom": "sha256-5VDFII038AtTOMefcivvkwaR2gWE8tPgfYPTOk2kBuk="
@@ -3545,50 +3486,50 @@
    "module": "sha256-DTc1BD1ot6WvtE0n3mX4Cp0rIIRicJwu27SP1bOVrYo=",
    "pom": "sha256-xVJAhso+SaZ5ht+P3M1mA3uvXzxaNYt2+d1gm+57tjg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.2.0": {
-   "jar": "sha256-ZdEthaO4ZcFg25FHhRcSpksQ2t1osi7qIqlb+KhnDco=",
-   "module": "sha256-pbmP3NnbAX1ULhlyJdzuGNZYpW3h2yzEHhMZbWsXaaQ=",
-   "pom": "sha256-jDyCEAfBNBFVhzm589U4LrgVUds4lc/7iVYeVsD03BY="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.2.10": {
+   "jar": "sha256-nGfMee/WuSFbSdKkMI9fNDNTc3bHyI6JvdZym9CW5ho=",
+   "module": "sha256-23jfCCg1kctnyLnSeWEJ61K2CI1N/hArVF8gEYJJcT8=",
+   "pom": "sha256-RUulB6PTa0rCU99t+W+HOb0m6hnfPzMrELE/LFcV94c="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.2.0/all": {
+  "org/jetbrains/kotlin#kotlin-stdlib/2.2.10/all": {
    "jar": "sha256-4jAPqlnJNSk9q7Chg9LmEIqbARxCcHbD97oQ0ktzugo="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.2.0": {
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.2.10": {
    "jar": "sha256-dAFOxPPveM59p+Pmlk8sUmoxIdXFj++MopeeXzRFgvQ=",
-   "pom": "sha256-Fiq+zmN9Egvzs1mfJIETV3zey68Q1bInq3cFLmYykpM="
+   "pom": "sha256-QauF1niASPGSLe+yQNNRrD/hiCxwurA65q7lIJ8nc9k="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.2.0": {
-   "jar": "sha256-h//zwBlwqqkBGr3lZbtSoXmqbckDjFh4koHtK2jVji0=",
-   "pom": "sha256-NcfaTe0E3/GCIeDzgPo/NhIOvq2hOYOmEQtGWWaKbr0="
+  "org/jetbrains/kotlin#kotlin-util-io/2.2.10": {
+   "jar": "sha256-aCviFxlt0FOGD1vqgEoKEfy3d+VeuKeVEmWUJICNZdM=",
+   "pom": "sha256-vWQ39VNReGM2CYwopgucxMewVaf2Sn5yUcxZV7wMc4g="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.2.0": {
-   "jar": "sha256-nOOw3gU8uf8HoPcXyhQvKQp05NGdkzLbImq+D+thyB4=",
-   "pom": "sha256-XVJ2wbYor7xCBZ80CoTe/Uv7XroYJm3zdDYH5XftX4c="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.2.10": {
+   "jar": "sha256-KgcGfcwTSButT0XghYEjq5MO4EMp+GGSubL5mJ+BRWA=",
+   "pom": "sha256-XTZO7C1K9y+sXm/sOstfl11kpilwMnd1RDVADbvDv00="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.2.0": {
-   "jar": "sha256-FPB+vZrfvk6F+06/MSJSULL8P1Qo7OQ31O1j7D+prE0=",
-   "pom": "sha256-NU7YchvXXwfcCyQbiFg+7oLCTZIdN+lrctmNpi1ISEo="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.2.10": {
+   "jar": "sha256-nm0Epg6bY6UXQSk8LsGB3beLkhBNShBkfUNxBFoDcEE=",
+   "pom": "sha256-Oj9N5gPlwZEtWiK5vdwWlUPkTFc3W0G4vz3Q0+sizBg="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.2.0": {
-   "pom": "sha256-T5NJZTIJBBtZ6uDk3FUj+IS0Kr6/4zzZTBV2+9DaWU8="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.2.10": {
+   "pom": "sha256-3uJq3iq7+PpPEB6Apj2WbdNyLcklVrlnQ2nrxwbg0n8="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.2.0": {
-   "pom": "sha256-QBsEZwxCCyyDNuXLtxvL9tJCaVIIkRs1j73lk5dw/tk="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.2.10": {
+   "pom": "sha256-QAmcfnDkk7kz+wtMzxUfQ5DqMjf6OqpZrzrKdB4wNDI="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.2.0": {
-   "pom": "sha256-EK1dJbeSBjb82VVbw5mkBVSOS5x7RWCfo729Ux/Zx2U="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.2.10": {
+   "pom": "sha256-j3QAPSaXGo4DiwwBEgam7AyYHncOl+RCTQW6iCE3Bo8="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.2.0": {
-   "pom": "sha256-Th/4G5CLrp1FxpqGmFPveeupDcyXEUjGYCpKrGwZ0nQ="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.2.10": {
+   "pom": "sha256-JHP8ziIfRqir9uuwOjY1IP/G5RTeouyvW/l4AXfo30k="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.2.0": {
-   "pom": "sha256-i6lXKixJ7Cd6QAKYfm3bdhFQXvOogL2sR7lDX4GrRUA="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.2.10": {
+   "pom": "sha256-22+s/JWr9dqfBxKCGDrbqRRgYPNYXzjVRpDRnlsYVCc="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.2.0": {
-   "pom": "sha256-Pe0maNCDIMJHTqGiy34la90Fq8/SbWKF6twKL1MDVm0="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.2.10": {
+   "pom": "sha256-XdM08PFm6ck8IqGLmxhKLvG+MHAzd9OmBwun9bTFznM="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.2.0": {
-   "pom": "sha256-GDXSnI7Vf5WwZO0Na7y7pYTzBAh0YxAeFPSgY2exPi8="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.2.10": {
+   "pom": "sha256-YPXRl6wPVnnh5/T+nO6G1+hA+p5xcDaW76UIcwn3d8Q="
   },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.23.2": {
    "module": "sha256-9frJHDc6AJjlzK5iIeibtxoUkM9qiUnuNI1G7hyo06Y=",
@@ -3639,6 +3580,9 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
    "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.9.0": {
+   "pom": "sha256-vqVRHpAB8sWTq1CA3xMbIZq14ghcxZec5YPqzUlG/Xg="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.10.2": {
    "jar": "sha256-XKF1s43zMf1kFVs1zYyuElH6nuNpcJs21C4KKIzM4/0=",
    "module": "sha256-6eSnS02/4PXr7tiNSfNUbD7DCJQZsg5SUEAxNcLGTFM=",
@@ -3654,11 +3598,20 @@
    "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
    "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.9.0": {
+   "jar": "sha256-rYnCiSI15nDyItgZyz2BGIFDyxmgW1nfmImuQmn1xwo=",
+   "module": "sha256-syGomeQNPONFcHqiz9qZg60NzGn+p0qbi/kGoWwc+Kk=",
+   "pom": "sha256-GcSImUGzqgmL1XzGTwL5razGVNVxoSqVbeS1uxSMZJk="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.10.2": {
    "jar": "sha256-MZtlMAnUnHCYL5jfKcyE/HAlsJLLBXHI51MuOtQ2ba4=",
    "module": "sha256-j+JUF35xGnzRijwG2CQvzpRfQcLMoT3BmzOuQqVDUBY=",
    "pom": "sha256-UZ2lQACW80YqTa6AeDrQUEE9S8gex65T+udq7wzL7Uw="
   },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core/1.9.0": {
+   "module": "sha256-rVNANKlTtOEsvuuHTGat+LHKFN8V/g0uZUeqNOht/so=",
+   "pom": "sha256-dw8nk9BeKwJ7nHmZOOwdLU7xQc5YGceAwyw5lcrbCkc="
+  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-play-services/1.10.2": {
    "module": "sha256-2iYsGjUinEbAsuBV6CQG3oYM4aQmWaOhf5MserOVUP8=",
    "pom": "sha256-jTgFmv8j4bKsIW3trMsboV3H0UyAYVJE3gkcxhMyCWo="
@@ -3673,36 +3626,52 @@
    "module": "sha256-kFK7SUS5FqUGX2GNfUb+EqTAxonQIbyYQ1v4l3WIsWQ=",
    "pom": "sha256-zt+0Miu5cVkXrmmCCeoS3ziKuliVy7rRxWcith6EQ8A="
   },
-  "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.7.0-0.6.x-compat": {
-   "jar": "sha256-N4w1jY0Y2GgTn3pYDCen0830hz8OPyFLn2JAnW+QStU=",
-   "module": "sha256-YPK2J+GEvwQ3IffXGzdRgsaUkbU86+KvvAGmIunYDZc=",
-   "pom": "sha256-fs60N3yxaihqLFhPO8A/2/1DTDHe86XEBNTHQFw5VOk="
+  "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.7.1-0.6.x-compat": {
+   "jar": "sha256-z5zfezB0BEZXoagLwbtSgLWFRalnrH/kKxqjz5MwVxQ=",
+   "module": "sha256-J/MbNeJ4XVidhYHTbJ+dZpK0S7Y3rBW2kcVGHdDF7Iw=",
+   "pom": "sha256-HfcIy6EsD0qC/LdoyoPc9LgPrJ5i37QCvDYkhexE/PE="
   },
-  "org/jetbrains/kotlinx#kotlinx-datetime/0.7.0-0.6.x-compat": {
-   "jar": "sha256-9NUs0+G2huECJW1KZRXwksdoBKE0F9SAMtnaHzSmWP8=",
-   "module": "sha256-VIqIn29omVh7PDkPd3BJyNss7PTbG7GZC8GyH/WyHso=",
-   "pom": "sha256-5gqOhdZjzNTHK9XMhiIDv9/NcJ2W5jLI9Bfnb1YW8xc="
+  "org/jetbrains/kotlinx#kotlinx-datetime/0.7.1-0.6.x-compat": {
+   "jar": "sha256-Mp/yxos4TqGgxNQNScdfMzu0pCItaQEX5j6jQCu2dIg=",
+   "module": "sha256-Z9HcRg78U5nv5IcpK32V8vIY4kmAamOO/FxJrqptU+I=",
+   "pom": "sha256-iBoHz8YixkJPjy675W0bZLzLqjqLs43i5MCbTpcR/8g="
   },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.7.0": {
-   "jar": "sha256-6jimaw/0btgt3tnoHS3OcOX74DvWzFK0/IhpOB3qe30=",
    "module": "sha256-D852CxW6wLkL7xvZDJfi0V+sQ6ZtwSCbSq7Jadk0Nv8=",
    "pom": "sha256-mhfWfOIxynIhqWkS1WVtjRZ1gJ5FI/LDmupvs+o6bV8="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.8.0": {
+   "jar": "sha256-PagF6dov88sRn3RNzRHeahjjKluTNRjxdBi6V5XPp3U=",
+   "module": "sha256-LQKSG80vxBFFHMHvS8M46niUgzhq9D0fY7KYzpFP6aY=",
+   "pom": "sha256-HOhkNWaxjNIWBwGyYa5DIJoyoqsOmAcQJm+RQPJW8iI="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.7.0": {
-   "jar": "sha256-01Y1Kw5VW+Emqtypvjm7d0kx4ypQCO3QYAmNu0fVfp4=",
    "module": "sha256-3NfGKkJ9279ezgt5jcEqD41VcSN/UScFEKUHIotjM3k=",
    "pom": "sha256-b+eWaxTo7fC/rO+FfIiUpr9EtmFsbwK/7UoJMU7+0Zw="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.8.0": {
+   "jar": "sha256-g0mATPWbsOhVOZ0C972+oRBKQo4zd36XG/MdG70lDT8=",
+   "module": "sha256-Nw3ClkvQ6ajt1xFYBBEJ07c4e9hqtoTEXsR+a+iYDxY=",
+   "pom": "sha256-tQDMgM5ypof7aYWm2Z0ahw3ikW7SoAgpUl5PtWBmOkE="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.7.0": {
-   "jar": "sha256-bt7cm+TYeK6oDH3WCfkb/Ef809NsyR/Q8/Mo+9ZlbI8=",
    "module": "sha256-dDDspoloWorXVm2MgIIUpylQsdbwNjQd+MTYKah3Bsg=",
    "pom": "sha256-I4nhfLeFp854BZ7v7yv5fpGCbCe4PMzhkbTkLtlfiBo="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.8.0": {
+   "jar": "sha256-YQdwzIVe3xxX2fzXxp/QQK9Xra+INFBfkYBd5oB4PRM=",
+   "module": "sha256-iwARgP4DhhHnx8R3y+psA1vod1U68IC8nXcXvtx8clg=",
+   "pom": "sha256-lxbMNmw5CB2vEU/KHNLzkUzhB4mgG2rK8Hrb//YTbC8="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core/0.7.0": {
-   "jar": "sha256-4QKwiGCeeovbzCd6VH5GhOwER+QIk9coWDH769Gyfug=",
    "module": "sha256-gTKXY+sZquO3OGcb7DFrkESEkcO/Unj24Q6kxwKS4iQ=",
    "pom": "sha256-fu4E9DS9OmrRjhQFT0SH9DvKyQwDabBFA7FltzG+3Mo="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core/0.8.0": {
+   "jar": "sha256-KAA+vl98bQrGW53+o0RziH498p991fkEpF2WxCELZ8I=",
+   "module": "sha256-m5KKLT5wpVBAcOFrHgW9wkdDdEyzxtXBegfOMS/R6q0=",
+   "pom": "sha256-Kan8XPxgjhJBdvbJmzLL5HhBj3ypws2SRgFNLDKaql0="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.6.2": {
    "pom": "sha256-ew4dde6GIUmc+VQwyhL9qjL0p/kg1cMBv+lfoYfyczc="
   },
@@ -3799,19 +3768,23 @@
    "jar": "sha256-ZX7efX+OF1yQmyPKoQ/NTUpREwT9k4qpzIRXtDeJUNU=",
    "pom": "sha256-/jziiqT0Ga0GcErRyoIzTQ6HFmfKWxE8UVfnUXzhMh4="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.9.18": {
-   "jar": "sha256-4P1mqoajyPXIJLBJL5sI/P5UN4gB7x+Sir1GVA1jM/8=",
-   "pom": "sha256-Pq8UmTxE+PUpwzy1muo0sTOUb9l4AaOvleqy97sBOmo="
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.9.22": {
+   "jar": "sha256-aAk1UCKKFPG58Ake5xNYpLt6h3En8D9a+4egB/xaBNI=",
+   "pom": "sha256-uSU+Qn4MSZDFQ8+o0IfIv0sFXKVsVimH6BuFuSBKsVw="
+  },
+  "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.9.4.2": {
+   "jar": "sha256-bi6GlwC5lL5fRjFIDmdTNXmXETE0iyrlUjbddNJyIWE=",
+   "pom": "sha256-k6Jnui8eKqWK/PvEZXpogmQnbXPYBOI1pzhcO1lEVMk="
   },
-  "org/jetbrains/skiko#skiko-awt/0.9.18": {
-   "jar": "sha256-xGaOKnif9vLlmnLAs6xhVAppYYtDbJCoTOLT7Zd4atI=",
-   "module": "sha256-EGBQrIr05YJ2+Bq2FzKs0MevZ21FIbMtioBx8MPV2y0=",
-   "pom": "sha256-rCr1hVUP1G5nNukZWzUgDfh1Bf5g4dpqke0lNzxLA3s="
+  "org/jetbrains/skiko#skiko-awt/0.9.22": {
+   "jar": "sha256-xKlxNiYDD3OPrb/7ekWN5FvGKeL0Ax/zT3o40dajce4=",
+   "module": "sha256-pi5LnVV1dmhGJqSiVBBpcUeLfZOCSzFna2LAl1L2EAo=",
+   "pom": "sha256-6UYBwLv1snxEQ4gZqrxkhJ0Dzerc8qKFEXpRlv/FMhw="
   },
-  "org/jetbrains/skiko#skiko/0.9.18": {
-   "jar": "sha256-1lA/lgz5/+CHXIQmBK8lCpANBiR7OKAnO984cz48w4s=",
-   "module": "sha256-cVpesso+V/XZiU3JB7pVKzwLiJFU70d9CkX5vNAQ13E=",
-   "pom": "sha256-ULBGubYqCTrihATJtiQrtHFBNYhH5e6gC2AZueIlgec="
+  "org/jetbrains/skiko#skiko/0.9.22": {
+   "jar": "sha256-yvbr+MUmnYjDyDq7LNP3hzCLOH6eb3iSwuv7XtNxTGo=",
+   "module": "sha256-I/6GSYVyxPJ2q5JL4rGNoL/CHGK+CDxUAJ4ZIEmB3AE=",
+   "pom": "sha256-2DDjbzP+hH/q7frjMWAk72KMQXroLPzEr2kWvZ5uo1Y="
   },
   "org/jgrapht#jgrapht-core/1.5.2": {
    "jar": "sha256-36WW6fDQg48bXoHdDNYOOnbCwpCsJaCgKf/eWM9eTBQ=",
@@ -3845,14 +3818,14 @@
    "module": "sha256-9+2+Z/IgQnCMQQq8VHQI5cR29An1ViNqEXkiEnSi7S0=",
    "pom": "sha256-5nRZ1IgkJKxjdPQNscj0ouiJRrNAugcsgL6TKivkZE0="
   },
-  "org/junit#junit-bom/5.11.4": {
-   "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
-   "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
-  },
   "org/junit#junit-bom/5.12.2": {
    "module": "sha256-3nCsXZGlJlbYiQptI7ngTZm5mxoEAlMN7K1xvzGyc14=",
    "pom": "sha256-zvgP7IZFT2gGv7DfJGabXG8y4styhTnqhZ9H39ybvBc="
   },
+  "org/junit#junit-bom/5.13.1": {
+   "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
+   "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
+  },
   "org/jvnet/staxex#stax-ex/1.8.1": {
    "jar": "sha256-IFIlSQVunlCqNe8LRFouR6U9Br4LCpRn1wTiSD/7BJo=",
    "pom": "sha256-j8hPNs5tps6MiTtlOBmaf2mmmgcG2bF6PuajoJRS7tY="
@@ -3923,9 +3896,9 @@
    "jar": "sha256-gK2+itXwUUQDwhKe6QBFMcW24PeKckh2kiETRrdS5+k=",
    "pom": "sha256-U+NAleALn/QNArmfygz58QgJs7PvWx1oG8P81r+PrlE="
   },
-  "org/nibor/autolink#autolink/0.10.0": {
-   "jar": "sha256-MCswFgloQV7mzRkHmHE4x1daYxX5tu8Tuf46vIc2eFc=",
-   "pom": "sha256-sEv9glJXPUuoEX/BU/QDWXgIa6r1+HCaD+Qzl0g7M48="
+  "org/nibor/autolink#autolink/0.12.0": {
+   "jar": "sha256-BGR++Ym9gJbPwlOotbjDZ2CRjj8WPB2Rjfbfv7eaqMY=",
+   "pom": "sha256-61Tilrfa+U86X551AsxtWb9PBPUPmaaeICAvKbxyVf0="
   },
   "org/ow2#ow2/1.5": {
    "pom": "sha256-D4obEW52C4/mOJxRuE5LB6cPwRCC1Pk25FO1g91QtDs="
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 3edb0ffc9d5d..40db2aaa0be7 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   gradle,
-  jdk17,
+  jdk21,
   fontconfig,
   libXinerama,
   libXrandr,
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "1.13.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20250705";
-    hash = "sha256-9UT75HntRswpf1G04x07DfxNfR3PsMv0Ee/NRVrJS3Y=";
+    tag = "r20250830";
+    hash = "sha256-m52oXJ+6tfTP8KE0+g5D67B7C0HVJRg65GWp7Vx2OQc=";
   };
 
   postPatch = ''
@@ -47,13 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
     useBwrap = false;
   };
 
-  env.JAVA_HOME = jdk17;
+  env.JAVA_HOME = jdk21;
 
-  gradleFlags = [ "-Dorg.gradle.java.home=${jdk17}" ];
+  gradleFlags = [ "-Dorg.gradle.java.home=${jdk21}" ];
 
   nativeBuildInputs = [
     gradle
-    jdk17
+    jdk21
     copyDesktopItems
     autoPatchelfHook
   ];
