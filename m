From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyguard: 2.1.0 -> 2.3.3
Date: Mon, 05 Jan 2026 10:45:50 +0000
Message-ID: <477105.patch.f111abee2338@nixpkgs.nixlore.dev>
In-Reply-To: <477105@nixpkgs.nixlore.dev>
References: <477105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477105/commits/f111abee23385aa6e8ecfcb77e7328a78562733f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/deps.json   | 1265 ++++++++++++++------------
 pkgs/by-name/ke/keyguard/package.nix |    6 +-
 2 files changed, 674 insertions(+), 597 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index 47373ba9915b..265dea7973f0 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -112,9 +112,6 @@
    "module": "sha256-v+t72E8/fdp71ztnCdSh9h9aN/hDcouuCKBn49+aCu8=",
    "pom": "sha256-LWXI0LNtS0+q3ESv+breI9hx1xWe7fKz8C2AKzS3elc="
   },
-  "androidx/compose#compose-bom/2023.10.01": {
-   "pom": "sha256-brBsrckwx2qUp+PRzAYIkCdbYUJ7lpM9YFT09kHrGeE="
-  },
   "androidx/compose/animation#animation-android/1.11.0-alpha01": {
    "module": "sha256-9oLHBmlFxSSRXFnMYTmKBkhyoPxM4vvQ4qGizc4DvbI=",
    "pom": "sha256-UsNLz1ZoroFYeVmu/xZYVClfVJk17ZnlXLqOUcrGwYA="
@@ -299,6 +296,14 @@
    "module": "sha256-PLBhoRaZG317ktJzb1pkss80GgPjGiRyn+2ZGA3keC0=",
    "pom": "sha256-SSeBP5mRMoWvpI46X7eSRZ4PvZmJVRRMv5Ky+cUzPKQ="
   },
+  "androidx/compose/ui#ui-tooling-preview-android/1.11.0-alpha01": {
+   "module": "sha256-oehfDBjTowMavCLyKztI5DP4WgN62L52X9/5WFpYF0I=",
+   "pom": "sha256-B18Meh6BhyktA2dqoD0eWP6PXgi9PiRPl8GicXYwqxw="
+  },
+  "androidx/compose/ui#ui-tooling-preview/1.11.0-alpha01": {
+   "module": "sha256-+t09kG8qgFP37vh5122hE+Sp9bfrL1OxpzPxFF/CxHU=",
+   "pom": "sha256-lpWOQOW0rjbG+e6J8oB/302R9NikDhkx+V3dqOY5O3Q="
+  },
   "androidx/compose/ui#ui-unit-android/1.11.0-alpha01": {
    "module": "sha256-4dEmbeIB1sipYABgRmh/+d9+Dybwqg1ADX0CRJWSTGs=",
    "pom": "sha256-C0i6yYvS50SBY9Fg7aQJE7L9xdQi8kSNNpyo1Pzij7Q="
@@ -361,13 +366,13 @@
   "androidx/customview#customview/1.0.0": {
    "pom": "sha256-zp5HuHGE9b1eE56b7NWyZHbULXjDG/L97cN6y0G5rUk="
   },
-  "androidx/databinding#databinding-common/9.0.0-rc01": {
+  "androidx/databinding#databinding-common/9.0.0": {
    "jar": "sha256-Zsq4JjnawPbCQzRkwJOwdNYIxLuIfsOKm4vErJgSZzI=",
-   "pom": "sha256-aI5DJ+7qLL/F73L6Z1OZ5OQhn4UxqEAqW2GDGdwPzAo="
+   "pom": "sha256-3nQbrkALoWErOfrIFGpRw8jhUYM/a5+DLsUR9l/+U+o="
   },
-  "androidx/databinding#databinding-compiler-common/9.0.0-rc01": {
-   "jar": "sha256-2QOj5G9z0XUpgSDH23ANQNDFWnu3tsukmXLPsWTRlaw=",
-   "pom": "sha256-e42K+1uBKlfco79QaT42ygltI8LX0IQuE2Aeks/t9l0="
+  "androidx/databinding#databinding-compiler-common/9.0.0": {
+   "jar": "sha256-HTEjQbxuDogG9nxZiKQClim9Ln7QMz69RJAjB26rd+o=",
+   "pom": "sha256-O1ceHqqvYm21eGAKLQsF3N2ykzhsvXRrOV46ZBFTkEg="
   },
   "androidx/datastore#datastore-android/1.2.0": {
    "module": "sha256-U/kAVQtHVnYQYP745BksTqeStV3xax2Cyn+zpjV99+Q=",
@@ -737,16 +742,16 @@
    "module": "sha256-d1/BPEL66LYQxPOQTOMEgzGAF43alcgXIkDbKquF+l8=",
    "pom": "sha256-iGIIDxArgM0qJzcJCG4CNFCGi1iazQY8od6wEl7CCfE="
   },
-  "com/android#signflinger/9.0.0-rc01": {
+  "com/android#signflinger/9.0.0": {
    "jar": "sha256-veV2D0rgMs8ChRs3JeIqw5H8VXkoJsAljJNhN4ZyaSw=",
-   "pom": "sha256-W7Lr8AsS9E8Ua3uNPpcOtqZ36f+aRSKiMETzOHz90ts="
+   "pom": "sha256-D34ATG9QrfhTT9ELBcm+dwX6zmmpG8vHAIQwTtfZPoY="
   },
-  "com/android#zipflinger/9.0.0-rc01": {
+  "com/android#zipflinger/9.0.0": {
    "jar": "sha256-0q1t3sbaKuFCqP468vJSnz+/d4UuLbf/JhrXuSSxGfo=",
-   "pom": "sha256-bKg3YK0XYI2updvjcjP5rGy5tmNkZYMpkbF5UPKCv3U="
+   "pom": "sha256-OkyPeBU/YlBnzmky6grnOGoNrSiCQof3HQjEgp7abFs="
   },
-  "com/android/application#com.android.application.gradle.plugin/9.0.0-rc01": {
-   "pom": "sha256-R2a840QP9XWmlIq/l7J8HVmOyqfzUPVu3MaNvIP6iz8="
+  "com/android/application#com.android.application.gradle.plugin/9.0.0": {
+   "pom": "sha256-k5XiW49dPK+rzQnRyyHgNo+i0cWaxN9w2ALYTx7k3/U="
   },
   "com/android/billingclient#billing-ktx/8.3.0": {
    "pom": "sha256-Yfdvz4C6UuSgX+utw4xx82TrKfPkyBtekTvIhyc1n3Y="
@@ -754,120 +759,120 @@
   "com/android/billingclient#billing/8.3.0": {
    "pom": "sha256-cJPjGv6SbvKyCMcsKUHo3GtbS13Jcjh+MEjrTd2R9SQ="
   },
-  "com/android/databinding#baseLibrary/9.0.0-rc01": {
+  "com/android/databinding#baseLibrary/9.0.0": {
    "jar": "sha256-eUETcJ2rIbBsJis3lec8twj7rK5hcV80Nh4a9iN6GHA=",
-   "pom": "sha256-avkoAmtCTmpP/wePpK/1zK9PUjWjJUDvIkMrh7/hba8="
+   "pom": "sha256-VpQqBOtCjf+jwsMV6L/JXCNwId8am8FIYXkF0m6I88A="
   },
-  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.0.0-rc01": {
-   "pom": "sha256-HhH/i9lK5E41IwSlnY2Ly22HxbCHNfAlcLBFkI3tqpY="
+  "com/android/kotlin/multiplatform/library#com.android.kotlin.multiplatform.library.gradle.plugin/9.0.0": {
+   "pom": "sha256-gh53Q17N4G0/KwPbCBso4SBMAkuAK8m8lwCJiovPuWs="
   },
-  "com/android/library#com.android.library.gradle.plugin/9.0.0-rc01": {
-   "pom": "sha256-xAbPUUhs87y1WRKJ87+uk6edMukXNbi5Xclv8uWbttw="
+  "com/android/library#com.android.library.gradle.plugin/9.0.0": {
+   "pom": "sha256-J8zJRT9ugrkESfks1eDbQAzDG1reDgdE0YgmnMkheTA="
   },
-  "com/android/test#com.android.test.gradle.plugin/9.0.0-rc01": {
-   "pom": "sha256-vXLudnm+anYjIK68K7OKT/nEOi9GBda+xCpKspUUmZE="
+  "com/android/test#com.android.test.gradle.plugin/9.0.0": {
+   "pom": "sha256-2TU66P683b350/tYQXdeTZO4UfgircpRHgFPGv4xo0s="
   },
-  "com/android/tools#annotations/32.0.0-rc01": {
+  "com/android/tools#annotations/32.0.0": {
    "jar": "sha256-O0u5YgwX0Z5b2RrBmICAVTVztMO3Of3ZJBb0Ly2vPng=",
-   "pom": "sha256-kWDNTW/imhcG2NqMk18iAt6Ufdl2lzlhymJLbQwi0rA="
+   "pom": "sha256-qMsI/yYqETf/9QB+iWzAVoTQiiEOmrqTVeMg+2UJLiE="
   },
-  "com/android/tools#common/32.0.0-rc01": {
-   "jar": "sha256-6wwnqYu2QBg9d0XTNpWhL01F6w2F5DJXNU/DChWnVgE=",
-   "pom": "sha256-kQ2Ov+updVBFM/z4FwDaVghmutG2ThtMsNF7SJZ4hAo="
+  "com/android/tools#common/32.0.0": {
+   "jar": "sha256-eWI3pA3TFdnQrQbTCcBNYbgu3Yuk8/s9R4k0MKnqpRU=",
+   "pom": "sha256-ktPF5E+82SJOQty6iGGbQVA5HS3raqdERpqJWdZQmuA="
   },
-  "com/android/tools#dvlib/32.0.0-rc01": {
+  "com/android/tools#dvlib/32.0.0": {
    "jar": "sha256-JElVTwTu4tRxIAie4b1JFUp8Hg3XOErPxbXbnOulDig=",
-   "pom": "sha256-dp/E3bIGOB6K8JFwmFUH69K40QKQC+UwB3vIW4Bb/EE="
+   "pom": "sha256-wYv5nHi3QHkneRhh8UMcRyTySMVsnHQzpg9AIIciF3s="
   },
-  "com/android/tools#repository/32.0.0-rc01": {
+  "com/android/tools#repository/32.0.0": {
    "jar": "sha256-p6IVV2UN1pXLL2Eu4/r9uoItgW2+NBjQ7VqpD8mSsIo=",
-   "pom": "sha256-an064LheH33oaqjq0OtfET2/uDgJ58ODkuaIMBxauvA="
+   "pom": "sha256-i+TBghK9fmG3SQ/fTRp7sjhz9eTB2u8QcMZnooA2umA="
   },
-  "com/android/tools#sdk-common/32.0.0-rc01": {
-   "jar": "sha256-B653goGrKGPitr8sm5Uj2iRx12EXzGqJ/tkd4ZP3CCI=",
-   "pom": "sha256-sGoXc2vn13jKnYOPiWsV7aDgP98tPskJc/+8msCHZBk="
+  "com/android/tools#sdk-common/32.0.0": {
+   "jar": "sha256-hwI7E754YY0IzjYVvXuMmK+MLrXhrXkSvDBeT1FsAKQ=",
+   "pom": "sha256-i6ACUR0/pZ19bAn6anaMu/g3SDNoon4xf/RE4cJI4ns="
   },
-  "com/android/tools#sdklib/32.0.0-rc01": {
+  "com/android/tools#sdklib/32.0.0": {
    "jar": "sha256-4DdN3gsI2AySzh/CI+Zh0tFluDMkur5PM2i3H2VPTNY=",
-   "pom": "sha256-63TDX3E/mQBiQ1pA9t8Bgom5NVJCMtdaBb/1htOI04Y="
+   "pom": "sha256-ZRUDy8Bu+oZOLosYFnq1pw80HkI8SpZH/YomgNhGJBg="
   },
-  "com/android/tools/analytics-library#crash/32.0.0-rc01": {
+  "com/android/tools/analytics-library#crash/32.0.0": {
    "jar": "sha256-FYnFVWPI9ZWFjLR4cI2dMEOWnBi3hBcLsPvf/9tEx7w=",
-   "pom": "sha256-d4tzgNwUtk5vFn0ZWRO8lSM7JOGOE7EkpypSdyTAit8="
+   "pom": "sha256-FHgmyR4JhHBuNskekysnTlN10bjCxbjYwsjplPLgJG8="
   },
-  "com/android/tools/analytics-library#protos/32.0.0-rc01": {
+  "com/android/tools/analytics-library#protos/32.0.0": {
    "jar": "sha256-oQjraJ2N0FblshhDaq/ZcjS5dqCUOkRqw2dRxqueHaE=",
-   "pom": "sha256-xuOLIa/NGUamLH36KXOsuaEwlK03h05ttN+QNG/Fi4k="
+   "pom": "sha256-TYH+GjLfuhj9qe3yLZtgvFvSIOme5yOCr/vSk/F6a9g="
   },
-  "com/android/tools/analytics-library#shared/32.0.0-rc01": {
+  "com/android/tools/analytics-library#shared/32.0.0": {
    "jar": "sha256-u3hAfzc/2U1hf9LGUTxfPANYOg84BDd0Kl51wLbFa0Y=",
-   "pom": "sha256-acGVfAzQU0/8TPbfAdhAHw9lLtsrZdd4EYpmT9i+uQM="
+   "pom": "sha256-6QquthvM12P2VXRHJcw/O6ouRxtliydAAExvCQek0So="
   },
-  "com/android/tools/analytics-library#tracker/32.0.0-rc01": {
+  "com/android/tools/analytics-library#tracker/32.0.0": {
    "jar": "sha256-QDIlncwx+Yc01Q/cfWzmPXmSBf8qG6BaMZWa8zAdKlI=",
-   "pom": "sha256-XvwVJH3y/1gpXzdDHYigFF37zmLhPSqXN85amvJtsIc="
+   "pom": "sha256-em/UOYa+7x5rZ/ph4SzpY9DzquwmKhFU/x338xjvKXs="
   },
-  "com/android/tools/build#aapt2-proto/9.0.0-rc01-14304508": {
+  "com/android/tools/build#aapt2-proto/9.0.0-14304508": {
    "jar": "sha256-IzW6t/2Cae6Y04Q0EMSlVT0x3XH5oi9JshpnbTE5yII=",
-   "module": "sha256-NoyDJ/vZc6y/rNE7xEP0eTibKCHV4Su1d2O7pyCeZ4Y=",
-   "pom": "sha256-PrKiK8x5nar7yOnj7ihkQP53ypHIwtv90uM4BMZuPTQ="
+   "module": "sha256-TISkG978WIMw6TznOHuNCrh8xE7S59rHGczivp87N4g=",
+   "pom": "sha256-Ou9oI82xSlTsFgsr2G6lV2cZYMJQOMJnr9Um0bPElPs="
   },
-  "com/android/tools/build#aaptcompiler/9.0.0-rc01": {
+  "com/android/tools/build#aaptcompiler/9.0.0": {
    "jar": "sha256-gzQQztsH1kZ3AqQ/h3vIJ4lg45c6LXQ+1GFaxQqi5+g=",
-   "module": "sha256-Yn3d3NrGpY/qnNAz4nrXTxwXVpbd5IpMOo+o2WHwMLU=",
-   "pom": "sha256-jKo2nXh1ST05uFsNfpcqMzKcMQHLwOl7YG8b8zpJSww="
+   "module": "sha256-DehHsbec7pfguCqBpvQu7HVvaxq5rkl/hXnFgNfc/9o=",
+   "pom": "sha256-MmDtGCKOcjhPl9OuWev8c15QxD2nmEPM3xi1b6RDiGk="
   },
-  "com/android/tools/build#apksig/9.0.0-rc01": {
+  "com/android/tools/build#apksig/9.0.0": {
    "jar": "sha256-VizQqIiQlg0uzkjhFsYfEociIvHcwwaJB5k4K8AZsgE=",
-   "pom": "sha256-IbdouH6ctyoa52EFqMhesOvUG0YUf0WgFLDr62U49pg="
+   "pom": "sha256-JzFcFClP1KLxDaJiYObK0MbR8CHLAsWqL5AeASphW/U="
   },
-  "com/android/tools/build#apkzlib/9.0.0-rc01": {
+  "com/android/tools/build#apkzlib/9.0.0": {
    "jar": "sha256-3ZxKX434B+biOhH2FyLjUzUnXm3ZLfEOzuS0IHSpP4Q=",
-   "pom": "sha256-k+PsUFPQulShktdRsblGspE+9h5bzI5VZspZY5tSle4="
+   "pom": "sha256-olIEnY9Hj+Gatkezy4uxpaD2iClNbVCerPyqhBpt3zQ="
   },
-  "com/android/tools/build#builder-model/9.0.0-rc01": {
-   "jar": "sha256-0TWH30QGIo6RdTARfpbU4mHNV9Ei9geHSrYFn27VbLg=",
-   "module": "sha256-n+XVxGQ782oBhv3D79EPaf4m+T4dWritPaT2of7KoTM=",
-   "pom": "sha256-XDkkt0FYR8Kj7ZlmqgcTjpVYvf0/0sMyNlAOFG9rwWI="
+  "com/android/tools/build#builder-model/9.0.0": {
+   "jar": "sha256-yOVRVCliM3Pix9QAlB1lzlhhfO98BYL0VXveMXRjQeY=",
+   "module": "sha256-KeW/Go9cvrljvS5DX6lINBivQNhFanT4eZ9U4xb3kKU=",
+   "pom": "sha256-Dz/yQz9aAedcbEN5W4D/ZsQdkFWsUdW2ooYX10DbgCg="
   },
-  "com/android/tools/build#builder-test-api/9.0.0-rc01": {
+  "com/android/tools/build#builder-test-api/9.0.0": {
    "jar": "sha256-spSR7G0RqAEpif27VI8WxmT73ZOzOZ8T5nCu6CQZ8Pw=",
-   "module": "sha256-hT2LOVkEy7v5aHlJKPFHHN1+LkQr+ny79pq5hzierb0=",
-   "pom": "sha256-dtfPF54npwLFL+JVr/N5j8KJ5RCDY8pj6xZyU2rhopU="
+   "module": "sha256-zgiD+Eei0zfeTQoYSK9TmGs8suRn3GlJ4S6xHqMzTnY=",
+   "pom": "sha256-X/x61HQ6mxpF1EqMxP8p5FUGU6IHGyj+JwczJzn+Wro="
   },
-  "com/android/tools/build#builder/9.0.0-rc01": {
-   "jar": "sha256-BoNr9b8i+jXHb+7HcvzYVLDA3hIOPzHjoDVy3c6uNSc=",
-   "module": "sha256-ajKrlG97pXSpNlaEhYdJfbQg8ptfaYh9x6PvwAq9HX0=",
-   "pom": "sha256-2rdRNVxmWFkorE4dkOlfwinzNv9gv4hV3SCSOAiQc/U="
+  "com/android/tools/build#builder/9.0.0": {
+   "jar": "sha256-QtBJADktLFZyXNU9MEHzM0+Xz+/NVZJvvKLJ1ZJPEY0=",
+   "module": "sha256-sfJ8/2sw3E8ZlCUPQ5zl+lmWq7ilfY2ck012k1DtVkM=",
+   "pom": "sha256-vx+p14VU5HCeuyvXKfrSWaHEYn/HMIgDfX//6qKbiT4="
   },
   "com/android/tools/build#bundletool/1.18.3": {
    "jar": "sha256-zK0YUU/ZfbAQhWsrvtQPSB+LqTSTaMl65U1y41Z9AXE=",
    "pom": "sha256-+mdLOblsrpgBXzhQ82bP6wD+bHrqLZCyDAF7kOCZba4="
   },
-  "com/android/tools/build#gradle-api/9.0.0-rc01": {
-   "jar": "sha256-dy2ywAIXhdPqOzFvgRLIeqfrODBX9ktEOrnRI65PvJ8=",
-   "module": "sha256-7n5qrsWfsH/yt/PXXCSIG2Lpw89fcQFsNe4CkgAwOm8=",
-   "pom": "sha256-/7ilcQ0p1hNYD0lUpSS3WOeYXowsI14IQ5fcZNq3TMs="
+  "com/android/tools/build#gradle-api/9.0.0": {
+   "jar": "sha256-oE1EeqGu/eEu3MuJg5ZJVPGbRwGCTfvrm8SEcUD8HlE=",
+   "module": "sha256-oIvFQZmXxb2+R+8qNX7T3Q2mwq0VmPX2OmcRgeBDimQ=",
+   "pom": "sha256-0ptOGvItYZnFnee9lTRFu5/zK1cZuCN+sOmnO1hTHJs="
   },
-  "com/android/tools/build#gradle-common-api/9.0.0-rc01": {
+  "com/android/tools/build#gradle-common-api/9.0.0": {
    "jar": "sha256-+8jpDCcM/KuctN5ulIGAhwQ1lxIB9IfANV1YnGSx+zY=",
-   "module": "sha256-McMpHjPJWoncIJLRsPA9AkZvO8HGo2rcqqA9ThmFAI0=",
-   "pom": "sha256-Gmo72Lkaj3tSipfuQBif6YriemVrdK2JXJL/NBf8E3k="
+   "module": "sha256-ZzgW+DgHWDC9IBGRW9+iopItKXuhy6Mfe8hVJBVyz98=",
+   "pom": "sha256-OWQ/zN8vcckpalfJo3ndEvEon9QiIVEPPCzU1+ZjQFw="
   },
-  "com/android/tools/build#gradle-settings-api/9.0.0-rc01": {
+  "com/android/tools/build#gradle-settings-api/9.0.0": {
    "jar": "sha256-exyycJc3ZW4h5Q0uG2Qlig8vHFxJcQxSGoPoyRY/K2M=",
-   "module": "sha256-qOFamBwFAGtqTuXvJHcML+iRkQtfu7DYGt+0sQB7tic=",
-   "pom": "sha256-sy2AsPenfHmvwAcCxEr0pdbCbSvt9+R8Ke1JKtMsR7c="
+   "module": "sha256-EVDVKXGfxqF9Kz36B0LRoWBoueduXMq0KLoRccCwBiQ=",
+   "pom": "sha256-h23+1h8TaUy5KENCqPmoH/zU4YyW1xYuIj6yAhXnmOE="
   },
-  "com/android/tools/build#gradle/9.0.0-rc01": {
-   "jar": "sha256-Lav1bw0EZFe8uX678znyDPaCXuj3reXeGdUUwrnlL8k=",
-   "module": "sha256-N05XIytY9e62eEUSJr8LFao0P2FptAGFiwLH0ea1dJk=",
-   "pom": "sha256-+tviU+7p6aTq2UzSlVyDxJkWWi52mA+wVtlUEwA/g+4="
+  "com/android/tools/build#gradle/9.0.0": {
+   "jar": "sha256-wRWi8PVRtXo+c3A7bTLhSAwYZMDkbRzxs+iYGLRMdmA=",
+   "module": "sha256-HESvNu3DecLVxM/eUTb6U7Ieniq7xr6jTQPfFTWYGnA=",
+   "pom": "sha256-JS7bK5F/WeOXWh69Ewa3pO4zkNyaw9zVQe3Fz6hU9eg="
   },
-  "com/android/tools/build#manifest-merger/32.0.0-rc01": {
+  "com/android/tools/build#manifest-merger/32.0.0": {
    "jar": "sha256-SltCtNL8NvLb+V42ZnKCHovO7PNP7PEaPXCpl5LhCFc=",
-   "module": "sha256-fmhF+TmH+j+kH41KQxGQqPgXwjr7eASOnU8Z/E7hAGI=",
-   "pom": "sha256-fYt6cBg29n99n8T8VRWKgwBj/LSg1EjNXQKioe19Y/Q="
+   "module": "sha256-hpiQjYxuQbYz2WU9bFRMYzv1isv3q+fTQijVc3UFBLU=",
+   "pom": "sha256-XmK/AK19R6Qwtbj6jb62lhRFShJ80TnBwpy8I8mXRsA="
   },
   "com/android/tools/build/jetifier#jetifier-core/1.0.0-beta10": {
    "jar": "sha256-Jqu0oTkn2QYhacUEyelP6A6a46T3tauIdasAdTapH14=",
@@ -879,26 +884,26 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/32.0.0-rc01": {
+  "com/android/tools/ddms#ddmlib/32.0.0": {
    "jar": "sha256-4geZnptgdNDdmWh8ibVlF1FKBi0xm8H+pCfdrodtd3M=",
-   "pom": "sha256-GDAWdPAcPHfHbhsrwyJmvOPJH/gkFXJEXR5LwJ+dTNE="
+   "pom": "sha256-AelCDdsqz870cI7BUbgl28nh87vEffeMVMydQ3wITM4="
   },
-  "com/android/tools/layoutlib#layoutlib-api/32.0.0-rc01": {
+  "com/android/tools/layoutlib#layoutlib-api/32.0.0": {
    "jar": "sha256-ANGPlRHACtvHhYAbTe+K9Sfb0Ee7Ksc9LXIO1cXFd+4=",
-   "pom": "sha256-d8vmIj5NzUnnIPUenqPhIkJJt0Ec8pywgaeDUvcerRc="
+   "pom": "sha256-2ZxAH7BMFxB5b04ySNTa9inibje5DMeGK2L5AdXOgSY="
   },
-  "com/android/tools/lint#lint-model/32.0.0-rc01": {
+  "com/android/tools/lint#lint-model/32.0.0": {
    "jar": "sha256-yKOu++qp4EavraE8ZX3InyhzzfYOLfowNP+eYWtqe04=",
-   "pom": "sha256-Aq2u5iQhr8wkpd1uQ+MEGwBuh4s+8C/ryN4xZQC2w2w="
+   "pom": "sha256-ZbYx69zp5J8/gpupt/b8sehFF0cqEsH5qQ0N6zCJA4w="
   },
-  "com/android/tools/lint#lint-typedef-remover/32.0.0-rc01": {
+  "com/android/tools/lint#lint-typedef-remover/32.0.0": {
    "jar": "sha256-BxDrpBOHtdn72q8GHlLLmlbkDN2loB2zfRSX/uAZqng=",
-   "pom": "sha256-QCO4qWUdHdFDXSfPH49vMvi3DsEBt1JemLUYLUp3ru0="
+   "pom": "sha256-W4dVRquZssWPh7UdHTuIjx/YPWpXMM5YxWKOPVq6e/Q="
   },
-  "com/android/tools/utp#gradle-work-action-api/32.0.0-rc01": {
+  "com/android/tools/utp#gradle-work-action-api/32.0.0": {
    "jar": "sha256-mMB+PxrI6v24XsOR6nqyvjGJ81h0UBDFMNty2DGGSBY=",
-   "module": "sha256-htrYcpvD9MPWUyNKjCd19qHl9OqydMAA3FbYWIpDwls=",
-   "pom": "sha256-TSZdlUVvHEPJzIXw/E76DbZkwzeNU+vLS54nBiRmbTM="
+   "module": "sha256-QsiYp86dBC8ZKWCakzvCVjihMw7ecj83t8lmXMfLY5o=",
+   "pom": "sha256-VPi+slm3xBt9b1L0chvs7GviS/9HhyGRZUHAfIg22VE="
   },
   "com/google/android/datatransport#transport-api/3.0.0": {
    "pom": "sha256-FTe+vUTaLrfjvnP8QlnhEW8qaKUwX0/iPGzqmm+E95E="
@@ -912,8 +917,11 @@
   "com/google/android/gms#play-services-ads-identifier/18.0.0": {
    "pom": "sha256-T7byzYsik6Sujlx1It7Qg4Dsj0/KYP5Fg4f1qvTUhGo="
   },
-  "com/google/android/gms#play-services-base/18.9.0": {
-   "pom": "sha256-kN6sY1Jw8CevRKo7zGQLL4k1FZ9oasvP/HbSIXU02C8="
+  "com/google/android/gms#play-services-base/18.10.0": {
+   "pom": "sha256-B5HgXIkz4o0IF9lO7vpDhofkcs3JV6sqRvTWwnurD9c="
+  },
+  "com/google/android/gms#play-services-basement/18.10.0": {
+   "pom": "sha256-0fnEt5kpT/d9buTv3mhR8mFLgaElvLSRlBaZ9cXymp4="
   },
   "com/google/android/gms#play-services-basement/18.9.0": {
    "pom": "sha256-YB7wRxZ8bCgLixkJQtnpSgRj6JGs2cbM9TLrKYpe/ls="
@@ -951,8 +959,8 @@
   "com/google/android/gms#play-services-tasks/18.2.0": {
    "pom": "sha256-a5nEioldFV5Yq87mbMIhRtuDq9XYTK9sj3oq6psbzSE="
   },
-  "com/google/android/gms#play-services-tasks/18.4.0": {
-   "pom": "sha256-XiYxNAyiqLhf5Kko/X8nKqE1J8dWVLISMsFHY8FPDrM="
+  "com/google/android/gms#play-services-tasks/18.4.1": {
+   "pom": "sha256-euxq7nrH8osqzq4L1xebn4cB0tISfNBRqTBFwsJl5Bs="
   },
   "com/google/android/gms#strict-version-matcher-plugin/1.2.4": {
    "jar": "sha256-3xtItno8X+pyZ+nlHSDeR1eBi26O1XZITHTJbqKVEgA=",
@@ -978,8 +986,8 @@
    "module": "sha256-Z19xdCWZ2MpuhuILly/DQ5dVpMYDEI2FUl8qrPrbIzc=",
    "pom": "sha256-eskt/D+7321oyAaO38R1BejHN/7liUZ4jPFBSMF/dtI="
   },
-  "com/google/firebase#firebase-bom/34.7.0": {
-   "pom": "sha256-Aw8pUeZMG2N3qTObnh5GZZxL0N1dAJaVd6Uu+2fHEgQ="
+  "com/google/firebase#firebase-bom/34.8.0": {
+   "pom": "sha256-V4KqpiTTZKsmjlaxn5XxuVfPFRZ08YFzJ3usrIvVR0c="
   },
   "com/google/firebase#firebase-common/22.0.1": {
    "pom": "sha256-4JqExTq5XWxymg0hSGzzm9vPCApUyrsZyKP8qYM6J7A="
@@ -1003,8 +1011,8 @@
    "module": "sha256-Vx/qTssBMKrx7Fxw7OTFGkI8w3WIIig0z6DpExMBjdY=",
    "pom": "sha256-bffzlGPH47rIU6TDnrajmc8gTeGDM7VEk741v2ygvmI="
   },
-  "com/google/firebase#firebase-crashlytics/20.0.3": {
-   "pom": "sha256-SA7EdgSX4fqrcowyJ0JrgvciHWq+iFHSbmrYJ4odGs0="
+  "com/google/firebase#firebase-crashlytics/20.0.4": {
+   "pom": "sha256-s7L7Z9RRaILYa6FOPcWGJCaqabvpeeZm+ettecANoNc="
   },
   "com/google/firebase#firebase-encoders-json/17.1.0": {
    "pom": "sha256-yCPL7XoOdb8w/tu6Qv8cDIdS49wW7cz30PLl1stpx6g="
@@ -1027,8 +1035,8 @@
   "com/google/firebase#firebase-measurement-connector/20.0.1": {
    "pom": "sha256-exiY9N12nBHKu6lwJUbWiAEV6B191v8ra+JI7hVtyLw="
   },
-  "com/google/firebase#firebase-sessions/3.0.3": {
-   "pom": "sha256-ibE1Yb2kNUfvYuZTC9vDlYlQvvzFZ1txoPfhB2j27c4="
+  "com/google/firebase#firebase-sessions/3.0.4": {
+   "pom": "sha256-8s7bpwNQYL1pARG8kdwpvHpUnZ/Z55oEa5ZQ5N0f+MQ="
   },
   "com/google/firebase/crashlytics#com.google.firebase.crashlytics.gradle.plugin/3.0.6": {
    "pom": "sha256-TcBqs+b+SzIGnYHDWGN3AFOKK8f6Z45TDpNS3VqCkB4="
@@ -1106,13 +1114,13 @@
   "nl/littlerobots/version-catalog-update#nl.littlerobots.version-catalog-update.gradle.plugin/1.0.1": {
    "pom": "sha256-BBNTyo5k8a+g5bFPXj+6PWRwIoFPPnomKwrgReqv2EA="
   },
-  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.4.1": {
-   "jar": "sha256-JolZk48cG8O1VeIihdIEVdoPOrCAaEuSfBvK5VTZFNM=",
-   "module": "sha256-QfjCNSMXc2dWDubRXMC9a8GqRP6x2BjXihzt2+IMC40=",
-   "pom": "sha256-G9F/hR9bve0OCz16YZzBdxKrmEXqpFu8ypBxX86jEF8="
+  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/6.4.2": {
+   "jar": "sha256-MwhkX0Z7Jm5YhMJkUIIktnKejtwWbm1DX1tibBTg/Rk=",
+   "module": "sha256-kxqze7wDwJHt/8RtlqYLXk+isLTV2UWLkscm4FpR0NM=",
+   "pom": "sha256-VGkK7nfKVycLvqXnhrnTPiOvYIzuIVuIDvcq45v5aU8="
   },
-  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/6.4.1": {
-   "pom": "sha256-9FhdUWKX7VtEyA0nq82/XKA0aCx1B4E+8UAHLhDYts4="
+  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/6.4.2": {
+   "pom": "sha256-Xi2xvrvUHGTWc1VEsphssmofxmiX0ZCXnJC1C4fIXfo="
   },
   "org/gradle/toolchains#foojay-resolver/1.0.0": {
    "jar": "sha256-eLhqR9/fdpfJvRXaeJg/2A2nJH1uAvwQa98H4DiLYKg=",
@@ -1129,133 +1137,133 @@
   "org/jetbrains/compose#org.jetbrains.compose.gradle.plugin/1.11.0-alpha01": {
    "pom": "sha256-RSoZkV86EWHuFuwIgnYnulH4/5+Qo+j5iwf6mP7uxb8="
   },
-  "org/jetbrains/kotlin#abi-tools-api/2.2.20": {
-   "jar": "sha256-8chm6sXcCI8/0IEQCENAm/TxYSu7mY+6ofaFMlyuDVU=",
-   "pom": "sha256-HOL7NczYP8vJCuXFmN/bsilS0IVHgElEpbIfLEbKwL0="
+  "org/jetbrains/kotlin#abi-tools-api/2.2.21": {
+   "jar": "sha256-I5kB8xfBibS0zIvF6WaUPcGeOSWVOeZouqXX7xjrkWo=",
+   "pom": "sha256-kkkKzKD0UFgdVs4FeWHY/6mDVYfmn2bpbQpxdbrOzYU="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.20": {
-   "module": "sha256-n+aVWzf+KQtlFiXPnGgea6IKjxLEZYzOUCblk1BaMSk=",
-   "pom": "sha256-P6gmRiy9hG0YAgLyLFGTQYy5zan2lcmUEjWpsbXBQdk="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.21": {
+   "module": "sha256-SVZZs54wVUHstxLmm2IuE+OK2SQPmoJ8oFhDS9mfIR0=",
+   "pom": "sha256-JQzsmn5XTCwRF+7PBCHjIAHqDzSwqQHH+k6tb+jd7aQ="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.20/gradle813": {
-   "jar": "sha256-OmlZW2x1+/ktMgFodFxpj/cRS4YHhBBQ1ISYgjAG6HE="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.21/gradle813": {
+   "jar": "sha256-J9z0rqpbu2TYYb0p7WDUgvD/2WJEyB4kJrnaxef9xj8="
   },
-  "org/jetbrains/kotlin#kotlin-assignment/2.2.20": {
-   "module": "sha256-xbfmG95gHQM75qCyXhkxfc9u434wVC/XRsRr/3gBj1o=",
-   "pom": "sha256-fh3mglHYFXQXuKIXn2YlW8m5zzFTPdkDukFVZlwwXGs="
+  "org/jetbrains/kotlin#kotlin-assignment/2.2.21": {
+   "module": "sha256-GNfXYm3tHJiZC9JhNVjUmrJfY7eGx360iKmdirZaxhM=",
+   "pom": "sha256-rzH4fPfA2i55da7DPjYB0T/HeWaE0VVTaX3uJJtt7tQ="
   },
-  "org/jetbrains/kotlin#kotlin-assignment/2.2.20/gradle813": {
-   "jar": "sha256-MYCcvl5312WyQRFT6huuR2cQQGoXfjmhC/ZKYSOgRfI="
+  "org/jetbrains/kotlin#kotlin-assignment/2.2.21/gradle813": {
+   "jar": "sha256-hxwwVHmuFrFE1AwgTr3/AZEwBejpjasXs2XFRaJZ9R0="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.2.20": {
-   "jar": "sha256-+2VKT1vFY2h1kXMSnfSRB60J3FtBcrAXda+z+nJXndU=",
-   "pom": "sha256-tdU2T1fSH/FBgiBei2lf1oZNnYqleApu3EIJWEBHwRU="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.2.21": {
+   "jar": "sha256-jf37K49n/NzEzuPvkKJa9GfKKVhTsOoBnQAQrOvW8Yo=",
+   "pom": "sha256-yL9i9tym159DbECxrwnbQvRuv0vNcrMHnfjHJbXAY1g="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.2.20": {
-   "jar": "sha256-/ZlHs6F2Iahvq9lTr4fzS9K7f4sm2uksHte+dHL0TDs=",
-   "pom": "sha256-AtR9SHfsMktJbZMTMkXNTTSLZSMDzyfvpj44ry+zzyo="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.2.21": {
+   "jar": "sha256-MWRcpSI5siHr0GCgD/+NhRb/3Ii72fTkzX3bQacGjHA=",
+   "pom": "sha256-Y/3PHe0qtFrXfASZefqkTxkPe7jurE+B+Yd+nfqf2fk="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.2.20": {
-   "jar": "sha256-+vloNPogBNeL2ORCD1go3j1CckJ9ZHR5gCTqbpz4XN0=",
-   "pom": "sha256-kbsVJI9OqUS2Mw8xA/HrVF0TvditSuxDe3R6WG57F6k="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.2.21": {
+   "jar": "sha256-o6Qi4GvNNaMqeY0ZHvbrs16ms5w1U+lB05wB5jH8XHc=",
+   "pom": "sha256-HxA9i94I3dYUvZg6vfy3lJE5xgasYM2KaJQf0Pse4SQ="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.2.20": {
-   "jar": "sha256-cO983NwwEHe5s7ohqp6cVadq+z/73+9KtWKmd9GN+kw=",
-   "pom": "sha256-ihNtDxPrmDpr40/x4WPJznmFXkuiF09Fy0KqpnVT91Q="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.2.21": {
+   "jar": "sha256-POLKPF17x8h8QUmsLFk9IaeR1ndiKa4SPbZFowF96BQ=",
+   "pom": "sha256-T2/dvBDZshZ4meNPoRP8mtdcxNbOWKuE+WFLY8BfjaM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.2.20": {
-   "jar": "sha256-T8MqG+ZFynQE4hskRSCI+T6OmT6v/Sbza9Ndv3XGB1I=",
-   "pom": "sha256-sbbgEXktfKkv7K+/+sSlCPdvA5yfeuijI9GJKIgl9P4="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.2.21": {
+   "jar": "sha256-NZTEDHAF0ESVL4D3BBcrtv0YRCQQJRlPsWvubUXaLls=",
+   "pom": "sha256-VErpKrN3QI/B7TBOxBou7EKT4PLhObPS9v0nIF8UY38="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.20": {
-   "jar": "sha256-dgfuXHoMpT+lku58VA7oCJYqe62P7p7Xj+Z0hBRj2V0=",
-   "module": "sha256-T8vx/H5Uzr/pC5peD7RpYv7Vwi03I52iNfXi37xtUog=",
-   "pom": "sha256-C5E9oNIYhCAmOpBLtApkD9s1pTWnLwWC/llkHjoMSi4="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.21": {
+   "jar": "sha256-t7/Qf18eCkSvYS60hHTfYyjuD286anNkLORz8wZF4aU=",
+   "module": "sha256-HnS0hvlEq54Rb5pKriDFL8L5rFI6VS25fdZYFID+lAs=",
+   "pom": "sha256-m9RXg5guF17un6rUX1/3QVyWrrau8ufPjjUIr7Y51hc="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.20/gradle813": {
-   "jar": "sha256-dgfuXHoMpT+lku58VA7oCJYqe62P7p7Xj+Z0hBRj2V0="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.21/gradle813": {
+   "jar": "sha256-t7/Qf18eCkSvYS60hHTfYyjuD286anNkLORz8wZF4aU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.2.20": {
-   "jar": "sha256-dtFu5ZzeHmpwVWtdQEhu+fEcFkOodJPBnE3zMWU4N9k=",
-   "pom": "sha256-xRuhScfyk1nSWk7RIS4otpNOGkdW9VLAAHvxFE0onB0="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.2.21": {
+   "jar": "sha256-S0vndO+5WFrw/aGA0zkD2CcuSX33uBuwkfqTOezaRb0=",
+   "pom": "sha256-uhvOJI5HRY7tRmheuiEreT/7fTfkKd/2cKIT3dEC0MA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.2.20": {
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.2.21": {
    "jar": "sha256-7JacXwsJn4I4RiMiOPm9ZPPTdB5i6pBQrS5DL6150KA=",
-   "module": "sha256-/IW7KUlsw/X5DHjHonejkw7xFg8IQ/iu1ke3TGejtJQ=",
-   "pom": "sha256-NkQjJURfF7rCH1OGu0k4+D53K4NOWGBT1BRbGnXZ4oU="
+   "module": "sha256-kVGuIjeH8cILcLJKEXeJtNFNDMSE5GJzLLIwp5f3W88=",
+   "pom": "sha256-KKWiq7pbWCk+JKngbmqskmJr4YLGXfyLLbaUlE5wraU="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.2.20": {
-   "jar": "sha256-U6MhUoJjIGAYUgSaC291OMqLtX/QnYeszRGLxo1D+OQ=",
-   "module": "sha256-EZdKVPSOCCXpdxML9u9qyZp/216yr53iZa9iTHY2g+U=",
-   "pom": "sha256-3uDjB7pub1GQPH5DPehSZ10eMOfyLPJGWxglVSZR7fs="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.2.21": {
+   "jar": "sha256-kI5uXIkLtJ28kmbczyi9sMJYxIZHA5rtcC/p1YZkAYY=",
+   "module": "sha256-/kRucdWLn1verY7wW2i0mGFzF+G5LUe5qztnTWTydmQ=",
+   "pom": "sha256-IIRTo2pr5JsHGhwQ6bRAQQZjbJO65b8wxtrFdMQM9bE="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.20": {
-   "module": "sha256-3CS/pH4EQigykOIfBpoFYUHR8IjWy57Kouqs4bR7a4w=",
-   "pom": "sha256-ucP9Lr1UhNYMX+DbeqEIeDA+7d/JP5Qvc1wHupmBh8w="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.21": {
+   "module": "sha256-TiOAKj1TACSsRlrNJkh9ajpwLugEzWEzScUQjeq/S6I=",
+   "pom": "sha256-5bWdPJpGu38Pe0nPyI1pjaVBpL0JClwX2aAKtHIQc4w="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.20/gradle813": {
-   "jar": "sha256-XTJbXCxdS8i/RBRdJOtNS+sGDRPRHr5IiYk27VzRVk4="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.21/gradle813": {
+   "jar": "sha256-t6UoZcal4WDSz2Hk1CPORKaiDeCmsj0DQEttAaKBFzc="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.2.20": {
-   "module": "sha256-P7tFda43xKd2rrhtj/k8aqEbDPLadXScUyDiWFCwIp4=",
-   "pom": "sha256-PG1GnpFfuzCWrEy4wvRsedAnw8WQ5lihBoihVx61eNg="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.2.21": {
+   "module": "sha256-3E/A81pVMqU6Qy7k/iJDEyVIVV8nX2PuaZDVAzP4zio=",
+   "pom": "sha256-JfRGZjOd7uAQanbqXvzPqzSvz9uWCnZy+4h/cboNqL0="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.2.20": {
-   "jar": "sha256-OYK+RbEpMOIYGbWJ2zcHyOhM4le/Ks5/xi/I3zaPWz4=",
-   "pom": "sha256-CzAJtJQmv6F3qtlLSBCbjKVMck6i5sUGgmo6lc9ZEOE="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.2.21": {
+   "jar": "sha256-WLxFHOYu1r79B3rBB+pfEzRD503XjPOkpI+GjmGDfos=",
+   "pom": "sha256-yJkqd6ltK5+NgTdMQL1x0y4h2f8c23mdFdSXGLEqEuE="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.2.20": {
-   "jar": "sha256-UBd3SirqQf+HEhNxFs1NgAP+mroSAMEG5lcw/rW7dEI=",
-   "pom": "sha256-U+++4FpxIhiQYPXuXspodjnOr+KfXlmW3phiopxnJyU="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.2.21": {
+   "jar": "sha256-50sUQG2uCgI4gYfGLBcxGDun0NjmBnVoLeURqQr6bFY=",
+   "pom": "sha256-1SJqfIYGn6mnIavJeuTaFaQO0WicirVQXhoa0tsg3F8="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.2.20": {
-   "module": "sha256-c7Eee8xPZZeWcN8Vx1aADHOiHaH9EJL56sWfON+cVjE=",
-   "pom": "sha256-LhNnvGXeGLQPpn2H9+JGXj4dYUviuLCdOQZRZ8JwK+M="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.2.21": {
+   "module": "sha256-2iXbk8+OvwbGM1L4PnIK14e8cD/Q54DxGRjQii7JgE4=",
+   "pom": "sha256-IU7uupPxsDquZnoJfbq/6z2XRel5zU0LJGLzj+vHd2Q="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.2.20/gradle813": {
-   "jar": "sha256-YZ6b4NCK9+W0TRIkJQ0jXiLvimiKzISPO4kC+mZAQws="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.2.21/gradle813": {
+   "jar": "sha256-tHyUm4u4DOaAcj+Lw8hw8ifDZHel6wLCtz1hEY1GMKY="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.2.20": {
-   "jar": "sha256-iDbM/9NYX63amQEkSyDUKQHS881YEFjYQ04v+rzzo+c=",
-   "module": "sha256-yRj1IU0CGnLjdn8nVul9EDpSbgTxQj2jZj79+1hH25U=",
-   "pom": "sha256-SosIbmQxvPYjY39Ssv8ZLhrbkTg4dC5cDupwqN7kKcQ="
+  "org/jetbrains/kotlin#kotlin-stdlib/2.2.21": {
+   "jar": "sha256-ZVij0jPaVqIJNLMhWfnbX4btWBbvCY94osIj3Gq7ed0=",
+   "module": "sha256-v7xlfd06jjfkyK1BeWjV6wsLFxyfzkj5YsKtMu5DTCE=",
+   "pom": "sha256-zzH5IxlsY67ezQpXwkJpvTcCpOR8C/C9ZLWtpd5SInI="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.2.20": {
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.2.21": {
    "jar": "sha256-dAFOxPPveM59p+Pmlk8sUmoxIdXFj++MopeeXzRFgvQ=",
-   "pom": "sha256-jvep2QYs59w/xlVxXdAoqZRLeElhPgEYR8XWs7mSgXE="
+   "pom": "sha256-3TPmGTLBut893oXyBPY0yABL6WQnw6HKiGbMAR1xHfo="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.2.20": {
-   "jar": "sha256-1DGva+puLcmInE/iawc84VfxEchgj+laGL/gi4F8/3Q=",
-   "pom": "sha256-xqXQGEjNBAz8j3uuYjLXktcFwpOi2nJmrmJszbNdagM="
+  "org/jetbrains/kotlin#kotlin-util-io/2.2.21": {
+   "jar": "sha256-JmqkAmoQb1n878PxUXaIcK+RzvFeQBH6wKofH1Z9SfQ=",
+   "pom": "sha256-67UM9Bx0RJdvAsL5FbQXMlcsXzmUplgciOZN4LmY970="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.2.20": {
-   "jar": "sha256-vuSQHKU6WiHA22RZAdKwcK/2gkAkF91XiODjWTZFcTs=",
-   "pom": "sha256-vtAGUSIGX65328DEb/xBRqaFy7GLijApq9XaO/qhECc="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.2.21": {
+   "jar": "sha256-AiuVo9/tlJ18LkeCC82YNu4Fe3IVE/dzNh5DM/bHb4w=",
+   "pom": "sha256-87Mj0f6eM9x+nF7XfzBSg//WN4FdiMUHlFQRvXqiow8="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.2.20": {
-   "jar": "sha256-7XyAlrK75HetF8MXjeuoyDr1MourNr/iEJEL1bQZI0w=",
-   "pom": "sha256-2mwiR3qvQt2hbYWa2unj7Yq8khzLp/9RYTTMi9NZqpI="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.2.21": {
+   "jar": "sha256-VUAKkX5rmEphl+rni1tS7b3yzW4KfDhD95VEgbr7JD8=",
+   "pom": "sha256-o1Lf02Uns67w98DsZJDeydX8m+xPM02ETK6U+BdD3zA="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.2.21": {
-   "pom": "sha256-RcLQ1vH2Kx9ySQBpPUimj1i+PXNgLin5FnSJ0jMqX7Y="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-p0/yoS/KLjABAqN1+7/O9sT75OaoBfyxZCxyZiIt5gw="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.2.21": {
-   "pom": "sha256-XDvebn8dwPpE4UyFobpqA6r/hsq7GXAIMPTS3R3hPcQ="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-OYslnvMz5SM3KD2H7dXbTQCIFn2wuSrlTDQDPvCz9EQ="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.2.21": {
-   "pom": "sha256-f2ItYFLQSWVWAJEDqH2Mv0cUi1KxsNVtpAAdNsZWnLI="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-yy1OmvboiNZBmX+y6C5lsTJKVEFs7SUkVHOMyEWQJiI="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.2.21": {
-   "pom": "sha256-wGEV53J1KoOmqeiTwG1LF5GgoQSzeRc8Gq7oy/qGoks="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-hzapUJpA1i8UX2ldKn/iaJDvlp9ZDA6cij+fJUB+5L8="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.2.21": {
-   "pom": "sha256-IbiEY9vbjvJtu7xXhT+trV1PACJpwwUGST98mrBXOsk="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-Xgzu2MQeJauGlL687hvgHzjoUvm9icj+wIr2KxeYrcQ="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.2.21": {
-   "pom": "sha256-EGT0bjkEU9o+jkmF3thHyHvFPZ24WWzt1SvFCaMDg/k="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-0RYai+cbs9BiOIoziRbh/HVhb2zt7IMe9OSiEz0V6AA="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.2.21": {
-   "pom": "sha256-u40UTr2DH+9CbaYqQ3KOfFtkmPuZGzcYPpm+6+CcjVM="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-D4kuZMhgv9gY9apJNNIx8h6qlgCqU6tXNlpfZDdtsB0="
   },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
    "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
@@ -1394,6 +1402,24 @@
    "module": "sha256-C+NP0WFkuTMQCcBF1VlfBIqDqmT6LRg5/GBCxjMnOUA=",
    "pom": "sha256-k8I6G7hTuF3avBu5Vc8bd+utprVbBboXoU7srSWS8iM="
   },
+  "co/touchlab#kermit-core-jvm/2.0.6": {
+   "jar": "sha256-ENEYDSOdAjmS42MiGeIg30nIHPSoLZ1cH3nO7mw2IAA=",
+   "module": "sha256-S+WcN89ydlJRfQZ8cIfDkVtXFblgNN5+0yxqzblNRjQ=",
+   "pom": "sha256-OqMelH2w/vj0Nl8z/k5cmC2UTeOtRROTemqTT5V1Wjo="
+  },
+  "co/touchlab#kermit-core/2.0.6": {
+   "module": "sha256-ivUNmCR5lnQgbBM798uFC3OL62p9W0DwQRGwoNXoBn8=",
+   "pom": "sha256-gvYTBFN7wpIS5azS0QTKubhW7at/lzsx32xzd8Ie6Tc="
+  },
+  "co/touchlab#kermit-jvm/2.0.6": {
+   "jar": "sha256-pljxA+Y6+bo89tG3Bqd7fALHgKYndcSZKY53Q0/nXm4=",
+   "module": "sha256-lS/+OIsQom+MwDyPAJUCa/uXLqX0Er+KxCf0742QAwA=",
+   "pom": "sha256-ZcOvhNMGARu3xYkend/WG7q+lzj47U7Kk0q0vm3rUws="
+  },
+  "co/touchlab#kermit/2.0.6": {
+   "module": "sha256-5hN9mIa3MrOV7VIRPkiTD0mR3abZ+xyyYfv6iUxmcgM=",
+   "pom": "sha256-E4q8RNDpq8eOn7yiYsqG0f8xFuvGPSnfpqmQZneXXIM="
+  },
   "co/touchlab#stately-common-jvm/2.1.0": {
    "jar": "sha256-rc7T7i/7YwnVIhFAiuq0tJNKykh7+DeEttVmldDM/vk=",
    "module": "sha256-YJS2xMuXA5JCw/EIMH79GzPs820C0K+0fFrOkrSzw9k=",
@@ -1759,13 +1785,33 @@
    "module": "sha256-X8dNSe1IImBLtiMbgqZoSnycSi5TAsB5SFbcnqL/4PA=",
    "pom": "sha256-WjUR8QbYW0UjQSY4346LURnS6EQCbRG1hzpqlenq8xA="
   },
-  "com/microsoft/signalr#signalr/9.0.10": {
-   "jar": "sha256-kkVkxP8MI/bw2leZNHmwq/bjujEaG/HzNFoMakDTvyU=",
-   "pom": "sha256-bMFxvuCsLw7QVl04mHZeTS6PJApn2/u/4CmedZbe2nI="
+  "com/microsoft/signalr#signalr/9.0.12": {
+   "jar": "sha256-x2zjGFYZFtEjI1YVA1e4WstHVp6x5h5TKJvS23DRnXk=",
+   "pom": "sha256-KI/Javl2BYggaBwemixC2LJrKAyBYnmlvteZHKn5RU4="
+  },
+  "com/microsoft/signalr/messagepack#signalr-messagepack/9.0.12": {
+   "jar": "sha256-Rd2bi+eqTAWhZwQ1g0uKY5SoAhqMJKLI0QwKm+A+CaY=",
+   "pom": "sha256-NDtcNPk2hyuC5QaGI6LlCAfV5Mf0m7r0GgtELq+21/s="
+  },
+  "com/mohamedrejeb/ksoup#ksoup-entities-jvm/0.6.0": {
+   "jar": "sha256-bEHrQuT33Se3po8jS3TqgCAn6d21I9sJN2kCuiMlkYU=",
+   "module": "sha256-TKJyZ2bUpviqh4mcp9TlnEIVp5QOxfEIL5o6rol3keg=",
+   "pom": "sha256-32EDl6ChWEJq5EVnJocCXUvblFh47ZiSQ00BX4QSO40="
   },
-  "com/microsoft/signalr/messagepack#signalr-messagepack/9.0.10": {
-   "jar": "sha256-K7L53PmXvS2Try+8gNA9F/lX5GdlHLJii86yoglCWuE=",
-   "pom": "sha256-vbA460i3k0xA4H8xIwYT8JlbA8wz4uYCzcmWqU3/H6A="
+  "com/mohamedrejeb/ksoup#ksoup-entities/0.6.0": {
+   "jar": "sha256-C4rc6EHn1cidJ4b3zcFu+NxI6vBmaSWotlnOmrL3gik=",
+   "module": "sha256-cOXzy8RNmGTeRKMBKijp8vBkxUEqzs1Pb27ss04Jnbk=",
+   "pom": "sha256-ORSqQfZQGs1fimkyxbU/gPZbpfMN2uk97Kan2kltreE="
+  },
+  "com/mohamedrejeb/ksoup#ksoup-html-jvm/0.6.0": {
+   "jar": "sha256-OW1SyD0RcIY09KPPhI3hlNeg4sq45BBqWTJa+FFGgbY=",
+   "module": "sha256-IuSevSeiCSxKJdacjuJW5KH1ZlV8TRvSd276Q8WNidw=",
+   "pom": "sha256-Kvf74NY5UybQAkKjSgAmqNmFIva8rZw/W6nxHbmaV7M="
+  },
+  "com/mohamedrejeb/ksoup#ksoup-html/0.6.0": {
+   "jar": "sha256-QP2fa0Y8xXfuxS/zODqBNPo1yCm2jv5jmTquRKjOV3g=",
+   "module": "sha256-S5ItYMksioRv42MwIyB6YduRoVHvygLw911IbDpntd0=",
+   "pom": "sha256-nxI3fN/bJOwKG0o44KC2TrnDfquSFIZuZGRh4DMkGIg="
   },
   "com/nulab-inc#zxcvbn/1.9.0": {
    "jar": "sha256-OO+uurCRROsfTUyf9lDnnfh1qNbEU5wQWweaYGu32zQ=",
@@ -1816,11 +1862,6 @@
    "module": "sha256-PyzA7BirvlOJ75mNXDGEGFoi9ydXCeVMW8H9SVZbzWI=",
    "pom": "sha256-dz+x8d3Vv5es1v6shIybmaE8G/GJgQCfofnqr5jnJ9A="
   },
-  "com/squareup/okhttp3#okhttp-jvm/5.2.1": {
-   "jar": "sha256-ljLAhWfbshxWmxPXkxB4NMhYDUTk7qdLLq4HIvBQYXk=",
-   "module": "sha256-8e8XsK+kmxL9a2mQGYZLHa6doEaKeRwervwlnSunhaY=",
-   "pom": "sha256-pqjW6KSkFlTifoZbuONbCthMZ7goSaoBZJLrUHughwo="
-  },
   "com/squareup/okhttp3#okhttp-jvm/5.3.2": {
    "jar": "sha256-x3H0gHW3Y/bDIgVeIRKalLfeTB+vP49YrOMgsMlRejA=",
    "module": "sha256-ORMM9gZSgNkN4ugnNQwxcLtV6y9INcK0QW87g7Hxq4U=",
@@ -1831,10 +1872,6 @@
    "module": "sha256-YH4iD/ghW5Kdgpu/VPMyiU8UWbTXlZea6vy8wc6lTPM=",
    "pom": "sha256-fHNwQKlBlSLnxQzAJ0FqcP58dinlKyGZNa3mtBGcfTg="
   },
-  "com/squareup/okhttp3#okhttp/5.2.1": {
-   "module": "sha256-12irSHFBRVCBDjvmS38vDPJVofye59SJc9VU8irLY4M=",
-   "pom": "sha256-4kGTtJ/Cuen8UOAo/iNBkpjg7NKTkP1YU2pFbnPS8JI="
-  },
   "com/squareup/okhttp3#okhttp/5.3.2": {
    "module": "sha256-C3d0IDpza10i/EW1IuySe74skEh91YZbZOV+AGBeRxE=",
    "pom": "sha256-+Uc3LE3YSPdSrvaDfRUXRhxETB1Dr1rrFebyvXN7sHI="
@@ -1843,11 +1880,6 @@
    "module": "sha256-mJRUqUrvvClwMoiPE1rNoUqf+0aWDn2EYDkl0mkkHuc=",
    "pom": "sha256-B45C9oykYT/yWX+8VUHFzleM3MSIOdqJ2nynYFGL+3k="
   },
-  "com/squareup/okio#okio-jvm/3.16.2": {
-   "jar": "sha256-oKnxq/uQwKN7nIR86jn/8m0V85JT9RdWMs25SMljGNA=",
-   "module": "sha256-SclI9LQJ+Ep07eLykFd0BU4r3Jt02f/JP/nni0ARp5Y=",
-   "pom": "sha256-1HKg9+Imj/FtQBKxL5pPC0OuYIUazc33aAzxf6kIb00="
-  },
   "com/squareup/okio#okio-jvm/3.16.4": {
    "jar": "sha256-IZa5k800272Rnn4B9XpHgbWL7oD4YQYWPih8IDQ6lqc=",
    "module": "sha256-kAjVopVKBoxoSCdPbuvf9IsUpw28aT0zAuCMVwzKAy8=",
@@ -1862,10 +1894,6 @@
    "module": "sha256-EWgmBmzrTTM2p05xcqM3UWF+w0S8UKNPmbDSSVmko50=",
    "pom": "sha256-LXN4VBFATurDLwRzouB6sVFrmFCpKAzGGgi0eXkMzPg="
   },
-  "com/squareup/okio#okio/3.16.2": {
-   "module": "sha256-dAj9srGIjjHzxmxcE6xzNPO0ERfCbtVUNgGirYTG4yk=",
-   "pom": "sha256-tQbj1Rl248AvkSafkIyjBVgGrk28ek3dEGbmUDYABcA="
-  },
   "com/squareup/okio#okio/3.16.4": {
    "jar": "sha256-yZZPOUxM0yt5vzOK+/ovIpciHu4IMReHBhzqVfh91g4=",
    "module": "sha256-yEQahybbGk+dTzngaOu0LfalnWR+MqnGHBW1OQ7VklI=",
@@ -1932,9 +1960,33 @@
    "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
    "pom": "sha256-yRq1qlcNhvb9B8wVjsa8LFAIBAKXLukXn+JBAHOfuyA="
   },
-  "de/charlex/compose/material3#material3-html-text/2.0.0-beta01": {
-   "module": "sha256-AHJ9c/0Rt0Cw5r/MG3eU0c8qpItj0EuQVoGE9pcZ3Po=",
-   "pom": "sha256-TDl9TEHgjfQkJuXA9BMDn5etQ4UfgBZyP8Rjnecj944="
+  "de/charlex/compose#html-text-common-jvm/3.0.0-beta02": {
+   "jar": "sha256-Zqe5ujQPjGRm5W94dtQn+y7KCfxzQq8fUolCKiQlnV0=",
+   "module": "sha256-fJ1m+dUnauvsdx0dEfRM4ib+HIoe28m1Z8nvYovhoz4=",
+   "pom": "sha256-Yu3mqV2UIIS2+zk2yvYHoIQtcrAiDm1Chp2UqsliqcY="
+  },
+  "de/charlex/compose#html-text-common/3.0.0-beta02": {
+   "jar": "sha256-eAMkmjfZV4M7Pk1aqMUEAdfv0e2XI9TpHzJOyLM5wTU=",
+   "module": "sha256-vRvzNj4KGlBVHTGdub1KSkbl/BWDVr+6eGj4HjKF1LY=",
+   "pom": "sha256-IGZk4H/X2dvPgBoshT0U1cHUd+InTqNE4zz2gY1gNyg="
+  },
+  "de/charlex/compose#html-text-material3-android/3.0.0-beta02": {
+   "module": "sha256-C5H9tJKalD6dVtkLz2mfYtrbraFtSw8bgYs7IKOdIpI=",
+   "pom": "sha256-s+ixflNAQyFKanfWNHpSoOIAPbnqEf+zc5216q7eCWQ="
+  },
+  "de/charlex/compose#html-text-material3-jvm/3.0.0-beta02": {
+   "jar": "sha256-32w4u52k9zZ2H0vSXFjx4yFj7DEWG9VN1WbHy6xZl2Y=",
+   "module": "sha256-G7iPaKdGchIHmtYLvRsPi70A9n6U/fNDLWNlwVCHJuE=",
+   "pom": "sha256-WclWjL/24/5UGy8SwPTy/AZGdifD87N3LYt7AGGlJT4="
+  },
+  "de/charlex/compose#html-text-material3/3.0.0-beta02": {
+   "jar": "sha256-kkOzrObsYZc2xeJLV+C7odp7it9LGTenFZS4GtI7o8E=",
+   "module": "sha256-w5Bc2D9DaKlKpdHOYnMFx0s3RTVU8ozIdMVQqKOwkEw=",
+   "pom": "sha256-KH3REkMRFm68CberfiRcLV+DbD9Nif+EgsVL5sn9thc="
+  },
+  "de/jangassen#jfa/1.2.0": {
+   "jar": "sha256-8cwY8VldRBroOc2hRlwIsefbRrcsHX87NzIK4WQexys=",
+   "pom": "sha256-tNgod+BwsV0dTmdrQV9qVCnw4i3U75gX2F5MWcU7yr8="
   },
   "dev/drewhamilton/poko#poko-annotations-jvm/0.18.7": {
    "jar": "sha256-5U2qgc0DiSljOuxZYGAi4eqjQyo8pnNJS78a5V5CI00=",
@@ -2144,6 +2196,30 @@
    "module": "sha256-4CIocRU3cyeBEx4o2ej7ixD2GWoFDEFv8gtWdlJMows=",
    "pom": "sha256-U8IQKP+BBqdUQbw8bdnlefd9qCRaOhcqNrwdPIpJxR4="
   },
+  "io/github/kdroidfilter#platformtools.core-jvm/0.7.4": {
+   "jar": "sha256-2YH0dLp7Lk9ymfCt8cfQVF1Tx/BxbqXh2uFTqQPuWBc=",
+   "module": "sha256-535ga1GLa78jQxCAOnWJEaXpFbFScK36cQOklaO52mw=",
+   "pom": "sha256-MID9+r/i4uOuh2rvK7EUJgbi3KDZRaYKD2uT0fengU0="
+  },
+  "io/github/kdroidfilter#platformtools.core/0.7.4": {
+   "jar": "sha256-reaoCgAWiypY8gdevCv+myB3p4MqZbg7zJjnmcLz+68=",
+   "module": "sha256-BnBl7qWfisbpZ4lo6j23VKVCxmzo7apZntzt0eF93tk=",
+   "pom": "sha256-y8E9aNefSYMhD6IO0a8N+oN5fi/2NeAdSsXrBfdxggI="
+  },
+  "io/github/kdroidfilter#platformtools.darkmodedetector-android/0.7.4": {
+   "module": "sha256-PYsEmqIVEeE6SMnWVGfsFA2jUTcRsGxDvakvvZyxDsM=",
+   "pom": "sha256-datgFR8mLKmjU1Yz6mjJqs5RHfDDN1gowa5vVq2T2+o="
+  },
+  "io/github/kdroidfilter#platformtools.darkmodedetector-jvm/0.7.4": {
+   "jar": "sha256-/WdSnjPkl4gk5iJnGhQmjE0DBuhyPK9RDRthCrIMKL0=",
+   "module": "sha256-etlKVaCqBCAr/kgvPzLIeD0JeGiMy9nW2MlRbZmU3Ys=",
+   "pom": "sha256-kL9Yav1NwcHY7JCyvistIN/vgjr3jNJPsUUlDSf+JwI="
+  },
+  "io/github/kdroidfilter#platformtools.darkmodedetector/0.7.4": {
+   "jar": "sha256-6i6ulpvE6GnjYZsLdYPzrBvnvMxlJy8USCDz7a/vHKQ=",
+   "module": "sha256-V0DaihknTzoCHcPNoA+00QcE6rgYNXRYLEwjm93jtqA=",
+   "pom": "sha256-RNC/OoWrEQ9+p1E+Qj2nOCF3zSXfF4rTFmuEHWY2GRk="
+  },
   "io/github/osipxd#encrypted-datastore-bom/1.1.1-beta03": {
    "module": "sha256-GBor/eTN+9+f93hUMI+MTRb8AdlXlmZGt9C3uIUV27A=",
    "pom": "sha256-reYGV+QHTK0UFv+kvexfP0O3zL8m7G7lcbADwKlrq5Q="
@@ -2193,167 +2269,167 @@
    "module": "sha256-cMX/rozT0h4qp1P5RIumiVb05ZqArI9Ufu7qw/o16BI=",
    "pom": "sha256-n5+Zwovsq/0sw6SMhmrfwnT5+LSZpYY+d022JJFcKI4="
   },
-  "io/github/willena#sqlite-jdbc/3.51.1.0": {
-   "jar": "sha256-66sZLTv/Ho7W7wTYTvauUs5dqJ8gYRbzm8ufeiNkvFE=",
-   "pom": "sha256-RIDI62hHJlXCJCif6CVlQ/k/MdpzneGK5ymIuUnYuY8="
-  },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.3.3": {
-   "jar": "sha256-6f7MiZMksWgRlh3Ua+3S/RkGkTN+vJXLbcKcg4Wvetg=",
-   "module": "sha256-bPqXCy0IGmPWREAwGQGzKkkM/dmjHeOfg6lpK8Dnw2w=",
-   "pom": "sha256-W+wDsLOXayh3yEdsrN7YaoewbVO8Vd/w52/xIXpzHEs="
-  },
-  "io/ktor#ktor-client-content-negotiation/3.3.3": {
-   "jar": "sha256-6KCEMGzjPAu+U56AvSeVVSVXfNTXUSmD880x5/9U86w=",
-   "module": "sha256-WhjA1W2ujGpcstlcb4gFQMF1+ib3z20D0we/BFhScv8=",
-   "pom": "sha256-HjafxY2jGokrlV/qquWJJc2SO+YO3aPEUM/END8wKWs="
-  },
-  "io/ktor#ktor-client-core-jvm/3.3.3": {
-   "jar": "sha256-bEA7OcrDQokoOcJRJ1zEQbJ8fxlJg7kibLRrw6RCWfk=",
-   "module": "sha256-7YnI9YaCl/LEOw8+1ftB1vqtMwZG4toK1ufd+pWpOpk=",
-   "pom": "sha256-6GBII5tykJSOuKP26pFvOpwWjNMfs3wz4P9A7Jq44DI="
-  },
-  "io/ktor#ktor-client-core/3.3.3": {
-   "jar": "sha256-WYXzj1vHlrj4IwDhUhfIXqpzN2SarED3LrDVH9sUeCA=",
-   "module": "sha256-6ivkA49Bx+2rEEQLPLXZjEA12vMYTi6gAgjZ5D8nI/w=",
-   "pom": "sha256-tbMflnK3Oj4B+04DPpIjDGAQau5yzGH+xKo0EAh7n9U="
-  },
-  "io/ktor#ktor-client-logging-jvm/3.3.3": {
-   "jar": "sha256-mMeXWlyb/7LteIpy28ml97u63uXVQLwYy1xodDLYikM=",
-   "module": "sha256-VyRr8WFBQlZGjZOhVRHGGvBJOXA8GXFCvHouwCIPsuU=",
-   "pom": "sha256-KFmFWity2+ubBGK9IiHVrVh29M8y9UcpOtqQNDZAKhA="
-  },
-  "io/ktor#ktor-client-logging/3.3.3": {
-   "jar": "sha256-lGaMIikxcRUBLAcRDz2BDFT0hCfbOsaxKkOKIUWEKVM=",
-   "module": "sha256-kO0EaTAlZUFnAwz/QcYgKNAHMmjqHUYeJzfA8LsELcI=",
-   "pom": "sha256-+MSkwgSe42buyUc0EkMEh7dWA5YprxfL92NXGf3YZxw="
-  },
-  "io/ktor#ktor-client-okhttp-jvm/3.3.3": {
-   "jar": "sha256-Q2JNUJ22ST/C9oV5H/vlRR2wBhY3aVjNNtNgP2J7aC8=",
-   "module": "sha256-x7ey+Pgd0Ost1NmqJFpppTjriJbB0aL7FOmcB2itT8I=",
-   "pom": "sha256-Vp8NdMRrZe2B77/zzjpGYclUcHvpklUkASSJQnofHbA="
-  },
-  "io/ktor#ktor-client-okhttp/3.3.3": {
-   "module": "sha256-c/t4unIlBDpBRzwyCC9A0iG62pqU1lwTlhyOcGzJD6Y=",
-   "pom": "sha256-hBLlug6QU4sWIp8A3l+5A62UcmVioBwCSLQfc6PZ6qA="
-  },
-  "io/ktor#ktor-client-websockets-jvm/3.3.3": {
-   "jar": "sha256-qgc7ikj15XrxdZoS/WXrnSd/I/WXymAUs8KudTMtf04=",
-   "module": "sha256-DCTt2l7rNxAc94H8a5FukxNmjJCxJFtxmmY29slMCyA=",
-   "pom": "sha256-53cFsQ1cWGDEKqz4WgyBg86I9O+Dsr9pvNqmS9b51uI="
-  },
-  "io/ktor#ktor-client-websockets/3.3.3": {
-   "jar": "sha256-nH501fk17i9WWE5JoPN8ZmQ8hlfq0Wmk2B8YWMoeQ1o=",
-   "module": "sha256-M9UxFWaiHqc4Ty4iyKTmzzF7DQVWP6jL3sEMxw8VfCM=",
-   "pom": "sha256-i39nGYUmgAERK+4c7UO1Z6HojrdoWLx1n1VDqKHlg3g="
-  },
-  "io/ktor#ktor-events-jvm/3.3.3": {
-   "jar": "sha256-DXhqEldjCd7cFvmi/0ZAFtUc/B/iDXiQkSIA/yq84Oo=",
-   "module": "sha256-g9uz7bhbFTumhN8MxphgMVadWKHmUKJePF2sMRvFdc0=",
-   "pom": "sha256-Mow3sDUkrznzn8ryU6cxzapzqYFHYbSEjteHCh/W9oE="
-  },
-  "io/ktor#ktor-events/3.3.3": {
-   "jar": "sha256-YO0KMZz9cTEQEwhB4anbyWg+EwJ3nH9Jump1GfOf8EU=",
-   "module": "sha256-zWi3ngAW8YJo7TYkxuMirV+YVqQivnvyoTIauoovHYo=",
-   "pom": "sha256-MMqkkcgciOPeioHfV+GTv8DN71al0mquIy1s/onfZ4Y="
-  },
-  "io/ktor#ktor-http-cio-jvm/3.3.3": {
-   "jar": "sha256-/0NQi/j8wXm/ZyrG5eBY+AEKYq35RKHgzwmCtmV+Bk8=",
-   "module": "sha256-DUY9Bu960i6mXb9FDcEo54Z4ChcT0FXWcI568JMWfA0=",
-   "pom": "sha256-zLvpBAqhkvzAIw+z2gbsDmyTXnsVI4XSbW1CY+Fmc1U="
-  },
-  "io/ktor#ktor-http-cio/3.3.3": {
-   "jar": "sha256-B/rtApVjj3gVe0plG5XYdPxbGlJvCDiibhfqlcqAI8U=",
-   "module": "sha256-CpupYqJkqAsnmqzGNY16vr7IoytmxQxrR8VkSvLffvg=",
-   "pom": "sha256-rwgAqRmBZcxUzWw6TWogdRraygAT8CyqHsgKBIW1kMM="
-  },
-  "io/ktor#ktor-http-jvm/3.3.3": {
-   "jar": "sha256-f3DPUBHZy6/AosyNxRlD5HrqWyXW+yCy37i13G1ZEIU=",
-   "module": "sha256-TTHHnsKEyxRGEcAmpbsy1w7VLj8rmsYGktYqTWMzIHY=",
-   "pom": "sha256-mfjMkrtyBPbJcRvh7p0L+Ev6ppJWS5JORuXMXbwcLIc="
-  },
-  "io/ktor#ktor-http/3.3.3": {
-   "jar": "sha256-zUDZHxtTUFItPgWh2MT5/BeGUkK96rKZ9zZmOEDKrMw=",
-   "module": "sha256-B90G/RZEiw+OXuoUpzOiV8hAvLbZ2gTaZLHAfP7LE/c=",
-   "pom": "sha256-mwCHegSEMIYiXM460UMPHxLLls+1RyXg2mFmfgJKt6Y="
-  },
-  "io/ktor#ktor-io-jvm/3.3.3": {
-   "jar": "sha256-wb6tjAoiGEVqO3wr3+p5rBOVrVsg8sUCp/OeNZEbJxA=",
-   "module": "sha256-0NdJho5fTEOOeGGtAcT3XFbuhbl1P/ILnEGTY3MA1Rk=",
-   "pom": "sha256-MAxJK+RTKKpgaAqyBWY0njlGeVNo/S2tsBX64XylYwI="
-  },
-  "io/ktor#ktor-io/3.3.3": {
-   "jar": "sha256-EKPKrHWbHnplcx4NlvpLZLzKwQKtZvZpQVkhYFN6AOg=",
-   "module": "sha256-UrAaGnTyorOWzVjTj+BcncPHJ1DGdUgjptvPoxS04Rs=",
-   "pom": "sha256-b8E6tQCqJCxb12/pUi6VEWDtBCNP5nQaeDJqC6776oU="
-  },
-  "io/ktor#ktor-network-jvm/3.3.3": {
-   "jar": "sha256-9Qw4mCicK/t2quhitPobGd4y4R7V49gJC0nutX3fZiY=",
-   "module": "sha256-lvcZqcjm0oMPjOCoOnbiPyXZS9uJtRClwosVZPC0Cv0=",
-   "pom": "sha256-sKt4lH4+I/Hzdg2kM/fPVdvtn5MqiJWdGNKqUlzSUjw="
-  },
-  "io/ktor#ktor-network/3.3.3": {
-   "module": "sha256-lLlDusqgT9MM7RD6M/jqbixiYFEh+LqtFFk9IFFaksw=",
-   "pom": "sha256-3OSi4D1J7jez6iuEUikvgaD+V25IyDMdezfgFmIasxg="
-  },
-  "io/ktor#ktor-serialization-jvm/3.3.3": {
-   "jar": "sha256-WncQbJc39avjoTxB5WcUjrnz1yI/sryWE+woF1kg/fc=",
-   "module": "sha256-ErkNs0MtSgHLAXHZA71Oqu8m2wCRkD4/+dsHXv39Qxs=",
-   "pom": "sha256-ccqfti49wqaaLLTp0u3B/kA+RMaFQA35rmTHisYWVAA="
-  },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.3.3": {
-   "jar": "sha256-bVNmwZuHpoGo/u/sc1jpH7xwVZBVE37EdKmyqLuEvhc=",
-   "module": "sha256-UElFGAo5tHpKzaFmKu8X684OdIyarndQtXHTCU762M0=",
-   "pom": "sha256-DhGR0AnQ6GpnlgURgOyFl1qDdSjabysiAcneRHn/Etc="
-  },
-  "io/ktor#ktor-serialization-kotlinx/3.3.3": {
-   "jar": "sha256-HULchHs3T8uMK6exCsiHF+PpotJa9/l+P72Qt7J5FRg=",
-   "module": "sha256-KK7jf/K9Rb3TRREg2dsbFrI5NLhIvOBD4713QyuSfd0=",
-   "pom": "sha256-y8BQybp11ACjZwHgIxFc7S57RRcoE0kX8q2wrE6dKJU="
-  },
-  "io/ktor#ktor-serialization/3.3.3": {
-   "jar": "sha256-Eqp3ylHQ/ek1AuVuE3pje0lUcUxQWexJo57P/X23QbI=",
-   "module": "sha256-Zxdl05iaR+SLPB4qYMbsaOEU1HkDICoCdVu+7hWrXrM=",
-   "pom": "sha256-CWj2QFGKA1esC23ufLR785z7lJe+agxCklzweZWtlXI="
-  },
-  "io/ktor#ktor-sse-jvm/3.3.3": {
-   "jar": "sha256-qHqKAWhnGvRr3HYtnzRdrKHqgTOpydNnM0zB6bLEriw=",
-   "module": "sha256-lZeNEK063rmbzqOitEjxlHEE6V1rbz1PeNvb1biLSYc=",
-   "pom": "sha256-F9Jq7VaBXrNQ5aXhPGHwXr19huMzneJeRmq5qo4fNmY="
-  },
-  "io/ktor#ktor-sse/3.3.3": {
-   "jar": "sha256-eQoWq0Rx6iv5flDDBv8c8+AlYbsdEJHiZzc+3Vvca8g=",
-   "module": "sha256-mU17Z8q5Hh6hV0m/H0omPsisypEtvRMDgMGI+Ywndik=",
-   "pom": "sha256-zo8eyIpWldjsSNxthM1JMDFIdwHefHa6wwDDefrl1DU="
-  },
-  "io/ktor#ktor-utils-jvm/3.3.3": {
-   "jar": "sha256-rQIL2c1crg9fXXQ/yHht+/+53B2O+3amsZcrNXjIHXo=",
-   "module": "sha256-v0gUuOlqxXAf1yRhgE6Z3WD8ygsMZMihIyYCtfucPug=",
-   "pom": "sha256-TnRXGtSkRuuuZw26vdnZIY6mK+pq1RULvb/kw1thFLk="
-  },
-  "io/ktor#ktor-utils/3.3.3": {
-   "jar": "sha256-EhfbVhWaziZD4t8TBgPAt32+7yISDTk7Lv19Ac2cUmk=",
-   "module": "sha256-BDYXx8JRc0T3eYhmmeZWmc2pk2jy6AYH7v9AepwBjME=",
-   "pom": "sha256-cm4/9eM0xol6fMJqMxxrqtjx1j4ur2IowaxJjFfq48E="
-  },
-  "io/ktor#ktor-websocket-serialization-jvm/3.3.3": {
-   "jar": "sha256-P8kEfHnKPxdNhsN4VeqEYCXVY0H3d0rd0dNpZo/LT4I=",
-   "module": "sha256-Zio4MWZaHP4EQF/CU7RiDJqZ74Ntf11nlcQWeJdmQWw=",
-   "pom": "sha256-Mkfm3Af/IVAjPLSGlAYvo3Hx5s0xzZFZ359u/gPIi88="
-  },
-  "io/ktor#ktor-websocket-serialization/3.3.3": {
-   "jar": "sha256-oB4GdlzDtdMy5U6vTsnKFpa6KZZYi0yHY4Me/pgovR8=",
-   "module": "sha256-rvJscdqY+3EgR+0hPx9UHdp24TQdH/F4a27Ui6OuqAI=",
-   "pom": "sha256-WziPxVHw0vgwcfEpyqDzKt0iv8aGE13dWEoRVCrNsOE="
-  },
-  "io/ktor#ktor-websockets-jvm/3.3.3": {
-   "jar": "sha256-Epz23j7k7xKtKiZay5MgVurJJDq25fBT6OsC6csU2JQ=",
-   "module": "sha256-CbEklDkCAF0EzmOPbmEtPZccJ4IL1Efvz/qiUXEuAjA=",
-   "pom": "sha256-wGfz4QXGC7F9ZMihP2h0XJ1RQvIef0rboXC5Seq/vLY="
-  },
-  "io/ktor#ktor-websockets/3.3.3": {
-   "jar": "sha256-pCt1zV1lhSNMyPvm7eM9HDd7HElPm5hZ3LUIRgQMOO0=",
-   "module": "sha256-2RvXlQc/oulRCjeVkhB/7sK09CKw6iQgQbJXu1dQ/bs=",
-   "pom": "sha256-XOyiYitqms3IlzWlLQ1HKn7z/+FWKKPrfe8s9UGSbz8="
+  "io/github/willena#sqlite-jdbc/3.51.2.0": {
+   "jar": "sha256-agx3RqGR43VpPGy7vT82jHHlD6oIdYW/4G24DhvHrRY=",
+   "pom": "sha256-9QMFzvAkiPukug8w+buD5PvszPM3NksQvXVPmS7mAy0="
+  },
+  "io/ktor#ktor-client-content-negotiation-jvm/3.4.0": {
+   "jar": "sha256-B3rb82t1r8+aMMdnzcVkw0SiznIcyYW7j2ob30c4qDE=",
+   "module": "sha256-np5A3Dp5IV8KJIeSBEoGch8lFipRgNODx39aCQ3CPkM=",
+   "pom": "sha256-ae2bMs+zNB3La6kfYMXq9FDxgg/wPOZuLvk1ss2X3BM="
+  },
+  "io/ktor#ktor-client-content-negotiation/3.4.0": {
+   "jar": "sha256-oK+Av+Horgyiur98w3kg8vVnP01ohcBrhrKKWNckcNw=",
+   "module": "sha256-fGDAfgeqPxufn1v9W2g9179wyfFjaIToozgPqCV+c8Q=",
+   "pom": "sha256-9ck1THVGt41O520QidB8YdV3TJgVUNsOp4n0FULWtuU="
+  },
+  "io/ktor#ktor-client-core-jvm/3.4.0": {
+   "jar": "sha256-nBEGhT2CD/KBVOEr4QEk+jcn/3v0x7eVNbYwfNjX970=",
+   "module": "sha256-IbZ7yOYFHhccpXkjLK71a5Av4kCDUs8AOcBTIfo2m0s=",
+   "pom": "sha256-vf8xSnl3GMbuKGh+Ubsl2RUUYyXSyfnL9Zqbbz49fjA="
+  },
+  "io/ktor#ktor-client-core/3.4.0": {
+   "jar": "sha256-718hdQyyVH3y3umPg2gtNyJZ9sMOO+T0R/Z7wtj0G50=",
+   "module": "sha256-vh1s394y5ddVAT+n48xM+1Y2MwYo56Lcp07n5PcZDnY=",
+   "pom": "sha256-JZ1e9f1hjgjb0B1pfVmwMg6dw7IH4tSgXGjHL21GiPI="
+  },
+  "io/ktor#ktor-client-logging-jvm/3.4.0": {
+   "jar": "sha256-Bd8U79mxN+FcFTGMlqJB7IL2csVeM730TNgxaX6Dte4=",
+   "module": "sha256-6vwYhk5/FI7Xb7qSt/LGoS7lijiWvUE//zZbaFM+sgA=",
+   "pom": "sha256-VEf7y/XYm7rVjyce1pYlUQ5/0tMbmwdlNWc90iNMelg="
+  },
+  "io/ktor#ktor-client-logging/3.4.0": {
+   "jar": "sha256-ja/OdkiqF4Os2tsm0C/N9/JBZEXEq0WEIqlu1btU8VE=",
+   "module": "sha256-GCKFAS7NT3ITUSuHkx7MO9MTq1mPfLmNioNbNHGiEgQ=",
+   "pom": "sha256-a6tnawrgud1I5H099BVgMOXz0bLDG7K66YBibuPmesQ="
+  },
+  "io/ktor#ktor-client-okhttp-jvm/3.4.0": {
+   "jar": "sha256-Fy8a8w3OltZCIUApaDwGNqywqIlSUASR2UIhhfy4EAU=",
+   "module": "sha256-8k/CID59QuRTsRZ4os7ssJ+QwxnctvlMs082XXjBZX0=",
+   "pom": "sha256-y5M4i882FA36npm/BC2za0lc4fxFFCsQ/AADF1TDk3Y="
+  },
+  "io/ktor#ktor-client-okhttp/3.4.0": {
+   "module": "sha256-chNtZW2tOh9al+PCZuV/5vfctk2pSyLkVHN14PdEhWI=",
+   "pom": "sha256-phP198gLbAXpF9PwsXZNlbV/CuOTQvJhyOQqjKRrvcU="
+  },
+  "io/ktor#ktor-client-websockets-jvm/3.4.0": {
+   "jar": "sha256-hskejJOs7yeB3ZHZ3AwOKeN+6JVIJRtosWWxED3+rVk=",
+   "module": "sha256-/wVx+k6T8EFr4B9V3NUPxFzbbksIb5af5JmHTvccrcI=",
+   "pom": "sha256-8/Yd3qqgFXHcOpWNGkYk1iC2Xl6hX9dprvEYW36W3M8="
+  },
+  "io/ktor#ktor-client-websockets/3.4.0": {
+   "jar": "sha256-wPtunLsoh06+nuMgE5kv0FtUWak03c5AEcCCkd4pg4A=",
+   "module": "sha256-pjyg+W6/7ccLG61jEMqUkKko11vp/swZr5wc4G08Z+M=",
+   "pom": "sha256-dlPzSmaDTz5mK3LX/QkyCQQIeKDA8cGshBma+9gE2iU="
+  },
+  "io/ktor#ktor-events-jvm/3.4.0": {
+   "jar": "sha256-0NWmyY1cgweDQlFwySoT05JZBOjIrFCGU16VIlPLj04=",
+   "module": "sha256-jmf781ztl0Nnmkam5mZR/+r26Fs/ctH534UAJ6TEgoo=",
+   "pom": "sha256-C+xWgEf0WBKz9ohtS9phxJd3YZmhlu+W6CT/8P9LajM="
+  },
+  "io/ktor#ktor-events/3.4.0": {
+   "jar": "sha256-AXH8Y+I+z47LsUcn42ohjtCQ13AmIaQGZjDmRa/DKnA=",
+   "module": "sha256-xHdxdnf8Zs22wBuoCjlVHpFuwK09Qm575RL5BvMlXHY=",
+   "pom": "sha256-O3CTzZeLwAEOtvSOBynyLNcSRy8EjWuWVSW37lSIyvA="
+  },
+  "io/ktor#ktor-http-cio-jvm/3.4.0": {
+   "jar": "sha256-tQQSB32ObbFu8PSPMVaodmkhCsfiSBzOhPdTYrymbA8=",
+   "module": "sha256-CATE1glPiIt4YpTFaB746LtbzSkFBJM0skYCjrtb27E=",
+   "pom": "sha256-Fm6ITOO3xMvaZNBHHImQLAU8jOWtfAKwjSZ2Pk5nBzE="
+  },
+  "io/ktor#ktor-http-cio/3.4.0": {
+   "jar": "sha256-RpM0H0Ip7PuZEeTMSxLR2CKY+Gj5trC59TdfULDCABU=",
+   "module": "sha256-HEp4uigp6RENx0hypkJZQ2mumxTLLIp00kjy1AgqQQM=",
+   "pom": "sha256-Sy5Na+VAkmTaqqGZSdPKxn2W2Nvets8bhuAND57hH/g="
+  },
+  "io/ktor#ktor-http-jvm/3.4.0": {
+   "jar": "sha256-s40iiIRTgZI227J/wJWH50mqLUb9/oeeQtv9mhONRIQ=",
+   "module": "sha256-rouFtG/4iXdbeU5iOH53xzx/CEfYNeWfSMJUoLihvE4=",
+   "pom": "sha256-1kYvMRLFpi758XDgB962UOm+6ETIgJIKm4s0m0dHUZA="
+  },
+  "io/ktor#ktor-http/3.4.0": {
+   "jar": "sha256-dELHB5CPgs4lZkz6B3CYx6l+qeuTbMKivhT6kp0XieE=",
+   "module": "sha256-oDGiKVXpdpm/TQM8e+jxxOlYlBM020OjRjhPTVTAWrs=",
+   "pom": "sha256-WVIygBV5zPJcLKItaGgT/ztKYtign04oyqT+TQ5V7V4="
+  },
+  "io/ktor#ktor-io-jvm/3.4.0": {
+   "jar": "sha256-xqOqi8a/UqpA9tDC6iLUwwVGY23tYYMi3ZYd/+q5fm8=",
+   "module": "sha256-GN0hyu006NgHAfgVlkj+oMQJLifDDeJ1nmIDECL6NQI=",
+   "pom": "sha256-Q97XiljFpfTfv61VJPBFpXnw6JAcyJIPnySP5JSF1qc="
+  },
+  "io/ktor#ktor-io/3.4.0": {
+   "jar": "sha256-QmqtJ+721Fan9RfL31LRE0prUuICfKpats1xEHorNH4=",
+   "module": "sha256-y90fjdwo5DAxPYV7ngVSdgbD5mSR3EMzr6gwplWloVs=",
+   "pom": "sha256-9JDZ9or3Nnv7VXFfJU6KcekRmlmiBQLg8LXezrUqZQA="
+  },
+  "io/ktor#ktor-network-jvm/3.4.0": {
+   "jar": "sha256-QAmcpMdQSpz36oUkBLlWXXlSUGhCg540HrAg7ou38pA=",
+   "module": "sha256-+HYQHrbUumBUZVA+T+o38gy+RHBI0ZtpEhVrE031wEQ=",
+   "pom": "sha256-VK3uTQXo0I74GlYDFllg72j7iW20ppDMF/foo7/qEmk="
+  },
+  "io/ktor#ktor-network/3.4.0": {
+   "module": "sha256-3s9jLH1FArfVScWnXa/ce+n8uMsKZ9L93YF+qqOEhBE=",
+   "pom": "sha256-yBv1YiBB+vo9anehceJ1krTIQdZbbrYju8mTLNXZ7g0="
+  },
+  "io/ktor#ktor-serialization-jvm/3.4.0": {
+   "jar": "sha256-jt0KeyNIbPIC8iTefJz4sTK7magmjDYGgO+wAOOIB/I=",
+   "module": "sha256-v9Xz7c1LoVpxoIrEXvj3cPeT0/T0feOmELmS2b/56eg=",
+   "pom": "sha256-phizpaV253vMDj7wU+6FlmdQ3Kf9ZxVucJVfe/q9qXI="
+  },
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.4.0": {
+   "jar": "sha256-sfghPqraFiHAbqWKA1z1AYO9MlVv12w6u+W4FGv45gA=",
+   "module": "sha256-8Nc98oku3+ef0jz6W8sdrDXSZTouTBeQBQQXMtQaTQc=",
+   "pom": "sha256-7Y2NqYdJ7SY0+9gL/5nF7wJEPGNXCB7qifBIoPIdngg="
+  },
+  "io/ktor#ktor-serialization-kotlinx/3.4.0": {
+   "jar": "sha256-bHOR42/HzmyvSJVjMjMU9TJv4pFV+ukDmoYhQKshAT4=",
+   "module": "sha256-F4PsQSXYxTt+Gd9YGrhz7tRqma1h3xLYxHHg0cb801Y=",
+   "pom": "sha256-QrgGdzdXlNJhgHC/sOqc88z22FQGl9Zn3wXsn1vLf6k="
+  },
+  "io/ktor#ktor-serialization/3.4.0": {
+   "jar": "sha256-tgY1K6fiKrmbRZjH3UGrk64P8YhvD4/93ZmnmBsyVA0=",
+   "module": "sha256-aLfNY323ZoECQ3tq6ZZr0ToYQ3igPw6UKRnqISJcC1w=",
+   "pom": "sha256-aXLpwM7eSNhvcBqArHpp/Ht1lkRg3bzc1O9RBIiJzRk="
+  },
+  "io/ktor#ktor-sse-jvm/3.4.0": {
+   "jar": "sha256-aiHGvWHNyXtYkyHDOVZld4abmdGqrwngxr5LzjOzajo=",
+   "module": "sha256-BgF5nAhyGIot9+lt+aaKbDcICdvkLM5wkUc/zXfxM5I=",
+   "pom": "sha256-USpyh03wDeWrZB6t7vrhLMFurdWxEP0DyygAY223x6A="
+  },
+  "io/ktor#ktor-sse/3.4.0": {
+   "jar": "sha256-CyJmwH4hDhfrJAsttWPnvpqcnC96WFdOqqZZOgtlX+0=",
+   "module": "sha256-qsSAFoagYd6SQmFkQ0gDcGJxDEdvRhuyY5gXCo8obmU=",
+   "pom": "sha256-iJldwepdy9nfaOdc2GlPjmln98jAaW9Cxostmjb20qU="
+  },
+  "io/ktor#ktor-utils-jvm/3.4.0": {
+   "jar": "sha256-baZMja0qRwxWEpuBQ/rwuImSOAf4YqfyePX/tPezdcY=",
+   "module": "sha256-0FpAUN7cxZvWGX7uVgKCUf1JCVz+CRN+5KLu3FYeYsI=",
+   "pom": "sha256-44Nicuiwa9GGbgXg4Da7/ko5cLSK2ZpInBFYv/u1oQc="
+  },
+  "io/ktor#ktor-utils/3.4.0": {
+   "jar": "sha256-X15pXIF2vW7FKZYyP5+szuUsV9RwHrVVQTAOopMr/cs=",
+   "module": "sha256-jMiU3yrEcQYCek0jdxr7mS/Zqgqt4QlBkRxYlC4MMTk=",
+   "pom": "sha256-+UHXFBgeJkz5iIL+9+MZ655TIOEze0c+iTHezKC292s="
+  },
+  "io/ktor#ktor-websocket-serialization-jvm/3.4.0": {
+   "jar": "sha256-tOGM2Db3bY8Vdphf72+yJdTyVYgN6GnUlxLZMBA/+AY=",
+   "module": "sha256-qaDTYSVNv/2Fub7ossBJVXRlLG2NpvztXFdZQobPBYU=",
+   "pom": "sha256-syw/ob9zp/iQVlo2Byj87L0mwmppV+lwH+2tjPaGdvY="
+  },
+  "io/ktor#ktor-websocket-serialization/3.4.0": {
+   "jar": "sha256-PRUs4CTMJjFuJEU3HPhPr+JiECQc13vF58hD17/n0z8=",
+   "module": "sha256-AM4y7NCckx6AG4Pb4kltECILKl4S4EFD9DBpcAP13/E=",
+   "pom": "sha256-xNKuf71ladrSiib+oeOh34YHF8CK5a20HqunuRF6YIU="
+  },
+  "io/ktor#ktor-websockets-jvm/3.4.0": {
+   "jar": "sha256-SFFkWRw00qJLojVPPeoSNG4qpdL0c1ceE6pRTy/V6zA=",
+   "module": "sha256-/15J+ThlveVqU1Ia7IN5vDTWhG4SMotER+zOWzKMB4E=",
+   "pom": "sha256-mYZLwHFUHfoXyxJpliuabUa74NBtSoPEt0QZQvAIil8="
+  },
+  "io/ktor#ktor-websockets/3.4.0": {
+   "jar": "sha256-t6BMoUFepzA27NCYCn74oZhyVSMMuCRWBu5vVuKrTrE=",
+   "module": "sha256-PZeRBXJBq9vbItiFNjr6jYFzoi/+8T5nL2qvLhAzrOA=",
+   "pom": "sha256-m84hNt++sdNX0KGDE9aZS80wsCTwBo2oe8m/sIAXwho="
   },
   "io/methvin#directory-watcher/0.19.1": {
    "jar": "sha256-boAaoftIoLCcyahibE+uMpy3cUI0GKQ78FGEJflVnhk=",
@@ -2383,6 +2459,14 @@
    "jar": "sha256-Zf7OLgUQObfTnWpQmq3LE2qahtmH3YRHN5Eog7NXeOs=",
    "pom": "sha256-2Yn1w5+5rAGUFVYdGkIIfHpeL3dY7gHm4S0YJ6FaRWk="
   },
+  "net/java/dev/jna#jna-jpms/5.18.1": {
+   "jar": "sha256-RKxmAoCCMvPelQp9Dum4xrmec3M7aUYeZDV2YHvnTbY=",
+   "pom": "sha256-WT8axHM+AsCT6K6oru0pgZBPOYzWqJrk7nWd7JgcQHM="
+  },
+  "net/java/dev/jna#jna-platform-jpms/5.18.1": {
+   "jar": "sha256-uCN2ZbQ/4Dmq3tgc46+rc+k6xqEz+qYNZ5a8hl0fPVc=",
+   "pom": "sha256-WIXRZhANaXGGBOmbIVjmUW5gjfnVyuU+pFNGn+G2VQI="
+  },
   "net/java/dev/jna#jna-platform/5.18.1": {
    "jar": "sha256-rRTBsexPQ9OWIxIZ36Y16/go9zjqyfiQ6hvAd5WJLZo=",
    "pom": "sha256-OdU4qVmaRHR3CDiGXtQs+j5rPRMIbLHld7i7QxSNGmU="
@@ -2423,9 +2507,9 @@
    "jar": "sha256-8mTdn3mh/eEM5ezFMiHv8kvkyTMcgwt9UvLwintjPeI=",
    "pom": "sha256-Mc5gb06VGJNimbsNJ8l4+mHhhf0d58mHT+lZpT40poU="
   },
-  "net/zetetic#sqlcipher-android/4.12.0": {
-   "module": "sha256-MNfL6JHFsyDaJZYaqIA/0OeqSj0m567eyhAtiWkU0Ig=",
-   "pom": "sha256-G5wTZZXPehhRYuVHuV9eHayIwjkxOREuIGQo0TIJUmw="
+  "net/zetetic#sqlcipher-android/4.13.0": {
+   "module": "sha256-u1RO9ukGcDjORRqZ9ODjNeWXggXbL6T3HqvfLpiL+C0=",
+   "pom": "sha256-ab9maS+xGfTFz3CM7ocXU5WtMBWk2yvO8HFMKbqrYbw="
   },
   "nl/littlerobots/vcu#plugin/1.0.1": {
    "jar": "sha256-7E7j6fKgjMLLLOFDsb6kZbHnobouX9YdO65j5ij1G9s=",
@@ -2795,9 +2879,6 @@
   "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.11.0-alpha01": {
    "pom": "sha256-6zX+48k4TPMPkLXD9sUaD4/91uwxfulpVFvX7q13mUA="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.11.0-alpha01": {
-   "pom": "sha256-giv9srHYpiLU2TLOFcQgD1Sy5DTsU07bmzQ9J0wGovs="
-  },
   "org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.8.2": {
    "pom": "sha256-S290UtIXCU0UQhfHocanMKEPZ2oLfu/nhdcmMuotNMQ="
   },
@@ -2960,6 +3041,7 @@
    "pom": "sha256-XQ5Kk+amTGlefVle6FqzX3E2dgFgPJlGKQnLhbZnq2c="
   },
   "org/jetbrains/compose/ui#ui-tooling-preview/1.11.0-alpha01": {
+   "jar": "sha256-mu8bK0I/eMalu2COTbVmhx0fCgvdysH0GmvTbPMFESQ=",
    "module": "sha256-qVK3arwCYnYJgHqCo6kg1NPiG9LvCjJ9nSzwkpiG74c=",
    "pom": "sha256-qSQQRzoE3h8L1Uzp2bUIp3ABfzYnStNg7mvXAz2AFMs="
   },
@@ -2993,134 +3075,132 @@
    "module": "sha256-b+7WjOfDKTM3fFilF/vjXuFMPGEuOI6nOc2wEM2fKrU=",
    "pom": "sha256-1Fai3dnMUbWhcwaUaI9QxFNMi6GDNKs9zycbmhzD8oY="
   },
-  "org/jetbrains/kotlin#abi-tools-api/2.2.21": {
-   "jar": "sha256-I5kB8xfBibS0zIvF6WaUPcGeOSWVOeZouqXX7xjrkWo=",
-   "pom": "sha256-kkkKzKD0UFgdVs4FeWHY/6mDVYfmn2bpbQpxdbrOzYU="
+  "org/jetbrains/kotlin#abi-tools-api/2.3.10-RC": {
+   "jar": "sha256-FRHeSPkD7pB233FQnRydv2p3blR4tzPgrfuFtUfZkhQ=",
+   "pom": "sha256-kiHAZ+P5a8amyjZn8GXoRYxIOsCVR8IUBVpqLrjAUCU="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.2.21": {
-   "module": "sha256-kVv/7+AJXoIkZnQ0lTR7zZTv+EFaXPHwqpVtjBhh320=",
-   "pom": "sha256-6ht/cnxScqm/MV8hdMNxjDbC++6YAfbU4yyS8q/qAC4="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.3.10-RC": {
+   "module": "sha256-OA0qKfmPKTZc1gX8Ku4EHk8rKynbvl41+PuCAvmO0N0=",
+   "pom": "sha256-IjJG+vk/XoDZ6gPou9An5U/C87TCPfdko9RKUTC3OjA="
   },
-  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.2.21/gradle813": {
-   "jar": "sha256-LcZHjcF5+FlsH67AWbHwb+p4XzwFJBZjaQpvehYGGMI="
+  "org/jetbrains/kotlin#compose-compiler-gradle-plugin/2.3.10-RC/gradle813": {
+   "jar": "sha256-WBn0aiuWD0Bb6a5/POVpmnf5h8r1ClXPG7Mk4nnh82Y="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.21": {
-   "module": "sha256-SVZZs54wVUHstxLmm2IuE+OK2SQPmoJ8oFhDS9mfIR0=",
-   "pom": "sha256-JQzsmn5XTCwRF+7PBCHjIAHqDzSwqQHH+k6tb+jd7aQ="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.3.10-RC": {
+   "module": "sha256-6aQZ6PPcAIIDMqIlU1xhLdzq5acXpKAwhDzc/Qj4RSY=",
+   "pom": "sha256-BWZKcRP+1J2ThhpO54VFSQR83wnIh+hm9V+ljtqtKAM="
   },
-  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.2.21/gradle813": {
-   "jar": "sha256-J9z0rqpbu2TYYb0p7WDUgvD/2WJEyB4kJrnaxef9xj8="
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.3.10-RC/gradle813": {
+   "jar": "sha256-lW/RrbQXK6I9hwM12BUayFL2/DmqyAMfRptDoBNoLBg="
   },
-  "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.2.20": {
-   "jar": "sha256-07TapcbMI1Zfj7k2NI84xCGgRhFjdF02rt9E096UJQo=",
-   "pom": "sha256-L/XBHfd+t6JZdmzdqed47WW6SFxYxhO7ppAoauzi3H0="
+  "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/2.2.21": {
+   "jar": "sha256-JmFrjhshTWLwLRUzHK/3JcToI3ziCtFPXMznJKop588=",
+   "pom": "sha256-Bhpvb0xNvpCtDeOeUeeKuvtmf+jJsJXODA3qM1aPQh8="
   },
   "org/jetbrains/kotlin#kotlin-bom/2.0.21": {
    "pom": "sha256-1Ufg3iVCLZY+IsepRPO13pQ8akmClbUtv/49KJXNm+g="
   },
-  "org/jetbrains/kotlin#kotlin-build-statistics/2.2.21": {
-   "jar": "sha256-jf37K49n/NzEzuPvkKJa9GfKKVhTsOoBnQAQrOvW8Yo=",
-   "pom": "sha256-yL9i9tym159DbECxrwnbQvRuv0vNcrMHnfjHJbXAY1g="
-  },
-  "org/jetbrains/kotlin#kotlin-build-tools-api/2.2.20": {
-   "jar": "sha256-/ZlHs6F2Iahvq9lTr4fzS9K7f4sm2uksHte+dHL0TDs=",
-   "pom": "sha256-AtR9SHfsMktJbZMTMkXNTTSLZSMDzyfvpj44ry+zzyo="
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.3.10-RC": {
+   "jar": "sha256-QcD+zb7B4vUdXG96lyzMaSIVNhpXSU5rI+4xOeKyIpQ=",
+   "pom": "sha256-jbIqNqSFRiw9BdaOnnPwHqeDlovPlTeZWN8/zGeaSlQ="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-api/2.2.21": {
    "jar": "sha256-MWRcpSI5siHr0GCgD/+NhRb/3Ii72fTkzX3bQacGjHA=",
    "pom": "sha256-Y/3PHe0qtFrXfASZefqkTxkPe7jurE+B+Yd+nfqf2fk="
   },
-  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.2.20": {
-   "jar": "sha256-ZHiafwBWWSfy8/LRCfIwV009kwjtXW6Gv8qEPaZIfPc=",
-   "pom": "sha256-4vQ157rwHeL/kNCoc3r4+b+X/BUuWVuGp2C6ZOjmnfY="
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.3.10-RC": {
+   "jar": "sha256-PaKI6nHlhcPNzNdz0cDdZ/+sGrxx77cWNp5+tma1pwM=",
+   "pom": "sha256-ZOHGPrbAdBbxcC3/ltSXayhERBNbsEN9rM47bWrmAFY="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.3.10-RC": {
+   "jar": "sha256-Cy5M/Ny64fh/Or9QicVqgwpMF5cLKOgktamabo2JFFQ=",
+   "pom": "sha256-wK1VOiQf6+HyYJcUPjMiRmO2REG6/XY/6Vm2Ae5mbwI="
   },
   "org/jetbrains/kotlin#kotlin-build-tools-impl/2.2.21": {
    "jar": "sha256-RYtj74/FCgoxgP5ojsG5lXRZkqBcSV2sYeWNEIiSeoA=",
    "pom": "sha256-Ln/cogFlzxDnO2L4NfZ+7PQnyCPtYPGdXwButnQ0Wv4="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.2.20": {
-   "jar": "sha256-HGw/gQv+akGry8NLOi72OfHj9K7tOpU6Swl07qT0GIk=",
-   "pom": "sha256-Bf8CX3+wky+xH6HhzK71KPdgJ9lWaA+INdQ4VCdi4go="
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.3.10-RC": {
+   "jar": "sha256-9n02tA24gnd7Bseg/hO/aGAnu6wlxfblGNJzZWwhZrY=",
+   "pom": "sha256-CMsXeW8qAa5vfqppz/F7bVzsr/tHxKBSpQWdiCJDC8w="
   },
   "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.2.21": {
    "jar": "sha256-lYj6aWrFUHr3ZP1WYN9olBheEnBOwbw/XLdyr0mH8pU=",
    "pom": "sha256-CzPGTyYiujvIKDN4vbdQXyvjMKInWAcDitVDWbM935s="
   },
-  "org/jetbrains/kotlin#kotlin-compiler-runner/2.2.20": {
-   "jar": "sha256-+vloNPogBNeL2ORCD1go3j1CckJ9ZHR5gCTqbpz4XN0=",
-   "pom": "sha256-kbsVJI9OqUS2Mw8xA/HrVF0TvditSuxDe3R6WG57F6k="
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.3.10-RC": {
+   "jar": "sha256-r6+klWvxvWJX9wLPm5oonqviny9TDCM7pPgZptfno6I=",
+   "pom": "sha256-UyU8WscTHsSThFu1RsTY+79bu5WEF8KUBlFnLcmmKWA="
   },
   "org/jetbrains/kotlin#kotlin-compiler-runner/2.2.21": {
    "jar": "sha256-o6Qi4GvNNaMqeY0ZHvbrs16ms5w1U+lB05wB5jH8XHc=",
    "pom": "sha256-HxA9i94I3dYUvZg6vfy3lJE5xgasYM2KaJQf0Pse4SQ="
   },
-  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.2.21": {
-   "jar": "sha256-vWstuLv17xwSiIrohbcgVOcM6n701ui7XspPqgU5OT8=",
-   "pom": "sha256-asOIf7aHt73clDtQXGPumDDnqPSh7bHVzDw8nyz8o90="
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.3.10-RC": {
+   "jar": "sha256-QqRjDDh2gXZkUOxQfriAelausTOw4G7RcDwEXorDfrM=",
+   "pom": "sha256-hynzbhVt8+C2rvQTCNJ2xDz01apFAWUW1taKrpJTeik="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-client/2.2.20": {
-   "jar": "sha256-cO983NwwEHe5s7ohqp6cVadq+z/73+9KtWKmd9GN+kw=",
-   "pom": "sha256-ihNtDxPrmDpr40/x4WPJznmFXkuiF09Fy0KqpnVT91Q="
+  "org/jetbrains/kotlin#kotlin-compose-compiler-plugin-embeddable/2.3.10-RC": {
+   "jar": "sha256-zy8oVmxarKIn07MOOzTP9mjQh4IEYcA6nuhTJLrDDA8=",
+   "pom": "sha256-REd2WqNlz5rxWBJ5kRx81qNxcwKp0fgVpeKVXZqQgS4="
   },
   "org/jetbrains/kotlin#kotlin-daemon-client/2.2.21": {
    "jar": "sha256-POLKPF17x8h8QUmsLFk9IaeR1ndiKa4SPbZFowF96BQ=",
    "pom": "sha256-T2/dvBDZshZ4meNPoRP8mtdcxNbOWKuE+WFLY8BfjaM="
   },
-  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.2.20": {
-   "jar": "sha256-fFyM0vi+rdMoMjm7nKIZoMr6GvAmgrQHsYHhF5cY8vc=",
-   "pom": "sha256-9Yhmv7yYZ8bWR1ec/3DUKHeZctvd2N5MJXh5y0N0FIk="
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.3.10-RC": {
+   "jar": "sha256-C+suo6o9uyYgihTqpJs022QDETlZE6fOb5GDQQnGZsQ=",
+   "pom": "sha256-qG6d+5GGaQ5j/Z5ROCL2pkRT/QDvLPgG0P6+PgSUzYA="
   },
   "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.2.21": {
    "jar": "sha256-kcBnPCLkSwVK4DFNMjhg6+Hzr/Pw68dP/4LEcz3eCb4=",
    "pom": "sha256-Fwvb7LpX/wCiuNF+8seeCLhfZ99p2FO6CiWaQYO/uSM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.2.21": {
-   "jar": "sha256-NZTEDHAF0ESVL4D3BBcrtv0YRCQQJRlPsWvubUXaLls=",
-   "pom": "sha256-VErpKrN3QI/B7TBOxBou7EKT4PLhObPS9v0nIF8UY38="
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.3.10-RC": {
+   "jar": "sha256-QyoFSvwpRD1uVybcO3JKdrhDxR2yKEVbyogs3ANJhlk=",
+   "pom": "sha256-ek+lwRozmQ8U1JE43U3kAj/v4vLgCNqDRMPCuUfAPrY="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.21": {
-   "jar": "sha256-t7/Qf18eCkSvYS60hHTfYyjuD286anNkLORz8wZF4aU=",
-   "module": "sha256-HnS0hvlEq54Rb5pKriDFL8L5rFI6VS25fdZYFID+lAs=",
-   "pom": "sha256-m9RXg5guF17un6rUX1/3QVyWrrau8ufPjjUIr7Y51hc="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.3.10-RC": {
+   "jar": "sha256-LxUWxkToc3Rzi0QCsSPaeaA+KsQDXdAWXYtwFp6p6lA=",
+   "pom": "sha256-EgyPnAxIjfUm9JHJ9L1laYx1+uDKnVABKNAp0smxvmA="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.2.21/gradle813": {
-   "jar": "sha256-t7/Qf18eCkSvYS60hHTfYyjuD286anNkLORz8wZF4aU="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.3.10-RC": {
+   "module": "sha256-8uiIlvYZ/OkxqtxTVAZfPqFjgXH45NucGeRiR8OBVaw=",
+   "pom": "sha256-g0rmiWBaMd3va2JWp01GJuH6U2aUx4qUKndt13rx1Y0="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.2.21": {
-   "jar": "sha256-S0vndO+5WFrw/aGA0zkD2CcuSX33uBuwkfqTOezaRb0=",
-   "pom": "sha256-uhvOJI5HRY7tRmheuiEreT/7fTfkKd/2cKIT3dEC0MA="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.3.10-RC/gradle813": {
+   "jar": "sha256-NmJpAVkXV4sxWyapxqQChjYYMFiJhgRxSh+F7CBR8/g="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.2.21": {
-   "jar": "sha256-7JacXwsJn4I4RiMiOPm9ZPPTdB5i6pBQrS5DL6150KA=",
-   "module": "sha256-kVGuIjeH8cILcLJKEXeJtNFNDMSE5GJzLLIwp5f3W88=",
-   "pom": "sha256-KKWiq7pbWCk+JKngbmqskmJr4YLGXfyLLbaUlE5wraU="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.3.10-RC": {
+   "jar": "sha256-s1J1/tIlIZjkTNDqRYC1cK1YqncGtMp2cBkouo/1dAg=",
+   "pom": "sha256-Dqg+9twyudf8P/i9ECd3Etct+m4DqPRSFWk/8xYZjYk="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.2.21": {
-   "jar": "sha256-kI5uXIkLtJ28kmbczyi9sMJYxIZHA5rtcC/p1YZkAYY=",
-   "module": "sha256-/kRucdWLn1verY7wW2i0mGFzF+G5LUe5qztnTWTydmQ=",
-   "pom": "sha256-IIRTo2pr5JsHGhwQ6bRAQQZjbJO65b8wxtrFdMQM9bE="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.3.10-RC": {
+   "jar": "sha256-lS5zlI4qINOYwmuHprtwzPZkGPuvFSfDUVsYjqnUvWA=",
+   "module": "sha256-cbQBa/zbvEKupkmTTjCBDsf7qteRjVyQUCO293W35h8=",
+   "pom": "sha256-WsuFCilI7hVC8R776y6HNnLNf+KQhOUzGbKuU13Ub2I="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.21": {
-   "module": "sha256-TiOAKj1TACSsRlrNJkh9ajpwLugEzWEzScUQjeq/S6I=",
-   "pom": "sha256-5bWdPJpGu38Pe0nPyI1pjaVBpL0JClwX2aAKtHIQc4w="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.3.10-RC": {
+   "module": "sha256-HLDMoW1kAvJrEXDwtGJXEeE3/AUaYAMzj/AFAmZWQSk=",
+   "pom": "sha256-mV6EmZpX8T8l8IDG5HkJCi7FmlrFiFXnwiBdO20a6JM="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.2.21/gradle813": {
-   "jar": "sha256-t6UoZcal4WDSz2Hk1CPORKaiDeCmsj0DQEttAaKBFzc="
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.3.10-RC/gradle813": {
+   "jar": "sha256-qZKeLvZX0IoL1o9rg3t+Pg1a2tNTy6jNqxlS2l+zrTk="
   },
-  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.2.21": {
-   "module": "sha256-3E/A81pVMqU6Qy7k/iJDEyVIVV8nX2PuaZDVAzP4zio=",
-   "pom": "sha256-JfRGZjOd7uAQanbqXvzPqzSvz9uWCnZy+4h/cboNqL0="
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.3.10-RC": {
+   "module": "sha256-BuKXZYWs+4qE5Dv5lqBXar9yVfDPoFLnMF5+WhshL6c=",
+   "pom": "sha256-5nMU9Oueyffha/XQ1w+NYZSW7jW0Pc9h/nGLu5wClZo="
   },
-  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.2.21": {
-   "jar": "sha256-WLxFHOYu1r79B3rBB+pfEzRD503XjPOkpI+GjmGDfos=",
-   "pom": "sha256-yJkqd6ltK5+NgTdMQL1x0y4h2f8c23mdFdSXGLEqEuE="
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.3.10-RC": {
+   "jar": "sha256-aip5i86s58iDiOIzWv1r3sCaYxSJDMPwnYfXiSsbXjQ=",
+   "pom": "sha256-4NzfB6vk5/l6Gwm1lvqvcTrxmis+LYsz4Rzx8XKbbL4="
   },
-  "org/jetbrains/kotlin#kotlin-native-utils/2.2.21": {
-   "jar": "sha256-50sUQG2uCgI4gYfGLBcxGDun0NjmBnVoLeURqQr6bFY=",
-   "pom": "sha256-1SJqfIYGn6mnIavJeuTaFaQO0WicirVQXhoa0tsg3F8="
+  "org/jetbrains/kotlin#kotlin-native-utils/2.3.10-RC": {
+   "jar": "sha256-W2ZTekKy2ydh8B1XllCijfe4g+GXSsYLzv+kayREYQg=",
+   "pom": "sha256-8myUdsOyiDOmefJ11qb4FxKy7ZTqWWID0MP7QjvIHoU="
   },
-  "org/jetbrains/kotlin#kotlin-parcelize-runtime/2.2.21": {
-   "pom": "sha256-6DgOKoCKEMRRah6xd7Ieu4b/wWLPK2sB6M8o9BLTSMI="
+  "org/jetbrains/kotlin#kotlin-parcelize-runtime/2.3.10-RC": {
+   "pom": "sha256-1wVydA51uSlvZH8PWhnTjbUXfXsy5kI4DW7wyXqkCHI="
   },
   "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
    "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
@@ -3130,83 +3210,76 @@
    "jar": "sha256-vNdaNspK2OBhFyFO2Af43qL+YaceB/kcoU9DNQJLhGM=",
    "pom": "sha256-7XngK/COxxXsvNHi16RTYteqfDP5LvZ15t+kpJMbzF8="
   },
-  "org/jetbrains/kotlin#kotlin-reflect/2.2.20": {
-   "jar": "sha256-ggkIOkp8TkdtmEKweDCPqWqW8Hpr2Z8F81hu4TKJqyY=",
-   "pom": "sha256-TidHQGbbg/uixZB0KJunEr6MhRV83guQUCmkRcJ19bo="
+  "org/jetbrains/kotlin#kotlin-reflect/2.2.21": {
+   "jar": "sha256-RDgKvzfSRc5cDylPQ1EtHDmllkK/pGOSLHTpaHfPSfg=",
+   "pom": "sha256-5atrEFYKWlJWLDXNvnHdvkJ9Uetb/HAdzU9rlJvZ4D8="
   },
-  "org/jetbrains/kotlin#kotlin-sam-with-receiver-compiler-plugin-embeddable/2.2.20": {
-   "jar": "sha256-WRNzsEtDtom0HgvIYqlslEx+DDHSMIH0aooe48a6Edc=",
-   "pom": "sha256-iSompWD3bch9NVEw9Akk2ZtL1gB212R0Ff6YkYjSLA4="
-  },
-  "org/jetbrains/kotlin#kotlin-script-runtime/2.2.20": {
-   "jar": "sha256-XIvV3Xrh6i7rJ3j9vqoZpWIYSXX2yrigu2d55BkHMa4=",
-   "pom": "sha256-IpOhQenagKfpjYXtKkkuldsMAWW86rC3Klzp4tkrCAc="
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver-compiler-plugin-embeddable/2.2.21": {
+   "jar": "sha256-yweF5qeHDS9eqW9kcCDigS3snXAjAzMZu9sc5+XmVUg=",
+   "pom": "sha256-CcOMhkgRKRfUMPoji0Nxz4DbE86Dgu6KK6g0EPmd0yY="
   },
   "org/jetbrains/kotlin#kotlin-script-runtime/2.2.21": {
    "jar": "sha256-KxUZtCe1FNFTbBtCVnSwP+kUr2N5JAKOmVnGYlRC31E=",
    "pom": "sha256-h2elQPxdviC34Sg6lfUQKX5sDJiy6sLtxNBhKi0PLq8="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-common/2.2.20": {
-   "jar": "sha256-+5n/fwzZUtpo1UjT89ZErlB4sLlvybrwZewUZqKTuAU=",
-   "pom": "sha256-iTjGIFKXW7uW3OotqaeNS2sk2vLwnTWMGnqEHxaMtzo="
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.3.10-RC": {
+   "jar": "sha256-vabutEYi4rlflkxb3MkPoWPNCgybtVabpd86MRwm8iA=",
+   "pom": "sha256-JH2OT7fPc1Wnr/gMRAHp2wXubkb6xoZKp5ebl7ehR70="
   },
   "org/jetbrains/kotlin#kotlin-scripting-common/2.2.21": {
    "jar": "sha256-QU7ZHD9eRJKyPLlTeEK0ZRA44l2thBB5OfQ0wiA/KpI=",
    "pom": "sha256-7CWpeZRRdbrSFlRqSEsLj0SoZwVZGV4kCzR/H9oXcN8="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.2.20": {
-   "jar": "sha256-2GJhDAAzQuUIjKIcRAQix9ijcA4ZnWA/ehAnjESIR2E=",
-   "pom": "sha256-PW9vFZH6P3r14jFlxowu4BclFYZFQ09eMBdF5kfHVhE="
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.3.10-RC": {
+   "jar": "sha256-gbM3To+5LF1t82X13tIAW2Vb4rg3oNKjylND0/9tMCc=",
+   "pom": "sha256-FA4i/htI2X7VHlRWnAUw9fNxhCQhGyEXMOwOrxbnLcQ="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.2.21": {
    "jar": "sha256-2TS50MJGvAliS3Bor1itV87xHb4q3bx7GdJQzOQt4ck=",
    "pom": "sha256-EUhmLJXzbgCYEXj7LYldBrLs59BX7YRTLdNTu9bDVlA="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.2.20": {
-   "jar": "sha256-e3kSNZL//r81xhag/xBDMscc3mN6ZX4JrbXfbD+cA84=",
-   "pom": "sha256-+l+wJ+4qSbPb/zh3VBtC+3CuzMN7oC4dOthipcZyVLc="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.3.10-RC": {
+   "jar": "sha256-WkVxf5DBowquk3ukcouU9cVjxp03s08671HP9OybPRg=",
+   "pom": "sha256-z75mf7STjoyR9BDJWbjM+Xksc0bD8CjVmOotzRxYGX0="
   },
   "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.2.21": {
    "jar": "sha256-eIowYMjnmX+K4WulwCgNBQBa8KQgKfGMsQxWJbl5+sM=",
    "pom": "sha256-DKT5XDLUrpVOF06kHlutYseNvJOmTEUHb96czISrNgk="
   },
-  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.2.20": {
-   "jar": "sha256-qR+5BJY0oyum09LpGgy5mD4KpOccDC4bKDg4qOBhYx8=",
-   "pom": "sha256-0df8RWSBne6v6OvdcfbyGBf/xVjr0U9HpW6NyTaW3Rk="
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.3.10-RC": {
+   "jar": "sha256-ua86tjyjMwHLUfkBJZk5Xtjy64jjyWNQHOLriCv/12I=",
+   "pom": "sha256-gWW9J1eaLKO3r8ww5Swo6QfJECUg6yL+7QzS9rgtSuA="
   },
   "org/jetbrains/kotlin#kotlin-scripting-jvm/2.2.21": {
    "jar": "sha256-g4IMX8xdKPBF+RTs1ZALu8+BFbDXAHM03gaf5scGaeY=",
    "pom": "sha256-nR1Dsi27irmp3yJ6bVRYNB2v/sFQ73WV12XMXsvxeQg="
   },
-  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.2.21": {
-   "jar": "sha256-xeclwTzLnw0tl4yxCZeyly19Rr70paqlAmN+wwdHj0Y=",
-   "pom": "sha256-75hpd8HcaVQ1Gmqm2iss2XZ+iupnwpNy5DdRJj4sBRg="
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.3.10-RC": {
+   "jar": "sha256-7N5Qd0P8WB5wabFLHhohHK7MQ9fns7uZTrqEWqzAiag=",
+   "pom": "sha256-d5APHmelXOOo3SxxIPARd0N5hHIHfyywQQlN18hovqg="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.2.21": {
-   "module": "sha256-sc5+1XMJJKt7vj7YYxg9wLV1z5s8r5ceQ75VPhkvP7k=",
-   "pom": "sha256-r1G8pHCVJ3AskFJFuP5nbkAl+lgHIgh9ACHU/2OxE3Y="
+  "org/jetbrains/kotlin#kotlin-serialization-compiler-plugin-embeddable/2.3.10-RC": {
+   "jar": "sha256-v3uAa0GY+/4UnjfD10j0JVA+3CxOir/JsqvFEDWOQxM=",
+   "pom": "sha256-Ak0HyrVBLZHpPMmeZ5dbjC6fuWG3BpllagCE/MwBlF8="
   },
-  "org/jetbrains/kotlin#kotlin-serialization/2.2.21/gradle813": {
-   "jar": "sha256-vJEHe1gSynn9uJQK6dznkhvE4JFs35hK2kZ/EipVqOI="
+  "org/jetbrains/kotlin#kotlin-serialization/2.3.10-RC": {
+   "module": "sha256-6oFbXtUjM7/EaYmHIdwdz+oZMHOfLOwLc2JMFpkWjDc=",
+   "pom": "sha256-WzYbbrRQbeWt0o6LpaRxeE3XNyfNoMdwHCJqliXBNNc="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/1.6.10": {
-   "pom": "sha256-91ryF83Y3Z4HseDgGAhKMgkqCRo5C3P+qmV+xE5c8JQ="
+  "org/jetbrains/kotlin#kotlin-serialization/2.3.10-RC/gradle813": {
+   "jar": "sha256-Nvm4Ji72jkwez02iLT3IDAL7nWYK2N9ZKRi1SJ9IuDw="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.0.21": {
    "module": "sha256-b134r2M2AKa5z7D8x2SvPVEZ83Zndne5G2rugWsdMKs=",
    "pom": "sha256-X0As+413MZW5ZwUBJMnom1+EsXJGThiUkpeJv1xMLyk="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.2.20": {
-   "module": "sha256-ND2ZRn/LRNPvsSorpwNmTKQ/Oj8m//k8jTGyJoOttX4=",
-   "pom": "sha256-/Xicsy4kEOzGg7hzn3t1AD0J2jMzDD+KZcJp22svbHU="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-common/2.2.21": {
    "module": "sha256-P/20UaotMU/nJjeC036r3c+LlBvLlA/jGSrAGmK1f3s=",
    "pom": "sha256-YY3DrMdzRaytwwwN7viloOYD+O7zr0LldvBYoXVMLHw="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-common/2.3.0": {
-   "module": "sha256-/pAljbcTNVWBoBZDfQbAKdBpwgu93uE02R5LiHBz108=",
-   "pom": "sha256-J+2DQuBLgcqy0aP512D06/lQmG9n7Eme1y1cw4d+6NA="
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.3.10-RC": {
+   "module": "sha256-T7RK7JIrF+ytx62EMPj7cc0Cs0ZPLzNoPUEnau3/vPw=",
+   "pom": "sha256-aNb+8ejJzL7tNa7xZvY3SFDf690TNXpwDjKANiWDF7E="
   },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.3.72": {
    "pom": "sha256-nVoT2avDNEXhNm0livCnfkLwGUWs73wJF7nVOYVOL84="
@@ -3229,9 +3302,6 @@
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.5.10": {
    "pom": "sha256-BtEZ8p4iMjNxAX2mfRDHShVrFfINnIIRalf+4UVMbGg="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.6.10": {
-   "pom": "sha256-Q6ZJ+nN7+zX6SvTm3jPi8IpdGRBNdYLqQNvNK2N5Csw="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.7.10": {
    "pom": "sha256-WStSUvAY49vv7KGlNf0jFd2ny5573loG1rQZzzZD1H0="
   },
@@ -3255,65 +3325,60 @@
    "module": "sha256-23jfCCg1kctnyLnSeWEJ61K2CI1N/hArVF8gEYJJcT8=",
    "pom": "sha256-RUulB6PTa0rCU99t+W+HOb0m6hnfPzMrELE/LFcV94c="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.2.20": {
-   "jar": "sha256-iDbM/9NYX63amQEkSyDUKQHS881YEFjYQ04v+rzzo+c=",
-   "module": "sha256-yRj1IU0CGnLjdn8nVul9EDpSbgTxQj2jZj79+1hH25U=",
-   "pom": "sha256-SosIbmQxvPYjY39Ssv8ZLhrbkTg4dC5cDupwqN7kKcQ="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.2.21": {
    "jar": "sha256-ZVij0jPaVqIJNLMhWfnbX4btWBbvCY94osIj3Gq7ed0=",
    "module": "sha256-v7xlfd06jjfkyK1BeWjV6wsLFxyfzkj5YsKtMu5DTCE=",
    "pom": "sha256-zzH5IxlsY67ezQpXwkJpvTcCpOR8C/C9ZLWtpd5SInI="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.3.0": {
-   "jar": "sha256-iHWHyRcTJQrVL+FK2RZtBCwzg1BJiQ6UN/NV/8WhlbE=",
-   "module": "sha256-CRCoo7aWD8eSxFxWqR18Oj8mKG8DKVVUtRnP83h1baI=",
-   "pom": "sha256-TVJW0+SETmVrDKQF9jUNbyF5XCQ3WzRSUmxUZ92ZtaI="
-  },
   "org/jetbrains/kotlin#kotlin-stdlib/2.3.0-RC": {
    "jar": "sha256-zDONZbvslLcwNvfDw6X28JrocFuVwPkg7DKHtGtolNM=",
    "module": "sha256-j+uBo/Q5DDNtB8a3zz7kVQHpwF5zupBFU8UeJImo4VM=",
    "pom": "sha256-CzqjTUPuhrPkYkLJJbw7UMW4SjzHXM9QqERPEhDJeLI="
   },
-  "org/jetbrains/kotlin#kotlin-stdlib/2.3.0/all": {
+  "org/jetbrains/kotlin#kotlin-stdlib/2.3.10-RC": {
+   "jar": "sha256-4Us9r+qItT7RnmGJrrk7R6Dy9+oM/C1YTxXJIm644N8=",
+   "module": "sha256-duvnZkoVTiGGqlyQfWUQOvdt10krfhfHuVLWyC/6vPU=",
+   "pom": "sha256-Wm/ZBaOjA6O6LORh8weetL+pK2j/3Ye9L1Zag6L93v0="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.3.10-RC/all": {
    "jar": "sha256-8tQNQce+hFtMQsSM0wFI9oNm6QnfgiBJo96d0VLUjAI="
   },
-  "org/jetbrains/kotlin#kotlin-tooling-core/2.2.21": {
-   "jar": "sha256-dAFOxPPveM59p+Pmlk8sUmoxIdXFj++MopeeXzRFgvQ=",
-   "pom": "sha256-3TPmGTLBut893oXyBPY0yABL6WQnw6HKiGbMAR1xHfo="
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.3.10-RC": {
+   "jar": "sha256-NnFCeBKZvA+RIMHe7A5ik0oa+ep/AaqpxaU1TcXY19k=",
+   "pom": "sha256-JP5o1+ZtHKA6rzslyx5nPzE0F54G3Q8K0rQyaxCREyo="
   },
-  "org/jetbrains/kotlin#kotlin-util-io/2.2.21": {
-   "jar": "sha256-JmqkAmoQb1n878PxUXaIcK+RzvFeQBH6wKofH1Z9SfQ=",
-   "pom": "sha256-67UM9Bx0RJdvAsL5FbQXMlcsXzmUplgciOZN4LmY970="
+  "org/jetbrains/kotlin#kotlin-util-io/2.3.10-RC": {
+   "jar": "sha256-85zCXVt0ew16z7LloMQdTmhgCzwUyPnYF1dFmowN06o=",
+   "pom": "sha256-dvRuzCGOmDpVggzpv19r4OQfMybphgof78Ac8TCVeqI="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.2.21": {
-   "jar": "sha256-AiuVo9/tlJ18LkeCC82YNu4Fe3IVE/dzNh5DM/bHb4w=",
-   "pom": "sha256-87Mj0f6eM9x+nF7XfzBSg//WN4FdiMUHlFQRvXqiow8="
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.3.10-RC": {
+   "jar": "sha256-F5RtyxJvTAKbBMWPZuWEGWHIotdmmzNAawMYuG4Rozk=",
+   "pom": "sha256-Oh1stYsPFWVlEQgZqH7UgCf/9ur+0mtsddvwea/mJMo="
   },
-  "org/jetbrains/kotlin#kotlin-util-klib/2.2.21": {
-   "jar": "sha256-VUAKkX5rmEphl+rni1tS7b3yzW4KfDhD95VEgbr7JD8=",
-   "pom": "sha256-o1Lf02Uns67w98DsZJDeydX8m+xPM02ETK6U+BdD3zA="
+  "org/jetbrains/kotlin#kotlin-util-klib/2.3.10-RC": {
+   "jar": "sha256-zouAWu/Ew6lisLp4yxazkbNlSRmITmNAHpd7FrSk4E4=",
+   "pom": "sha256-pNM8UlXGdRQw7tXhNQv6K6v2lqoMaPFXp7kRavDyo2M="
   },
-  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.2.21": {
-   "pom": "sha256-i0EDzBQS64OKM8NrDlxuY70MrOTDCrlljzhh5B/Ag4k="
+  "org/jetbrains/kotlin/android#org.jetbrains.kotlin.android.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-RPk6NOdro4zqZt+rMwWriAZb90ojO0YVKn++mVU2Zag="
   },
-  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.2.21": {
-   "pom": "sha256-jTssupDIRXwA42aes07fjbIIb4NJCARRNWnG7Me4VIs="
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-JVZxwvAfoSnAol51k+JJ0BTKj/zYrR7JGA3+Uakb+kk="
   },
-  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.2.21": {
-   "pom": "sha256-3DTtr2LH4puJEpu7pTGVMQj+EpSDnU9+F7TPr8rC9bo="
+  "org/jetbrains/kotlin/kapt#org.jetbrains.kotlin.kapt.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-yc4p+UOup6MUzlArhi/Haf/YiQf7RbelABrAdzV8jRs="
   },
-  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.2.21": {
-   "pom": "sha256-mRp/r5xkHFcLwnLSpow7SRqIueC3/tIcdJpQv7QKEqw="
+  "org/jetbrains/kotlin/multiplatform#org.jetbrains.kotlin.multiplatform.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-liqwPSNUX9DisWPSEHlNZj/3ggUlfdueXvF+C5TrFdQ="
   },
-  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.2.21": {
-   "pom": "sha256-0fwN4JRCZQ2DMX8CyENaMSZ1FaVyDWWp+hxvg654oAY="
+  "org/jetbrains/kotlin/plugin/compose#org.jetbrains.kotlin.plugin.compose.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-R62ei4TUgM0xGAYhN+b/RSM/nEGuEptuLFwm0BEP6IQ="
   },
-  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.2.21": {
-   "pom": "sha256-PJzgxlLnTOk6gix8iVjRZZnw8M/+uGrSER5vg8hN7ZU="
+  "org/jetbrains/kotlin/plugin/parcelize#org.jetbrains.kotlin.plugin.parcelize.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-2XuDKpzPsFN/JPiZ71oFtyBrp1w9Sf5JVtuPlWi0DYs="
   },
-  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.2.21": {
-   "pom": "sha256-ylCy916qt00lJUvw9se9LYQStjG+Rnxh0SVNk6cVPe0="
+  "org/jetbrains/kotlin/plugin/serialization#org.jetbrains.kotlin.plugin.serialization.gradle.plugin/2.3.10-RC": {
+   "pom": "sha256-wt573GKb3/EQRojmkC6Xm1e/CMgAfQQSE5plLNzT5WQ="
   },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.23.2": {
    "module": "sha256-9frJHDc6AJjlzK5iIeibtxoUkM9qiUnuNI1G7hyo06Y=",
@@ -3422,58 +3487,79 @@
    "pom": "sha256-iBoHz8YixkJPjy675W0bZLzLqjqLs43i5MCbTpcR/8g="
   },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.8.0": {
-   "jar": "sha256-PagF6dov88sRn3RNzRHeahjjKluTNRjxdBi6V5XPp3U=",
    "module": "sha256-LQKSG80vxBFFHMHvS8M46niUgzhq9D0fY7KYzpFP6aY=",
    "pom": "sha256-HOhkNWaxjNIWBwGyYa5DIJoyoqsOmAcQJm+RQPJW8iI="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.8.2": {
+   "jar": "sha256-PagF6dov88sRn3RNzRHeahjjKluTNRjxdBi6V5XPp3U=",
+   "module": "sha256-zLwAxm9EwR025LLI3him8gFK409V2vIarbRpXuB5qjs=",
+   "pom": "sha256-FRY1+uo9dZloCkuDrXiLcAAmFtXFdnSdh+RNgxM3iQU="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.8.0": {
-   "jar": "sha256-g0mATPWbsOhVOZ0C972+oRBKQo4zd36XG/MdG70lDT8=",
    "module": "sha256-Nw3ClkvQ6ajt1xFYBBEJ07c4e9hqtoTEXsR+a+iYDxY=",
    "pom": "sha256-tQDMgM5ypof7aYWm2Z0ahw3ikW7SoAgpUl5PtWBmOkE="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-bytestring/0.8.2": {
+   "jar": "sha256-g0mATPWbsOhVOZ0C972+oRBKQo4zd36XG/MdG70lDT8=",
+   "module": "sha256-Rr6OR2rNrlReNYRmWuWDzEqYr8YU6Ms9DGTI1Puvk7o=",
+   "pom": "sha256-VNISwY3EmqVjNq7MgqP2u09ibxRiS0xZ3WQQifP15e0="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.8.0": {
-   "jar": "sha256-YQdwzIVe3xxX2fzXxp/QQK9Xra+INFBfkYBd5oB4PRM=",
    "module": "sha256-iwARgP4DhhHnx8R3y+psA1vod1U68IC8nXcXvtx8clg=",
    "pom": "sha256-lxbMNmw5CB2vEU/KHNLzkUzhB4mgG2rK8Hrb//YTbC8="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core-jvm/0.8.2": {
+   "jar": "sha256-YQdwzIVe3xxX2fzXxp/QQK9Xra+INFBfkYBd5oB4PRM=",
+   "module": "sha256-CwPCv3wseY6naj73f/gPOYVNOFhBsefR/jbFxQpRXd0=",
+   "pom": "sha256-4gGfv0x3cnzBGQLazKfnHBBtW/ALFBrnUqYZjakVscg="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-core/0.8.0": {
-   "jar": "sha256-KAA+vl98bQrGW53+o0RziH498p991fkEpF2WxCELZ8I=",
    "module": "sha256-m5KKLT5wpVBAcOFrHgW9wkdDdEyzxtXBegfOMS/R6q0=",
    "pom": "sha256-Kan8XPxgjhJBdvbJmzLL5HhBj3ypws2SRgFNLDKaql0="
   },
+  "org/jetbrains/kotlinx#kotlinx-io-core/0.8.2": {
+   "jar": "sha256-KAA+vl98bQrGW53+o0RziH498p991fkEpF2WxCELZ8I=",
+   "module": "sha256-5HEw0i3rmVYcjoMa96o4FP0ZjjMKCm0RbFIVN2j9ocE=",
+   "pom": "sha256-yXvIo+dC1U/J2Vp2EfeXDYVTrM4zvhdfGnyCEK5sGiQ="
+  },
   "org/jetbrains/kotlinx#kotlinx-io-okio/0.8.0": {
    "jar": "sha256-00FhmMBP4ikvd0oCE8ZybRuW2XAbFQzu6igHjlYR5HE=",
    "module": "sha256-WxIHIWG6Z73bgp28/qneMEBQmZHj8gmSSnJruX6t2TE=",
    "pom": "sha256-aZ8bfS3LKZQyfr8HLpkxubZ6d3RstrSTarj7QMmYz6E="
   },
+  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.10.0": {
+   "pom": "sha256-Lpc+Tfw7xjjdLmg9qVncK5eSMpe/O49gx/8A1h6sOwc="
+  },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.6.2": {
    "pom": "sha256-ew4dde6GIUmc+VQwyhL9qjL0p/kg1cMBv+lfoYfyczc="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.8.1": {
    "pom": "sha256-APNVWudiSFHGfbEsMIvJziauMnzw1yR2akAeW6AGCMc="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.9.0": {
-   "pom": "sha256-bX/zZcDvHNN2+1SxoWyAoh7Vj+tGwz80ULbPIuKxNT0="
+  "org/jetbrains/kotlinx#kotlinx-serialization-cbor-jvm/1.10.0": {
+   "jar": "sha256-mNRixiwB6UAFBO+raJdOvzHa0e2aJeHEhsibkgJSZVA=",
+   "module": "sha256-isqQhnopq/09yh9177EzUjJLOjikCoOih++pB1DHIfQ=",
+   "pom": "sha256-m4U8NG9O296gUtbSgSvJdWnW1t3T0LIa/nR+vpJ+1P8="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-cbor-jvm/1.9.0": {
-   "jar": "sha256-5F8y8NgOEWRZPPz58ZB645hxCExqoI5JrMLo4i4dk84=",
-   "module": "sha256-p2T3qH/cndhDT+tKU1Jx6RbTbRrnlwdWdZBcSqQsxl4=",
-   "pom": "sha256-iN6S2cWW2Ql3OwIZD35qyLYlm+Fj/tDBfLAmML8UJeI="
+  "org/jetbrains/kotlinx#kotlinx-serialization-cbor/1.10.0": {
+   "jar": "sha256-n6+9JFPu26c7+0G21bDy5FvqQ+1d9xFHoUYkeIZgAYQ=",
+   "module": "sha256-y49DFvhXlYj07ePEWnI4By72Y5TNomdFdx5egxVoYVE=",
+   "pom": "sha256-IxuAvu/8veKwuRW3jR0a36X9LYN9nOcuT+7/aFfxuLs="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-cbor/1.9.0": {
-   "jar": "sha256-Cn6OuNtbI5Mfd+2wyMwvBwQ8OjVJRlDD1y28yAfwRzM=",
-   "module": "sha256-uMMMi+ontK+O6ze1MiM5j4XIFWZ0UbXpJcDQipgyatU=",
-   "pom": "sha256-WjRfczbaDdI9ehpAy0msOt8y97kR6zZzCY8/aCsA9Oc="
+  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.10.0": {
+   "jar": "sha256-FNbyfOKPYevEpRbVYvkRt7wBz75Tl/uITEXqDbBExjU=",
+   "module": "sha256-7tVPsrYUrZV8CP7iDeZeAK1dVs6jkORLpgorhUKBtgw=",
+   "pom": "sha256-XEwMgBAEK39UKrSE3qijaHuWwglE5ywGPqwWonOa2OQ="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.8.1": {
    "jar": "sha256-NWW21NeJv3BoPEVWaUQof8HY3HXCPZi9h9AQWcx28rM=",
    "module": "sha256-++GdWIrX1fZGZmaCA0/0Tglo0iBx/mzPn5ngPHpe+lc=",
    "pom": "sha256-RGZV6NQ4KL+7OHzp0VGpNxowkrSLkJ6AYGtT/FiXnig="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.9.0": {
-   "jar": "sha256-Hwr6FyEQ5FpyMe8bRK6P2Eweuv+W8/w61o74xIEgtZw=",
-   "module": "sha256-cMh+MWGSq3cpqmOZIgKQ98jZ/dTZNC3J+cDkKFarNG0=",
-   "pom": "sha256-hxkNQ05icv7WBa8PztFfa8CC2KVQQMUZjm1LLWovysI="
+  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.10.0": {
+   "jar": "sha256-GusvzLoLU4n9beyBWmjVmPlqPRK8mUt0t/snozl22sk=",
+   "module": "sha256-pJJxm8QF9QTg2EjzTpQfL5RvgntHhzayW6nGlwjZyao=",
+   "pom": "sha256-ZCi5KEMl0zYxmSHrBY71Fd8BzY6O9s3BNB7PqO9rNXQ="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-core/1.6.2": {
    "module": "sha256-arz0gTrJTfA3AS4xZzaKNEUHD9+OqyHQjYhtTtnC+2c=",
@@ -3483,39 +3569,34 @@
    "module": "sha256-eL3oMFSUrxs445ZrUleskINAFkk/i60hm4iGx/vbJdU=",
    "pom": "sha256-Rz8Ko+Sheqt4YNykkNxC6rthJPHSlT5qmVoIcX5QxxQ="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.9.0": {
-   "jar": "sha256-ecpZ3uVj+c/AXmZzvUDDyUAgn8awUAZ+9+bZ2j7rslY=",
-   "module": "sha256-jNEYEwvyIIAgKeI5l0oz0nL00COlYQ9Vfs5rD4mV+J8=",
-   "pom": "sha256-lTt2Dcs2Ooqgz+X5GMPd0SRmh4XZGKw/QAsZGZasrJ0="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.10.0": {
+   "jar": "sha256-rx4+Ho7jF2Ro4exynfhTsgZgcd6UqExBKtn6E1yzfzo=",
+   "module": "sha256-pf5GHIQaWLDKWZaUF8ZaWe9wWHzJw4eD3ox4sKP5UMg=",
+   "pom": "sha256-eGypyBw8fsU9kkuyNqAI8hTCwJbRMX3J97N47NEP1c0="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.8.1": {
    "jar": "sha256-h2nlZHVX43AJGcMtUI9cXa1TxdgjTNEIRjVPvP8UqiQ=",
    "module": "sha256-uZHLSTQAwdlgut+oYhcVjGN+XsqIgbIM0BJbtOz8+DE=",
    "pom": "sha256-1mXWtB/gWPZmpvOGrS5JzBAe+P0u7+/vy8ER6R7oJDY="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.9.0": {
-   "jar": "sha256-2UzDTK45JGoa90/aY/nEgSzhIhbvZB1fo7u7U5ppItg=",
-   "module": "sha256-u634x2urP82I/ORbO7tj37FIfzgCHhvdg7+5MQ735po=",
-   "pom": "sha256-azQzwqqesmYo26vxbJYzTKqzD24HcQ0Q7n+HkGznMN0="
+  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.10.0": {
+   "jar": "sha256-yz8mTAT37QVol/hh96WVn5vapDHkYU2btn4oMmwK/Eg=",
+   "module": "sha256-yfNeuGIPLTiZoFgoXEF3NciVbu0rGFO+2jrBPHeCuMc=",
+   "pom": "sha256-+uXntE6iGb3qzoSlC/8y06x/bdGb5KjiRTbhgzxUoNY="
   },
   "org/jetbrains/kotlinx#kotlinx-serialization-json/1.8.1": {
    "module": "sha256-f33wBUM932BPUqq9avsh65YJMZfLS90Hk8SEydPEtnU=",
    "pom": "sha256-x3AMmcg94CtGVBo9fktps4h0m3wPV9zrRU0UPyzYens="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.9.0": {
-   "jar": "sha256-8NRkNgU2KrFYwRsg9si+FyYCO7kxuerV/6WhTiM4394=",
-   "module": "sha256-T8E+xBK3uaIToX39qjNkV4Ab4W/BZa2GsLcxT9CW5ww=",
-   "pom": "sha256-mUGX39Wqub9VhVbCFW/eIoK6b8OtR/RmoIznk1zPR2Q="
+  "org/jetbrains/kotlinx#kotlinx-serialization-protobuf-jvm/1.10.0": {
+   "jar": "sha256-Vj2JacPqx0BXyle5XuKusOTg7A9EQjTO8PkIqA+muww=",
+   "module": "sha256-QFZDNFqz2ZqUZZvOv0rvgAboOtA7btrBXq66PJa4ERg=",
+   "pom": "sha256-R9a+2NMlcsyjktowOeuNBo5IEnRFEpiOT7wDWTYQldA="
   },
-  "org/jetbrains/kotlinx#kotlinx-serialization-protobuf-jvm/1.9.0": {
-   "jar": "sha256-VVA1IFrRohJUtJ/Wtd2+atGrtce6uiRCWL11j4Boe8o=",
-   "module": "sha256-p/t741TYikH7SYLX67JhwMBVlnV1vihfqaZZIOcPw20=",
-   "pom": "sha256-fZIz7eXK8jgiBAVsevV7Bdfwc1qL7C49KwdMeeBzyGQ="
-  },
-  "org/jetbrains/kotlinx#kotlinx-serialization-protobuf/1.9.0": {
-   "jar": "sha256-ib3UlPnQyek2J1fAAfnt8LznqPFv9sKz98fqVWMp0XQ=",
-   "module": "sha256-mwFJcOIvn6AaDZtp6Hnc08FDY7cZxIn/T4IV/wNAyk0=",
-   "pom": "sha256-fGITTg4BarB1VpjDWLOZAXsIikBFkj7K/rI9CL4yQEc="
+  "org/jetbrains/kotlinx#kotlinx-serialization-protobuf/1.10.0": {
+   "jar": "sha256-fGSTHZr7njzsJTBt1+n/AGkFjbGdn3+jz7lhJD0PZzc=",
+   "module": "sha256-P5j9AD7azty/SCtgHTy8ZxnpXE7n9vspohlwkUkJjIw=",
+   "pom": "sha256-kVpAWb16DNBtGkid9T0u8/V992N0ABl0Dr13l8Un6Yw="
   },
   "org/jetbrains/runtime#jbr-api/1.5.0": {
    "jar": "sha256-ZX7efX+OF1yQmyPKoQ/NTUpREwT9k4qpzIRXtDeJUNU=",
@@ -3525,10 +3606,6 @@
    "jar": "sha256-ja8onspL0RRHxaR7i7+u4Ef6uxQ3tDPpqeJ2MElor9k=",
    "pom": "sha256-r7uncDqPq0GkQgmn7vTKLKyBTKJ6BF1g0O4zywk5Xjs="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-linux-arm64/0.9.37": {
-   "jar": "sha256-g6/lqb8hMqY+NbxNWR6DpADevOupbmjkHpBSp1pZb3M=",
-   "pom": "sha256-SpNrH42I+Q42Fa+7Yu4Rys10/uPKqlq7STr6mrPAOcg="
-  },
   "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.9.4.2": {
    "jar": "sha256-bi6GlwC5lL5fRjFIDmdTNXmXETE0iyrlUjbddNJyIWE=",
    "pom": "sha256-k6Jnui8eKqWK/PvEZXpogmQnbXPYBOI1pzhcO1lEVMk="
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index affd683a2b1a..1d13a99e6732 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "2.1.0";
+  version = "2.3.3";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20260102.2";
-    hash = "sha256-LmK1FnMd8udAfkfe1QyJd0kVSUfs1xAmzTiz80USlpo=";
+    tag = "r20260125.1";
+    hash = "sha256-ALVf0ECUSxXFS7U5fxn6X10jSHf7tBk7cYm2/+Bk5HE=";
   };
 
   postPatch = ''
