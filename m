From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plantuml: 1.2026.8 -> 1.2026.9
Date: Sat, 24 Oct 2026 21:38:41 +0000
Message-ID: <578518.patch.718213fec3ef@nixpkgs.nixlore.dev>
In-Reply-To: <578518@nixpkgs.nixlore.dev>
References: <578518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578518/commits/718213fec3ef9b49177729aa3ebc304b83643884
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml/deps.json   | 1161 ++++++++++++++++++--------
 pkgs/by-name/pl/plantuml/package.nix |    4 +-
 2 files changed, 823 insertions(+), 342 deletions(-)

diff --git a/pkgs/by-name/pl/plantuml/deps.json b/pkgs/by-name/pl/plantuml/deps.json
index e9cf68803168..03d7cbf00f94 100644
--- a/pkgs/by-name/pl/plantuml/deps.json
+++ b/pkgs/by-name/pl/plantuml/deps.json
@@ -6,6 +6,13 @@
    "jar": "sha256-fUGEz4kfNZ7nIJWkzhy5zY88Z2Z23+cW6on6tNDm6VM=",
    "pom": "sha256-bH6VO09at9+Uppnum6jk7NneKghLcombV2R6I3WJhqg="
   },
+  "com/google/code/gson#gson-parent/2.8.9": {
+   "pom": "sha256-sW4CbmNCfBlyrQ/GhwPsN5sVduQRuknDL6mjGrC7z/s="
+  },
+  "com/google/code/gson#gson/2.8.9": {
+   "jar": "sha256-05mSkYVd5JXJTHQ3YbirUXbP6r4oGlqw2OjUUyb9cD4=",
+   "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
+  },
   "com/gorylenko/gradle-git-properties#com.gorylenko.gradle-git-properties.gradle.plugin/4.0.1": {
    "pom": "sha256-dUJSxXO7BhZhM6WCPR79E0pCptSr1Ue2MRbei5lRX6A="
   },
@@ -14,96 +21,238 @@
    "module": "sha256-odP1Wo5FZ29u3RbZV+PJZhFwMbBowcX6bVoOjgYFj/E=",
    "pom": "sha256-g3hMiCuNZ54y7T9KjrFNLyxQWYBKd0oCKqOICrWJE1Q="
   },
-  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.11": {
+  "org/graalvm/buildtools#graalvm-reachability-metadata/1.1.14": {
    "jar": "sha256-aCpHXQmzrBFSZysvcGyI9UtgSPbIijOmll973yTagEo=",
-   "module": "sha256-TZyn3emExcbljYcXb0y0/ViEukxQv4iaehTUATRXtjQ=",
-   "pom": "sha256-EGVg6LcZ2x+He6IgFj0ztWQayvPnhc0WQhYIeroDkao="
-  },
-  "org/graalvm/buildtools#native-gradle-plugin/1.1.11": {
-   "jar": "sha256-0D8gE1vLU3hrCnYR1r8bhDaYoLNOhnaTDFUcSP5irIA=",
-   "module": "sha256-bTb2k/WSHkAXflY6qWXHDqewFDtR0rDCPjUoML3NI6w=",
-   "pom": "sha256-wFyquUzYZ/zpJdQBRxT1Qj2+SQKC1xYPRaE+5mKhYaU="
-  },
-  "org/graalvm/buildtools#utils/1.1.11": {
-   "jar": "sha256-B2/Nsnf/6wvCuSH1IRAsJI+g2S0WPrZtOKwyC6TLlIw=",
-   "module": "sha256-Wr0VvYGBGQGGMiC91saZ+z5PCiphidDtDX7e/b1vdXY=",
-   "pom": "sha256-qhxjlIeK63nmf9w+guNrUad9ZwNwFaV+CVOvAVoSBMY="
-  },
-  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.11": {
-   "pom": "sha256-sY8piGRlNQc+c7Cu7b12Ayhigr5xvA+Yq4oV5baaWJs="
-  },
-  "org/teavm#org.teavm.gradle.plugin/0.14.1": {
-   "pom": "sha256-YVfRIq/uwUBl8UtUIyZGL+4dAABSMDrwgEQa5Yh+FJo="
-  },
-  "org/teavm#teavm-core/0.14.1": {
-   "jar": "sha256-3oA3tMsBADlF4u2OZRZBwzCDXpg2iniQGfgrMi8mFRw=",
-   "module": "sha256-KT4uRTrPYM9JImaMIw7Mc+SfZuTM0Hn6Q6ug/sBn9Ro=",
-   "pom": "sha256-aUBp9+dGbL/nO1VXtW6vjHtCZBKTCzjbYKAaA8e1taw="
-  },
-  "org/teavm#teavm-gradle-plugin/0.14.1": {
-   "jar": "sha256-EVjhVUKhaY0oR/TUwD/lu4G23d4XDHoxvwTfWujY8r0=",
-   "module": "sha256-LRmB0FFWH4L4CaCjf6QOJWR+BJSHkCX+8mcJ1SYhPik=",
-   "pom": "sha256-/ixgitAuEy88N2AAOJzX0vnBArIZ7jXCX9pKmIecmeY="
-  },
-  "org/teavm#teavm-interop/0.14.1": {
-   "jar": "sha256-upXYA0njuoQvb5z8g0GEsCU9/Df1yuEQt+SNc9L6iJI=",
-   "module": "sha256-8BlzH7ekA1WJGQTKS6nPTZu9bF73RS/Mj/vxV0ucfH8=",
-   "pom": "sha256-78eIv942aMUSE75hwCQ3J9nU7mS3QJ3UaEqbSi9aGnU="
-  },
-  "org/teavm#teavm-metaprogramming-api/0.14.1": {
-   "jar": "sha256-9xiMsljGr7abANjT1Gye7HODaILN00fxekCdDqpUjnQ=",
-   "module": "sha256-hTCUbP02Spo00OuVggA6ErVyG9UVvHEoQ2Vvu/j1Yuw=",
-   "pom": "sha256-LGwXoKU/0B2htARKTuIOKB/z+hVPDkWVy85QQOJ46tk="
-  },
-  "org/teavm#teavm-relocated-libs-asm-analysis/0.14.1": {
-   "jar": "sha256-a7XvYqsA1VcGHZsE3EVx9xH74R0zl4PlUCmze3XVFZw=",
-   "module": "sha256-CBV1MUloSB9FNTAsrvEjKELEM3LrIu9GVukj2s7qYKc=",
-   "pom": "sha256-5oXqJ4U8MzWbiXocI63uOqYHPYAsyustER/wfaIkeJk="
-  },
-  "org/teavm#teavm-relocated-libs-asm-commons/0.14.1": {
-   "jar": "sha256-1JaFaB21A5B18v3gFWjyu23xSpnviNObKd+OcB4S4UA=",
-   "module": "sha256-h80cvLS6cJhMiBHL/q7CHpNm8CnUp/demDPYERjvpv0=",
-   "pom": "sha256-F9e10q0Fm4+6u9Sw0mMAKFY9PUTgjOB7Wti2W9a4JA0="
-  },
-  "org/teavm#teavm-relocated-libs-asm-tree/0.14.1": {
-   "jar": "sha256-a0df1iuN3t+ggIwMQSwxHwAKgKExI7a6B/XaUxFk/Vs=",
-   "module": "sha256-XicXlMxUJZuCoVDknEE7CsXmnmO7A8IPNlx8rRovWuE=",
-   "pom": "sha256-u7NK9tOrUveqb8Qmk76Z5/QaGI3Nwc0nV6F5Wg5GLfc="
-  },
-  "org/teavm#teavm-relocated-libs-asm-util/0.14.1": {
-   "jar": "sha256-pBJHyn8COVlxK+DnE9Py9Wh7Tf7aaxErLZdklNUs3Fc=",
-   "module": "sha256-eTkYyyGiJsQc+0xaGiZHn/ztUwWjtWHvuYFEUYviMqE=",
-   "pom": "sha256-wrqSXL4ytoeyNM8c9cGnDP6B2K+a4WM2bdXWW+5X/7c="
-  },
-  "org/teavm#teavm-relocated-libs-asm/0.14.1": {
-   "jar": "sha256-QASW5GPd3YeP7SubJaZt7KISb3G7aOQfgiRLQxUAYBg=",
-   "module": "sha256-h8d0BMqaTGe9p7qYQlAy2uYcIx/vO2jsJLC96waab4A=",
-   "pom": "sha256-gpnvOX4BQgna49o3xVz/L/akAQOSSSy6nICCh5H8CXg="
-  },
-  "org/teavm#teavm-relocated-libs-commons-io/0.14.1": {
-   "jar": "sha256-XhpmaUikDa2h0/vOQVA7rWzoYDVmK/ExyN8iezCFmnk=",
-   "module": "sha256-/R2LAYyja1/oUiuvXz4LkkeUee1AvaU9Vjmqv+O6oH4=",
-   "pom": "sha256-6N/vHwVnFEGDvsXVrBlJ/GOFS3z/hXbZ3Gh7K6OPM6Y="
-  },
-  "org/teavm#teavm-relocated-libs-hppc/0.14.1": {
+   "module": "sha256-021TUaJMfAhrcJsfhtTzakIPVHb8siRqrPacB8pPbFI=",
+   "pom": "sha256-ZnAtqFEuQhBR5mXSo3K2o+d5MsORAt4ardAiBR8OR6g="
+  },
+  "org/graalvm/buildtools#native-gradle-plugin/1.1.14": {
+   "jar": "sha256-UU81p2yOq+LA7GZoNR+QNgYn9kJYyoKkc/4zCzagQW0=",
+   "module": "sha256-/d1eJP7GYLqbrlD2x8VGb9QABrzWnuM8ON3nGsS+AlY=",
+   "pom": "sha256-pTjnmsPBRmjBed9HlzyvAnc80sL5WAm84UheZHXwXxY="
+  },
+  "org/graalvm/buildtools#utils/1.1.14": {
+   "jar": "sha256-3TsYAlSpCQ/PfRqvMHQ4iWRe4FeUhG5j2nx6ob2ykqk=",
+   "module": "sha256-Gvfsl5H5ksekoJgytz7rPyAoNg+MaFqA/3cdwwEIOgw=",
+   "pom": "sha256-IFgf1ZYpKMeMBz0VQsGR9DGCPEUaWfiYklsSGdIkWxo="
+  },
+  "org/graalvm/buildtools/native#org.graalvm.buildtools.native.gradle.plugin/1.1.14": {
+   "pom": "sha256-nYnPhoXsdozTtq2Si5ANI1TTrcCLyW2Noa5Dv1FTWbw="
+  },
+  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/5.2.0": {
+   "jar": "sha256-SKlcMPRlehDfloYC01LJ2GTZemYholfoFQjINWDE/q4=",
+   "module": "sha256-fxo3x8yLU7tmBAqrbAacidiqWOJ/+nH3s2HGROtaD7A=",
+   "pom": "sha256-uB9ZcQ4lOEW0+Pbe27BWPWfD5/UPg7AiQZXjo2GAtH8="
+  },
+  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/5.2.0": {
+   "pom": "sha256-pXu0ObpCYKJW8tYIRx1wgRiQd6Ck3fsCjdGBe+W8Ejc="
+  },
+  "org/jetbrains#annotations/13.0": {
+   "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
+   "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
+  },
+  "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
+   "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
+   "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
+  },
+  "org/jetbrains/kotlin#kotlin-assignment/2.0.21": {
+   "module": "sha256-8638yrZURNtqqzwNfSVoZG7AyS8kWCh/KLKu5POXNtw=",
+   "pom": "sha256-QBfCQqfb3Oca6ApXB7S/OyOoIr8jpodahFp7UTYhzQ8="
+  },
+  "org/jetbrains/kotlin#kotlin-assignment/2.0.21/gradle85": {
+   "jar": "sha256-USUeNCELiNTJCAXKZS6Xe93IR4OkVAY5ydIQkJhbrOY="
+  },
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.0.21": {
+   "jar": "sha256-gBILdN8DYz1veeCIZBMe7jt6dIb2wF0vLtyGg3U8VNo=",
+   "pom": "sha256-/iTcYG/sg+yY3Qi8i7HPmeVAXejpF8URnVoMt++sVZ0="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.0.21": {
+   "jar": "sha256-j8orSvbEzyRWXZp/ZMMXhIlRjQSeEGmB22cY7yLK4Y4=",
+   "pom": "sha256-zL2XaTA2Y0gWKVGY5JRFNPr7c9d4+M1NQ588h7CQ9JQ="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.0.21": {
+   "jar": "sha256-n6jN0d4NzP/hVMmX1CPsa19TzW2Rd+OnepsN4D+xvIE=",
+   "pom": "sha256-vUZWpG7EGCUuW8Xhwg6yAp+yqODjzJTu3frH6HyM1bY="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.0.21": {
+   "jar": "sha256-COYFvoEGD/YS0K65QFihm8SsmWJcNcRhxsCzAlYOkQQ=",
+   "pom": "sha256-+Wdq1JVBFLgc39CR6bW0J7xkkc+pRIRmjWU9TRkCPm0="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.0.21": {
+   "jar": "sha256-Nx6gjk8DaILMjgZP/PZEWZDfREKVuh7GiSjnzCtbwBU=",
+   "pom": "sha256-8oY4JGtQVSC/6TXxXz7POeS6VSb6RcjzKsfeejEjdAA="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.0.21": {
+   "jar": "sha256-saCnPFAi+N0FpjjGt2sr1zYYGKHzhg/yZEEzsd0r2wM=",
+   "pom": "sha256-jbZ7QN1gJaLtBpKU8sm8+2uW2zFZz+927deEHCZq+/A="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.0.21": {
+   "jar": "sha256-W0cHoy5GfvvhIsMY/2q9yhei/H2Mg/ZgN8mhILbcvC8=",
+   "pom": "sha256-P+CLlUN7C074sWt39hqImzn1xGt+lx1N+63mbUQOodg="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.0.21": {
+   "jar": "sha256-Uur1LOMDtSneZ6vDusE+TxNZY1dUPfqDHE1y0tYxDlA=",
+   "module": "sha256-z29dNExVVVS/rGQFHq0AhcvUM4Z2uqP8h7UD6eSrvjQ=",
+   "pom": "sha256-gV5yqZ4ZFD1mLSTkYlKlnOdWMC18W9/FlIF9fMexI3g="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.0.21/gradle85": {
+   "jar": "sha256-Uur1LOMDtSneZ6vDusE+TxNZY1dUPfqDHE1y0tYxDlA="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.0.21": {
+   "jar": "sha256-UzVXQrV7qOFvvfCiBDn4s0UnYHHtsUTns9puYL42MYg=",
+   "pom": "sha256-OMyaLLf55K/UOcMQdvgzFThIsfftITMgCDXRtCDfbqs="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.0.21": {
+   "jar": "sha256-wfTqDBkmfx7tR0tUGwdxXEkWes+/AnqKL9B8u8gbjnI=",
+   "module": "sha256-YqcNAg27B4BkexFVGIBHE+Z2BkBa6XoQ2P2jgpOI0Uk=",
+   "pom": "sha256-1GjmNf3dsw9EQEuFixCyfcVm6Z1bVIusEMIjOp7OF74="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/2.0.21": {
+   "jar": "sha256-lR13mJs1cAljH/HvsSsBYczzKcUpxUalKfih0x+bwDw=",
+   "module": "sha256-6qn9n4b71E/2BwoZfce90ZgPDUHo20myUoA9A6pMVaw=",
+   "pom": "sha256-5RVeYOyr2v1kUmVKaYALyyp37n0fxucH+tOo5p8HTCw="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.0.21": {
+   "module": "sha256-D5iXoGwHo+h9ZHExzDSQofctGuVMEH8T9yJp1TRLCHo=",
+   "pom": "sha256-RenM7OM+TY36mUHMkS81RYIBqdPwQ3IMMket3lf0f/Y="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.0.21/gradle85": {
+   "jar": "sha256-nfXH/xOx/GislFDKY8UxEYkdb2R73ewPQ5iz5yJb9tk="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.0.21": {
+   "module": "sha256-8JRUh/5RlZ/fi2oUQXB6Ke1fGsMaIxx/3r4sPd0i/fE=",
+   "pom": "sha256-Z1AT1Mvu4JyIkgriuiRvmfKKeJuHT2NASeAS+j7r9Mg="
+  },
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.0.21": {
+   "jar": "sha256-R1eJEWW2mPvazo9NpvK8DpiOrvnvNnE1SIZajycGmv0=",
+   "pom": "sha256-Y/6HvSI1sSlAnHIqCbYsIKe3eueQGeIgMSSK9zawPFQ="
+  },
+  "org/jetbrains/kotlin#kotlin-native-utils/2.0.21": {
+   "jar": "sha256-ResIo5Kfl8SKkpEsliV3nRVAvG8/IS+56UYg0DJrzAA=",
+   "pom": "sha256-ZpB3PnZJ0dD61V0GCaTiHh68mF3Q+iYenG/9OJhnBh0="
+  },
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.0.21": {
+   "module": "sha256-kJCVCx7oa4b+KWmV2AKG6opPN5+yshjoVvzt0ErS1Hk=",
+   "pom": "sha256-7lYZBmzLB5zDMy4kcnQ1n9dQXeLVQPuRtyd5ICW2Siw="
+  },
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/2.0.21/gradle85": {
+   "jar": "sha256-HSNuNiIzuaJx5QsiOlDI2+rdA1C2OiRkYIJWhS2jaKM="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.0.21": {
+   "jar": "sha256-8xzFPxBafkjAk2g7vVQ3Vh0SM5IFE3dLRwgFZBvtvAk=",
+   "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
+   "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
+  },
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.0.21": {
+   "jar": "sha256-W28UhUj+ngdN9R9CJTREM78DdaxbOf/NPXvX1/YC1ik=",
+   "pom": "sha256-MiVe/o/PESl703OozHf4sYXXOYTpGxieeRZlKb36XVo="
+  },
+  "org/jetbrains/kotlin#kotlin-util-io/2.0.21": {
+   "jar": "sha256-Dv7kwg8+f5ErMceWxOR/nRTqaIA+x+1OXU8kJY46ph4=",
+   "pom": "sha256-4gD5F2fbCFJsjZSt3OB7kPNCVBSwTs/XzPjkHJ8QmKA="
+  },
+  "org/jetbrains/kotlin#kotlin-util-klib/2.0.21": {
+   "jar": "sha256-oTtziWVUtI5L702KRjDqfpQBSaxMrcysBpFGORRlSeo=",
+   "pom": "sha256-724nWZiUO5b1imSWQIUyDxAxdNYJ7GakqUnmASPHmPU="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
+   "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.6.4": {
+   "jar": "sha256-wkyLsnuzIMSpOHFQGn5eDGFgdjiQexl672dVE9TIIL4=",
+   "module": "sha256-DZTIpBSD58Jwfr1pPhsTV6hBUpmM6FVQ67xUykMho6c=",
+   "pom": "sha256-Cdlg+FkikDwuUuEmsX6fpQILQlxGnsYZRLPAGDVUciQ="
+  },
+  "org/sonatype/oss#oss-parent/7": {
+   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
+  },
+  "org/teavm#org.teavm.gradle.plugin/0.16.0": {
+   "pom": "sha256-Go2LgIweWhrSGry2pm8xcCSgHsp80XwRdO3A4T+lwuQ="
+  },
+  "org/teavm#teavm-core/0.16.0": {
+   "jar": "sha256-yUU5kSwblR+nQa7Py2tKytdcLiNg3IhZse3QxEF1YIo=",
+   "module": "sha256-MfxbhCRS8ySiKCKpTVxU6Wb04c4O5d44jvwVM6A5sos=",
+   "pom": "sha256-vhs3u4q1dvotI/Za2Am1rZVMfjs4vvY2TUtztsPUIBs="
+  },
+  "org/teavm#teavm-devserver-client/0.16.0": {
+   "jar": "sha256-QRPXOsQkGTXeEN/f8g+LZ5V6MlOgEnu2utoE7lzQCdc=",
+   "module": "sha256-NIUU4Jx9hVi2hHaTmt6KKy6tRHQdnOX+2SDtYUosX/c=",
+   "pom": "sha256-Exw7SMGVtrpdYvbCbfqmKdfmsjXRHY++bGu2cBukRIo="
+  },
+  "org/teavm#teavm-extension-apis/0.16.0": {
+   "jar": "sha256-noZ/N2CxyNhs2xjscOQpwj/ZMwIcjDuwzAtyfqwyAsA=",
+   "module": "sha256-zB3OoCBQ7UaQakibEUFyyB6iLTlQ2eeGXU0LYswB1F4=",
+   "pom": "sha256-8pyTRMKFl2kqcISLlhbLMnFmbFPSa7PGacq04qsWiq0="
+  },
+  "org/teavm#teavm-extension-spi-util/0.16.0": {
+   "jar": "sha256-2U6NRHjEGG0YtlfLZ2VIUdOLn1HTctx+flTg86JDR8k=",
+   "module": "sha256-V/YHzuBVJTT9v70S+xW8aB6YWKHGr7EBwOiptT2D/1Q=",
+   "pom": "sha256-9G+dU0gty+TxXK7LGU/Z1Zu0WzDmDBJXIdxHeqVks5A="
+  },
+  "org/teavm#teavm-extension-spi/0.16.0": {
+   "jar": "sha256-4oC7wx6NJt4pFZVJkOJghxRiwUZBjHuQEklQKhmU3eU=",
+   "module": "sha256-xV8YhvJnvH6o91ss9c4lIjyxr2MdcjwBswecIeR+rnA=",
+   "pom": "sha256-L0UzcKoYY5wlx3WPmHgLfdR5j5xkZCfCoDhIDWTK0t4="
+  },
+  "org/teavm#teavm-gradle-plugin/0.16.0": {
+   "jar": "sha256-sOi3wA3IADkI4xn/NrD6TcU+nHnyIuJczGYKuMfZln8=",
+   "module": "sha256-/7hMjrJbLY6hc5U3sWgZEtU72Banscr5j2qIDwSqwcs=",
+   "pom": "sha256-sHF8r0Xb3TxFCSGGonoXzdiW5MvjmgSJdJ8ufIemGkc="
+  },
+  "org/teavm#teavm-interop/0.16.0": {
+   "jar": "sha256-XIUR1xrm9tLKkTEwOTtkqVkwPlIXJ7LZwamx4UUZIW8=",
+   "module": "sha256-koj5UvNV5SVn9D2priLbxfUBLyXUpNMyfaTj/5KsS3E=",
+   "pom": "sha256-Bhe+uVgrcv9bHHElpObOZlaUvkIynxmndQF7ObxlH5M="
+  },
+  "org/teavm#teavm-metaprogramming-api/0.16.0": {
+   "jar": "sha256-APBTrTX/eDEuSO679OHGz196HnWbJDK6C2DW8RG7O90=",
+   "module": "sha256-eVk3QT+q7ISC5cSAYIjjdtrKuPzvR3TyBtdKJ5EAmlc=",
+   "pom": "sha256-jfltrUQ8WYJ3CWdy3sYFRzzPI7NejHg1Kcg6X0E9MsE="
+  },
+  "org/teavm#teavm-relocated-libs-asm-analysis/0.16.0": {
+   "jar": "sha256-jOCS8m3ETP+/1qIwZ7CuQ+Mvndsp79bk7tkwlaRUsEo=",
+   "module": "sha256-cWHCj/81TzUtYLUL6tbMeWJPk0qgBqQJ4+dpuc1qz08=",
+   "pom": "sha256-F8T0j3r61GcNy39mbgsmkeiyGlJjuTmKIzaQPNNdTGg="
+  },
+  "org/teavm#teavm-relocated-libs-asm-commons/0.16.0": {
+   "jar": "sha256-uHer069PmuJlCqDLNXf8vdZqmhoRgdVF1fHyAHDqWSQ=",
+   "module": "sha256-gR+mL509QANPuKI1IbzAi9Jd/YrDJeqqZqWMWUFgmjI=",
+   "pom": "sha256-S4IH+jy3bne1gCbPrGZtVXqi8aLSat0bdTrpE/7ZKRY="
+  },
+  "org/teavm#teavm-relocated-libs-asm-tree/0.16.0": {
+   "jar": "sha256-4L0h5nNLHwYMBVPGb+ICkvSdFGhYrsHx7P4h9kF4hfY=",
+   "module": "sha256-CLy5D3Kp+TUAxFB6c1yis0MFZFdQVY3VBqyzcqkovcs=",
+   "pom": "sha256-fXRB1+JaqJwf5zgc39StLyIb4PvksSDtpXTXbC4STEo="
+  },
+  "org/teavm#teavm-relocated-libs-asm-util/0.16.0": {
+   "jar": "sha256-xpzhgT6qZmQzYbcLPwfBPKkkGFKAwjfIMndKL4Xq9DE=",
+   "module": "sha256-fmNUfV+MxHJafwnZcKro9DzVdp0JRvDylcDp0hh/hYE=",
+   "pom": "sha256-S3eJFfQK3uSJhpDhDiKTdP6o50EW+3UekmnZhwRwzJQ="
+  },
+  "org/teavm#teavm-relocated-libs-asm/0.16.0": {
+   "jar": "sha256-Wd66cTgFA4+5zrdvAC464OlmDsmBWHWRfwjgojW3saI=",
+   "module": "sha256-43734ABhTL+l6/hriWDN2dhMInBKegmnA7jafym/nSY=",
+   "pom": "sha256-7JZwqUe2Iw7UK/M/Z+xy5cwhRZoUUcQnXY8cXPnYeW8="
+  },
+  "org/teavm#teavm-relocated-libs-hppc/0.16.0": {
    "jar": "sha256-e4L+33R+C/XXpQrOzoaopoSQHkaRZaPFYhxlMSjfTNY=",
-   "module": "sha256-TEOY3nyIb3PYv+8ie3V7W58tOUBOCRffjyFuHP0ohoU=",
-   "pom": "sha256-fWs9Z30+bwuDb1BCsqKs6SEUCNKIgWfcIpCObW1NrsM="
-  },
-  "org/teavm#teavm-relocated-libs-rhino/0.14.1": {
-   "jar": "sha256-Sc7cm/zdRNMLi8jR1G14+3+PIES4yFycPx7OM+lO5+k=",
-   "module": "sha256-jVv56Q3N7rI+plDRs/qSjSC4raKPCWNlLIeBay6h5YE=",
-   "pom": "sha256-lLNYzZ2mThKTyPDQokYX/JPOlRHw66/UyyahxdEBxZA="
-  },
-  "org/teavm#teavm-tooling/0.14.1": {
-   "jar": "sha256-824ep+CAtcAhxxJmiDFbuXPnQhCU/79Y+yzhAbuB1Xc=",
-   "module": "sha256-ZWHmDjdR35jDCyYrI+1+TRaKTAroptYjz3MXHOR+vmA=",
-   "pom": "sha256-Rb90UlyY6LVYK/pK3J+FdAz39aHP6YN1LUdWC0RaReA="
-  },
-  "org/teavm#teavm-wasm-gc-deobfuscator/0.14.1": {
-   "jar": "sha256-JnzQ7pTPjVeOKQLTrutKdyA39uaxgHJqAcVrBeaoqqg=",
-   "module": "sha256-N0YLBVMPC3rxTjtT/CdN+qAaH1Hv3FRHUdTTfu8yTZs=",
-   "pom": "sha256-aBY7c6CwIlayoIzoWUsxDjlGaKbIC5WxMSR795ymG2k="
+   "module": "sha256-/cNI0itKBNNBCUC10x0gLAjPSf3HtsWud9Pd0wAqS+U=",
+   "pom": "sha256-d2dRBuFnS9elLr9KWRiYqSFzooWrxpYA04RLmtsDoFc="
+  },
+  "org/teavm#teavm-relocated-libs-rhino/0.16.0": {
+   "jar": "sha256-6ndqEfAjO6nj/RL6+BzKIQG0JEPQ0iCE4mJ4mP1+524=",
+   "module": "sha256-dGowaN00Bq7nxzWBUUAlTHnMIwjGyy+YoUKozj+24iA=",
+   "pom": "sha256-Z8NbvIH9V9b+L23dajwsb3JQJZhFTwxdFzLOMPEToxs="
+  },
+  "org/teavm#teavm-tooling/0.16.0": {
+   "jar": "sha256-gzX+sifSmb9Rujhi6E6zonI/8umECohadTf2RU1E7jE=",
+   "module": "sha256-KI4klMDm677DXhdd35uNRvAdSnFyYdLJAN2Y5ckRnNs=",
+   "pom": "sha256-PJiONsmo3LXWyT/SgI2CGz4kQAnoiH62gmTBOneyPWo="
+  },
+  "org/teavm#teavm-wasm-gc-deobfuscator/0.16.0": {
+   "jar": "sha256-XG6tUIqfJv3QjwlJjD+DXebgaMXIQJXdgY6kY45Rcco=",
+   "module": "sha256-nN+o0RYMllNmPrAYPYU3k2JHm7IYGnaPyxO7Vz7lx8A=",
+   "pom": "sha256-xOJgEDWQWpkXaIlz94QUZLR5iSp/LtSbPICPBLiGFAE="
   }
  },
  "https://repo.maven.apache.org/maven2": {
@@ -118,32 +267,22 @@
    "jar": "sha256-fymNRNu3aIQZ8Bee4d+g5ENmMycrBdOKX686K40IaXs=",
    "pom": "sha256-ayiyQncMtQgQOoVWFbsflqD8Y5iMJqFrlhVglqXZCi4="
   },
-  "com/fasterxml#oss-parent/61": {
-   "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
+  "com/fasterxml#oss-parent/75": {
+   "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
   },
-  "com/fasterxml/jackson#jackson-base/2.18.2": {
-   "pom": "sha256-71dLcvW0iUgET2g3a4dMiK4JoCncjgX2Shwwvftt4Uo="
+  "com/fasterxml#oss-parent/79": {
+   "pom": "sha256-kga33Wf7E4A2V2w9/KlHoqjz4sTS2cHy0d6lGbOk2uE="
   },
-  "com/fasterxml/jackson#jackson-bom/2.18.2": {
-   "pom": "sha256-UkfNwwFyXT9n9+8EkDconVr3CdaXK89LFwluRUjSlWs="
+  "com/fasterxml/jackson#jackson-bom/2.21.2": {
+   "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
   },
-  "com/fasterxml/jackson#jackson-parent/2.18.1": {
-   "pom": "sha256-0IIvrBoCJoRLitRFySDEmk9hkWnQmxAQp9/u0ZkQmYw="
+  "com/fasterxml/jackson#jackson-parent/2.21": {
+   "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.18.2": {
-   "jar": "sha256-WBvWEADvdkiUP3gcoFaJ5W0D9gUnSDZajis6m10/oy8=",
-   "module": "sha256-4Ruvm1NubflNqmNaEBPsPgabhmuOES3cKqBEahVQUNw=",
-   "pom": "sha256-CyvWlOqJJn7qSBJqilskplI0xkM4dULSRGnRlb+6HPg="
-  },
-  "com/fasterxml/jackson/core#jackson-core/2.18.2": {
-   "jar": "sha256-2AVK58DRwtL1XSjkYCbr5YkogfP6tfQ5IzGEOBw7Sh8=",
-   "module": "sha256-ynjGBDZ2f8w2zhRrd05PUKnLn2MtExcsRLrojgwDz6I=",
-   "pom": "sha256-4GWwA50h9N/ORr1DEEx9dtWFa9cy4qqGDMWkonDtct4="
-  },
-  "com/fasterxml/jackson/core#jackson-databind/2.18.2": {
-   "jar": "sha256-SzZOaFDciRcvzx1N0muP9UiO2kT/RlfiLdJlID3Vqzw=",
-   "module": "sha256-jH2sL3J4GNiEeoKqTqxrAXTXnPBN+Q3iJGBy5t005wA=",
-   "pom": "sha256-STo9tkR7eo7Ls3JCNMbOZ31y20sE9roAjw6+rqe+Wp0="
+  "com/fasterxml/jackson/core#jackson-annotations/2.21": {
+   "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
+   "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
+   "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
   },
   "com/github/davidmoten#sonatype-parent/0.1": {
    "pom": "sha256-9Q5Goo6n4j+EMErZ/xsqWJskdSy0R9nq7eb1r4T56s4="
@@ -155,13 +294,28 @@
    "jar": "sha256-KnDGAkuxC2GStLkdi7WB3iS3dqeZow71uHdI5UrKIUQ=",
    "pom": "sha256-taT+ZEgeTRD7mpnuLQ9XSb0P2WQM5+jFTvjeuuk7R6Q="
   },
+  "com/google/code/findbugs#jsr305/3.0.2": {
+   "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
+   "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
+  },
+  "com/google/errorprone#error_prone_annotations/2.36.0": {
+   "jar": "sha256-d0QOJwsLyaJJkDxaB2w2pyLEiGyk9CZ18pA6HFPtYaU=",
+   "pom": "sha256-15z9N8hfdta3VMdQHuHchEe3smQsI4LXeCUhZr0zHpw="
+  },
   "com/google/errorprone#error_prone_annotations/2.47.0": {
    "jar": "sha256-U2S8byLnLpgZXkBqWNO6HAn/oR3qBylZLLhw3C3kBW0=",
    "pom": "sha256-2AyImkpvcR9pRfvueeBewkexeKVn6dWr9Y6ybr8KB1I="
   },
+  "com/google/errorprone#error_prone_parent/2.36.0": {
+   "pom": "sha256-Okz8imvtYetI6Wl5b8MeoNJwtj5nBZmUamGIOttwlNw="
+  },
   "com/google/errorprone#error_prone_parent/2.47.0": {
    "pom": "sha256-I2ipkMemMJXh0NREWdWkCS8Osx+FYr0SzfDhyHe2poU="
   },
+  "com/google/guava#failureaccess/1.0.2": {
+   "jar": "sha256-io+Bz5s1nj9t+mkaHndphcBh7y8iPJssgHU+G0WOgGQ=",
+   "pom": "sha256-GevG9L207bs9B7bumU+Ea1TvKVWCqbVjRxn/qfMdA7I="
+  },
   "com/google/guava#failureaccess/1.0.3": {
    "jar": "sha256-y/w5BrGbj1XdfP1t/gqkUy6DQlDX8IC9jSEaPiRrWcs=",
    "pom": "sha256-xUvv839tQtQ+FHItVKUiya1R75f8W3knfmKj6/iC87s="
@@ -172,9 +326,17 @@
   "com/google/guava#guava-parent/33.4.0-android": {
    "pom": "sha256-ciDt5hAmWW+8cg7kuTJG+i0U8ygFhTK1nvBT3jl8fYM="
   },
+  "com/google/guava#guava-parent/33.4.0-jre": {
+   "pom": "sha256-Okme00oNnuDxvMOSMAIaHNTi990EJqtoRPWFRl1B3Nc="
+  },
   "com/google/guava#guava-parent/33.6.0-jre": {
    "pom": "sha256-N0vTH2Gxz2Er7pqy5NcLvfd92FpJtDH4CdT73JAfLdQ="
   },
+  "com/google/guava#guava/33.4.0-jre": {
+   "jar": "sha256-uRjJin5E2+lOvZ/j5Azdqttak+anjrYAi0LfI3JB5Tg=",
+   "module": "sha256-gg6BfobEk6p6/9bLuZHuYJJbbIt0VB90LLIgcPbyBFk=",
+   "pom": "sha256-+pTbQAIt38d1r57PsTDM5RW5b3QNr4LyCvhG2VBUE0s="
+  },
   "com/google/guava#guava/33.6.0-jre": {
    "jar": "sha256-3Fc+H8pP1UVPSl/T19ot8DACh2pBdbr8FKlZgN13E7M=",
    "module": "sha256-K69zzoOa5I5LngCD4law5Y/Dv4/Hj8P755e7yJARIW4=",
@@ -184,6 +346,10 @@
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
    "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
   },
+  "com/google/j2objc#j2objc-annotations/3.0.0": {
+   "jar": "sha256-iCQVc0Z93KRP/U10qgTCu/0Rv3wX4MNCyUyd56cKfGQ=",
+   "pom": "sha256-I7PQOeForYndEUaY5t1744P0osV3uId9gsc6ZRXnShc="
+  },
   "com/google/j2objc#j2objc-annotations/3.1": {
    "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
    "pom": "sha256-FFcIOFAANPwbR8ggXOHJ1rJVwczdLRr9zcv3XomySjM="
@@ -192,28 +358,69 @@
    "jar": "sha256-ibE2D0Bzgb9h/eQRAZ2MvQCeuxDP9xXzZpAXoDECdWA=",
    "pom": "sha256-7bZyUWCFVq2VhNAORrXvOOzxJG1XHA+A8k9QsoWp9oI="
   },
-  "commons-io#commons-io/2.20.0": {
-   "jar": "sha256-35C7oP48tYa38WTnj+j49No/LdXCf6ZF+IgQDMwl3XI=",
-   "pom": "sha256-vb34EHLBkO6aixgaXFj1vZF6dQ+xOiVt679T9dvTOio="
+  "com/puppycrawl/tools#checkstyle/10.21.4": {
+   "jar": "sha256-8o3hMROL1/lJHidrfOP3c495BhMLd5/VPJPCdY2BU9c=",
+   "pom": "sha256-ZtcvIcEASCpAKZMbEYdNAKE2q53n4K+9ATok7RI73r0="
+  },
+  "commons-beanutils#commons-beanutils/1.10.1": {
+   "jar": "sha256-cHoJ6G7Rz1UWzavfFxDY/iAbbibnIzhw3OHQzPKkaNE=",
+   "pom": "sha256-ClDUVVhi7/zp6SX+QKTB+FF43wIMoTfJKc55bMy2wxM="
+  },
+  "commons-codec#commons-codec/1.15": {
+   "jar": "sha256-s+n21jp5AQm/DQVmEfvtHPaQVYJt7+uYlKcTadJG7WM=",
+   "pom": "sha256-yG7hmKNaNxVIeGD0Gcv2Qufk2ehxR3eUfb5qTjogq1g="
   },
-  "javax/annotation#javax.annotation-api/1.3.2": {
-   "jar": "sha256-4EulGVvNVV3JVlD3zGFNFR5LzVLSmhC4qiGX86uJq5s=",
-   "pom": "sha256-RqSiUcpAbnjkhT16K66DKChEpJkoUUOe6aHyNxbwa5c="
+  "commons-collections#commons-collections/3.2.2": {
+   "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
+   "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
   },
-  "javax/servlet#javax.servlet-api/3.1.0": {
-   "jar": "sha256-r0VrLdQcToLPVPPnQ7xniXPZ/jW9TTBx+gXH5TM7hII=",
-   "pom": "sha256-sxEJ4i6j8t8a15VUMucYo13vUK5sGWmANK+ooM+ekGk="
+  "commons-logging#commons-logging/1.2": {
+   "jar": "sha256-2t3qHqC+D1aXirMAa4rJKDSv7vvZt+TmMW/KV98PpjY=",
+   "pom": "sha256-yRq1qlcNhvb9B8wVjsa8LFAIBAKXLukXn+JBAHOfuyA="
   },
-  "javax/websocket#javax.websocket-all/1.0": {
-   "pom": "sha256-0+HW+tWkk+A8jdZpBWn1R4XTwf14OSgjhdPZunEeWoM="
+  "info/picocli#picocli/4.7.6": {
+   "jar": "sha256-7UQRg/MJuT8QTKngceMUpAYqiTGE4Yo8etcuycuhK6A=",
+   "pom": "sha256-LSJIzM9IetnOII3sdRdF3xXNHhkkpMw9NoQbXxmQxvs="
   },
-  "javax/websocket#javax.websocket-api/1.0": {
-   "jar": "sha256-3ZMAn7WqN5i82asEkqKS3a4PCx7S5Fp1hnqZJckOdHo=",
-   "pom": "sha256-pjJYBqEvmOSQ+ZWveGaf2SgmHaUrFimRdw26pGNo74c="
+  "io/netty#netty-bom/4.2.12.Final": {
+   "pom": "sha256-Sx6sh5HJMaM9ni+4wINDJVLPh0adtBm30kNBeONPBww="
   },
-  "javax/websocket#javax.websocket-client-api/1.0": {
-   "jar": "sha256-AQLuQRIe17iDTx78bvGg269hDBrY8NlBrXIWYrF70n4=",
-   "pom": "sha256-zAM5YDEdHBvvowk4wNG8xbJDnUK89MtxCgVTRLpnp8g="
+  "jakarta/annotation#jakarta.annotation-api/2.1.1": {
+   "jar": "sha256-X2X9r0JO7itV4diCupuzdr6T+wmze4CL5uIuiFHJCf4=",
+   "pom": "sha256-r2UOyh3huYdBAGrNglB+RAjP/t0v7jOg6kY9YVCNt+w="
+  },
+  "jakarta/enterprise#jakarta.enterprise.cdi-api/4.0.1": {
+   "jar": "sha256-vq90xPJhgYkwnj9KCcQ+/6tjPdlqofbcWKa6fuAEJxc=",
+   "pom": "sha256-i0Hh01UQWPe+A2ChrlfpMlAuFqDjiKAluthwW4FjUUY="
+  },
+  "jakarta/enterprise#jakarta.enterprise.cdi-parent/4.0.1": {
+   "pom": "sha256-X0kLdPY9vWy/0VpVeWSRzAP0tapSl5qJMxwQq/a13Bc="
+  },
+  "jakarta/enterprise#jakarta.enterprise.lang-model/4.0.1": {
+   "jar": "sha256-U6yv5ltu8Blfobig7yZQ5aoCTDLLQFnE3zctazIInNM=",
+   "pom": "sha256-HIxXS33140lAhNJHF5lO798m0rnh6DppQbUJb07KicE="
+  },
+  "jakarta/inject#jakarta.inject-api/2.0.1": {
+   "jar": "sha256-99yYBi/M8UEmq7dRtk+rEsMSVm6MvchINZi//OqTr3w=",
+   "pom": "sha256-5/1yMuljB6V1sklMk2fWjPQ+yYJEqs48zCPhdz/6b9o="
+  },
+  "jakarta/interceptor#jakarta.interceptor-api/2.1.0": {
+   "jar": "sha256-73h9P3E/xv9PAs1LDb7Qj5PYrzQAyQy7Q/tLXAWDcQs=",
+   "pom": "sha256-0RTaY7IJPwvZwqllegFs5w/ro3YFCAalxZldiRPffV8="
+  },
+  "jakarta/platform#jakarta.jakartaee-bom/10.0.0": {
+   "pom": "sha256-jnjPMtgXalHrrF0fcfE/KJm7/V3LslMOZmgo0IMI6CI="
+  },
+  "jakarta/platform#jakartaee-api-parent/10.0.0": {
+   "pom": "sha256-iwNrh/lKpP/SbpntH/els3Queh9CEKTYzBHyRhcgMSc="
+  },
+  "jakarta/servlet#jakarta.servlet-api/6.1.0": {
+   "jar": "sha256-ijH0ZfNZO/I1FTGlyVIBTrg52pamBbWCW5PdVHFMSMQ=",
+   "pom": "sha256-G6+Lb6bQIYAwINCXDqQ/sH32beZskNKZohZ3Dwsz5K4="
+  },
+  "jakarta/transaction#jakarta.transaction-api/2.0.1": {
+   "jar": "sha256-UMCnx2DBOubAQqzxgrKPAEdBPblbRjb7iHm8/6tbqHU=",
+   "pom": "sha256-X+NJmBwVb7viY4jVmUn9rBa7jXh57mGzTEnHtc4PLyM="
   },
   "jdepend#jdepend/2.9.1": {
    "jar": "sha256-uBBXib1El4NrzsJj1aEtYybU63tP44U10XnkpE3oM3A=",
@@ -223,34 +430,195 @@
    "jar": "sha256-jU2AetyOkqg5E9nM1h5jS0kHx42I8wFtBrOz0rR5WgI=",
    "pom": "sha256-mphCu1VpGRaS5ycHZtAoLzZwa9SYMxDtyjG8kvKyy80="
   },
-  "net/java#jvnet-parent/3": {
-   "pom": "sha256-MPV4nvo53b+WCVqto/wSYMRWH68vcUaGcXyy3FBJR1o="
+  "net/sf/saxon#Saxon-HE/12.5": {
+   "jar": "sha256-mMOpHm5ar5s+KzdgHgSyFKbmcJhJPN2CMvy3Bf3ctnQ=",
+   "pom": "sha256-4POoVR24i2V+eFZjW3FOtjBFZAXusrFheQ6yjxh2mtc="
+  },
+  "org/antlr#antlr4-master/4.13.2": {
+   "pom": "sha256-Ct2gJmhYc/ZRNgF4v/xEbO7kgzCBc5466dbo8H6NkCo="
+  },
+  "org/antlr#antlr4-runtime/4.13.2": {
+   "jar": "sha256-3T6KE6LWab+E+42DTeNc5IdfJxV2mNIGJB7ISIqtyvc=",
+   "pom": "sha256-A84HonlsURsMlNwU/YbM3W44KMV5Z60jg94wTg0Runk="
+  },
+  "org/apache#apache/13": {
+   "pom": "sha256-/1E9sDYf1BI3vvR4SWi8FarkeNTsCpSW+BEHLMrzhB0="
+  },
+  "org/apache#apache/16": {
+   "pom": "sha256-n4X/L9fWyzCXqkf7QZ7n8OvoaRCfmKup9Oyj9J50pA4="
+  },
+  "org/apache#apache/19": {
+   "pom": "sha256-kfejMJbqabrCy69tAf65NMrAAsSNjIz6nCQLQPHsId8="
+  },
+  "org/apache#apache/21": {
+   "pom": "sha256-rxDBCNoBTxfK+se1KytLWjocGCZfoq+XoyXZFDU3s4A="
+  },
+  "org/apache#apache/23": {
+   "pom": "sha256-vBBiTgYj82V3+sVjnKKTbTJA7RUvttjVM6tNJwVDSRw="
+  },
+  "org/apache#apache/33": {
+   "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
+  },
+  "org/apache#apache/6": {
+   "pom": "sha256-Eu21CW4T9Aw2LQvUCQJYn6lYZQUSP6Jnmc5QsRb6W7M="
+  },
+  "org/apache/ant#ant-launcher/1.10.18": {
+   "jar": "sha256-uW5h7EWpy7LPjQCcR8pUS0UfQZ3xBRlakZIFr3r0eqI=",
+   "pom": "sha256-dpUiKOkscMTHwl3wTD3iqTzge936JyzDE7Cy4pB1EDM="
+  },
+  "org/apache/ant#ant-parent/1.10.18": {
+   "pom": "sha256-MBtqCrLB4ruMg7R5NPXP2lLSJb/jVuVO4EyBDx//9xw="
+  },
+  "org/apache/ant#ant/1.10.18": {
+   "jar": "sha256-oS13X1ga2HWSsbHH/2+lvPa7eEl0uUyEiwaVrhV2X0Y=",
+   "pom": "sha256-CTs6uJJQG2IMpnKW+FOyWmc63hNiK04sEBMVImkqdCk="
+  },
+  "org/apache/commons#commons-lang3/3.8.1": {
+   "jar": "sha256-2sgH9lsHaY/zmxsHv+89h64/1G2Ru/iivAKyqDFhb2g=",
+   "pom": "sha256-7I4J91QRaFIFvQ2deHLMNiLmfHbfRKCiJ7J4vqBEWNU="
+  },
+  "org/apache/commons#commons-parent/34": {
+   "pom": "sha256-Oi5p0G1kHR87KTEm3J4uTqZWO/jDbIfgq2+kKS0Et5w="
+  },
+  "org/apache/commons#commons-parent/39": {
+   "pom": "sha256-h80n4aAqXD622FBZzphpa7G0TCuLZQ8FZ8ht9g+mHac="
+  },
+  "org/apache/commons#commons-parent/45": {
+   "pom": "sha256-nIhiPs+pHwEsZz7kYiwO60Nn5eDSItlg92zSCLGk/aY="
+  },
+  "org/apache/commons#commons-parent/47": {
+   "pom": "sha256-io7LVwVTv58f+uIRqNTKnuYwwXr+WSkzaPunvZtC/Lc="
+  },
+  "org/apache/commons#commons-parent/52": {
+   "pom": "sha256-ddvo806Y5MP/QtquSi+etMvNO18QR9VEYKzpBtu0UC4="
+  },
+  "org/apache/commons#commons-parent/81": {
+   "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
+  },
+  "org/apache/commons#commons-text/1.3": {
+   "jar": "sha256-gYWzpTEQktg+0fGEwtCTsxBdcmu9doZ8MrNRFUK7mag=",
+   "pom": "sha256-3usrqXAeSV3DHTJjPrhrlLJLCpbg3Gf7h+cGLxUwJ6o="
   },
-  "net/java#jvnet-parent/4": {
-   "pom": "sha256-RxOVc1VJSVKXyP+Tm5oy4IuRMCAg/3c1htJ+SXq7j7s="
+  "org/apache/geronimo/genesis#genesis-default-flava/2.0": {
+   "pom": "sha256-CObhRvTiRSZt/53YALEodd0jZ9P2ejSrZgoSbIESFfg="
   },
-  "org/apache#apache/35": {
-   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
+  "org/apache/geronimo/genesis#genesis-java5-flava/2.0": {
+   "pom": "sha256-58U1i7u8J9qlsyf2O8EmUKdd3J+axtS/oSeJvh8sKds="
   },
-  "org/apache/ant#ant-launcher/1.10.17": {
-   "jar": "sha256-9uPeBtwOo5ZjgATxoAP1X9vSDD58z7m3pST0n9CuhWg=",
-   "pom": "sha256-9AC2o10TvZ5x6sSDWfHZH799QMhtnHduwxZ/cQh5Xs0="
+  "org/apache/geronimo/genesis#genesis/2.0": {
+   "pom": "sha256-ue0vndQ0YxFY13MI7lZIYiwinM7OFyLF43ekKWkj2uY="
   },
-  "org/apache/ant#ant-parent/1.10.17": {
-   "pom": "sha256-mp73BzK+4Ro0oIZDqmlGPRwlhlhAHXJ5pU9zrQoVqeQ="
+  "org/apache/httpcomponents#httpclient/4.5.13": {
+   "jar": "sha256-b+kCalZsalABYIzz/DIZZkH2weXhmG0QN8zb1fMe90M=",
+   "pom": "sha256-eOua2nSSn81j0HrcT0kjaEGkXMKdX4F79FgB9RP9fmw="
   },
-  "org/apache/ant#ant/1.10.17": {
-   "jar": "sha256-i+aS4Cg39BpHo9Ic3mZVeSFC/fQv4jvLFtcSnK2bIoQ=",
-   "pom": "sha256-Y6briOLg/NdpZ6rn5vWBGwLz+cUtltt2a2tJBXaPxis="
+  "org/apache/httpcomponents#httpcomponents-client/4.5.13": {
+   "pom": "sha256-nLpZTAjbcnHQwg6YRdYiuznmlYORC0Xn1d+C9gWNTdk="
   },
-  "org/apache/commons#commons-parent/85": {
-   "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
+  "org/apache/httpcomponents#httpcomponents-core/4.4.14": {
+   "pom": "sha256-IJ7ZMctXmYJS3+AnyqnAOtpiBhNkIylnkTEWX4scutE="
+  },
+  "org/apache/httpcomponents#httpcomponents-parent/11": {
+   "pom": "sha256-qQH4exFcVQcMfuQ+//Y+IOewLTCvJEOuKSvx9OUy06o="
+  },
+  "org/apache/httpcomponents#httpcomponents-parent/12": {
+   "pom": "sha256-QgnwlZMhKYfCnWgBkXMJ3V5vcbU7Kx0ODw77mErRH6E="
+  },
+  "org/apache/httpcomponents#httpcore/4.4.14": {
+   "jar": "sha256-+VYgnkUMsdDFF3bfvSPlPp3Y25oSmO1itwvwlEumOyg=",
+   "pom": "sha256-VXFjmKl48QID+eJciu/AWA2vfwkHxu0K6tgexftrf9g="
+  },
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.1.3": {
+   "pom": "sha256-onsUE67OkqOqR3SRX3WJ4MYXnXKNKsailddY7k+iTMU="
+  },
+  "org/apache/httpcomponents/client5#httpclient5/5.1.3": {
+   "jar": "sha256-KMdZJU9ONTGeB4u2/+p1Z2YI3BLLJDsk+zyHMlIpd/4=",
+   "pom": "sha256-GYirPRva4PUfIsg9yXuI+gdWGttiRGedi49xRs3ROq8="
+  },
+  "org/apache/httpcomponents/core5#httpcore5-h2/5.1.3": {
+   "jar": "sha256-0OeLoVqo6+d5grZgrEsJqV1uA129vqdiV33ByOKTWAc=",
+   "pom": "sha256-K8AxehSO3Jrv6j7BU1OU787T0TfWL3/1ZW0LA/lMB4Y="
+  },
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.1.3": {
+   "pom": "sha256-pnU4hlrg83RLIekcpH1GEFRzfFUtH/KdpxTIYMmS1bs="
+  },
+  "org/apache/httpcomponents/core5#httpcore5/5.1.3": {
+   "jar": "sha256-8r8vLHdyFpyeMGmXGWZ60w+bRsTp14QZB96y0S2ZI/4=",
+   "pom": "sha256-f8K4BFgJ8/J6ydTZ6ZudNGIbY3HPk8cxPs2Epa8Om64="
+  },
+  "org/apache/maven#maven-parent/34": {
+   "pom": "sha256-Go+vemorhIrLJqlZlU7hFcDXnb51piBvs7jHwvRaI38="
+  },
+  "org/apache/maven/doxia#doxia-core/1.12.0": {
+   "jar": "sha256-XknNgnvrvOpYKdOziD0XrRzhXr1jlK61CtUNff2Tn80=",
+   "pom": "sha256-sDiPdIoIheE+fCxFOSH4u53U+1sZBb50VoVHbPNFbqM="
+  },
+  "org/apache/maven/doxia#doxia-logging-api/1.12.0": {
+   "jar": "sha256-mFMGFiwKn0wwnUYQlEfzDwK/b8m8FqPgOdWeHavQGS8=",
+   "pom": "sha256-ndmbQ1AiOEZYUxBpTERjGLFpK6dG7XFzdtWWGaJxI7Q="
+  },
+  "org/apache/maven/doxia#doxia-module-xdoc/1.12.0": {
+   "jar": "sha256-6HMboApO3TSyDv+eSnKcIEXGLLeWw+SRaSYH3kR2qwE=",
+   "pom": "sha256-+2nZW+S1WvLzsKm2jj6OYgY+aVlMH86+cFpaTbCZbSU="
+  },
+  "org/apache/maven/doxia#doxia-modules/1.12.0": {
+   "pom": "sha256-q4/2u0eTz7pZsU+zg/81GjSbEJHQccZrH8vKco1QW9w="
+  },
+  "org/apache/maven/doxia#doxia-sink-api/1.12.0": {
+   "jar": "sha256-XcpqqqnnDYoHZuFD3c+dsJ3l/eD7zHjLY11052TfzKU=",
+   "pom": "sha256-JrUf3babXKbgRM2ii40cGje2+v0M+5v7FakZ3lfGcdU="
+  },
+  "org/apache/maven/doxia#doxia/1.12.0": {
+   "pom": "sha256-LQKgvWTzMbdnzudFWzGTxvuCEQFDoRmFiryWh5il/Ck="
+  },
+  "org/apache/xbean#xbean-reflect/3.7": {
+   "jar": "sha256-EE5em7WmafhnIvMigZYHAPfsjjIJ71GyPrm20j0WKcs=",
+   "pom": "sha256-l5XBUyLF0ZrzNu69nhZPp9WJfEsASn1m4hY1oXPnSKk="
+  },
+  "org/apache/xbean#xbean/3.7": {
+   "pom": "sha256-6nFxMt6EBLYvyQl6HzIVxwXVJdRXvppfEmU63GjDOrc="
   },
   "org/apiguardian#apiguardian-api/1.1.2": {
    "jar": "sha256-tQlEisUG1gcxnxglN/CzXXEAdYLsdBgyofER5bW3Czg=",
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
+  "org/checkerframework#checker-qual/3.48.4": {
+   "jar": "sha256-4br59oLbyiP76QZnpLMv40ilEYtP0NQqY7c9ULK7Dz8=",
+   "module": "sha256-gfHwEfAQ2RM+/TIvA/8l9gPwG+zT04Ohyiwf1hsSHSo=",
+   "pom": "sha256-NLutKDrNQE5NOetB51kJQ/3ketxmr2WBXykyUseC6KY="
+  },
+  "org/codehaus/plexus#plexus-classworlds/2.6.0": {
+   "jar": "sha256-Uvd8XsSfeHycQX6+1dbv2ZIvRKIC8hc3bk+UwNdPNUk=",
+   "pom": "sha256-RppsWfku/6YsB5fOfVLSwDz47hA0uSPDYN14qfUFp7o="
+  },
+  "org/codehaus/plexus#plexus-component-annotations/2.1.0": {
+   "jar": "sha256-veNhfOm1vPlYQSYEYIAEOvaks7rqQKOxU/Aue7wyrKw=",
+   "pom": "sha256-BnC2BSVffcmkVNqux5EpGMzxtUdcv8o3Q2O1H8/U6gA="
+  },
+  "org/codehaus/plexus#plexus-container-default/2.1.0": {
+   "jar": "sha256-bc6xJGsYgVO9y2+WLVQ9Ud22csygfK2Up4+6vJ7fCjk=",
+   "pom": "sha256-i4wg5jC9zHlcyYUCTEwQRcFHvhFgUsLJdeMMYI9/O0U="
+  },
+  "org/codehaus/plexus#plexus-containers/2.1.0": {
+   "pom": "sha256-lNWu2zxGAjJlOWUnz4zn/JRLe9eeTrq5BzhkGOtaCNc="
+  },
+  "org/codehaus/plexus#plexus-utils/3.3.0": {
+   "jar": "sha256-dtF0eSVA4nda+U0D0Q+y08d24s0KwOv0J9PlcAcruc4=",
+   "pom": "sha256-ecl5IHP97jzb69YadrqMLdEWJKn4XRKLrla9oZ4gR1w="
+  },
+  "org/codehaus/plexus#plexus/5.1": {
+   "pom": "sha256-o0PkT/V5au0OpgvhFFTJNc4gqxxfFkrMjaV0SC3Lx+k="
+  },
+  "org/eclipse/ee4j#project/1.0.6": {
+   "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
+  },
+  "org/eclipse/ee4j#project/1.0.7": {
+   "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
+  },
+  "org/eclipse/ee4j#project/1.0.9": {
+   "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
+  },
   "org/eclipse/elk#org.eclipse.elk.alg.common/0.12.0": {
    "jar": "sha256-5/6d2DjyqzOzDk2mObpxDETIc06cJbBtcVqRp4gOYXI=",
    "pom": "sha256-eE8F459zQ3PBNSPtn8/WytsDBZTcA+1BJybO4wJqlEI="
@@ -286,91 +654,141 @@
    "jar": "sha256-KsaRzE+gn98Yvu9r3UV7e9/k0wH5cHqMicbLIJE59Pk=",
    "pom": "sha256-YJ/akfHvE3T4vPUPvgaeXc649ptclrNFTs5rYnLFd1U="
   },
-  "org/eclipse/jetty#jetty-annotations/9.4.56.v20240826": {
-   "jar": "sha256-I8urlctEfqcPQnPl5s0Xanv3aVuIyPcYyRtUf6/IItg=",
-   "pom": "sha256-xOUUQqBz223IOoxY7ICnoz0pVO0sv32ALphlkmi9DW0="
+  "org/eclipse/jetty#jetty-alpn-client/12.1.9": {
+   "jar": "sha256-foMnlbjui0/cSd1VR7vMA1+/86ZYf/cKxaCNiPtORPs=",
+   "pom": "sha256-SAW0kXm5gJTBZaaN705xf3XRX4ygBtAcTL0FgiJxmFA="
+  },
+  "org/eclipse/jetty#jetty-alpn/12.1.9": {
+   "pom": "sha256-aEbEKOEdB2spa6XtU/AYotwzLvldue/xPuYgMxxkg2s="
+  },
+  "org/eclipse/jetty#jetty-annotations/12.1.9": {
+   "jar": "sha256-pkhDF9l0hq8RImxoAD5M/KlI3Svjj/m93GuvmyH2TXE=",
+   "pom": "sha256-AonZIUpP7Iy6jvScWhuVzxVNFbLh6ZfiMynWNlhNucQ="
   },
-  "org/eclipse/jetty#jetty-client/9.4.56.v20240826": {
-   "jar": "sha256-6JS8VrveuGgM8IRje03yOg/J3PMQSa5uaLLyrizYHh4=",
-   "pom": "sha256-jC/OxPsDCoQv8lQ56jqyy6kQpcVZytEvvn6f2Yy1g7w="
+  "org/eclipse/jetty#jetty-client/12.1.9": {
+   "jar": "sha256-g+9LJVTBLZy/C1D+Bx0GpdTxT/vulAKdsQsxmBh6h3w=",
+   "pom": "sha256-w805LruzUH/XM6xIt1PF24znl8zHeYeBU1QupB3mado="
   },
-  "org/eclipse/jetty#jetty-http/9.4.56.v20240826": {
-   "jar": "sha256-IDu0lkTyvgrqamrbMg5kgIFWWIuFT/Ixp1b2WEf81JM=",
-   "pom": "sha256-tpVtgo57pZEjy3MpgwolT7kE1ikbuJyfSNPDw/5kv3E="
+  "org/eclipse/jetty#jetty-core/12.1.9": {
+   "pom": "sha256-r9UO4FZ0xU+t2nrR7NquKIW/zZUk7mZCRZ/hlzdbGRc="
   },
-  "org/eclipse/jetty#jetty-io/9.4.56.v20240826": {
-   "jar": "sha256-YqP4UuVuP/90cFvYTbqk9fxd0hgsmABCw1cxvKzqwoc=",
-   "pom": "sha256-0rLzfOQsap9lgvnpdsv22dR+w+XHQH0ForFF1ITxxHg="
+  "org/eclipse/jetty#jetty-http/12.1.9": {
+   "jar": "sha256-hX6vXngj+e6RCZ21vt0Xm30+k2U6wojicyFUQjEBTfA=",
+   "pom": "sha256-FWo4BBTUpZ2ds0V0tD6lHPoAe2JY/GdCKl80LYSYN/k="
   },
-  "org/eclipse/jetty#jetty-jndi/9.4.56.v20240826": {
-   "jar": "sha256-auO0r8SFHknci20gJ2Eek/DV5A9edXcGQ+7z8y0LMf8=",
-   "pom": "sha256-EDTHMnySrhtHi/mWnB9k68gt/RwYvkBlVnRirY+PM/w="
+  "org/eclipse/jetty#jetty-io/12.1.9": {
+   "jar": "sha256-kEwWgOdHBXlMFfnfKpzPsVUVK90wZ1If1lIt8Am/qdk=",
+   "pom": "sha256-wvDbPhLrX8VyiTjRBDVfyPjAgxSCmS+9cjWSvmXDjLk="
   },
-  "org/eclipse/jetty#jetty-plus/9.4.56.v20240826": {
-   "jar": "sha256-AgVB+1Er7wusszDlae45NhmpcPfcJxF1ZzU5+Vw3Nkg=",
-   "pom": "sha256-Ynsax6Cf9Pxy8p19L9BKgU25eWz+aXqK0sG5pxih4xw="
+  "org/eclipse/jetty#jetty-jndi/12.1.9": {
+   "jar": "sha256-QQQBJ2b/ilKUsUvvuRHIm/MRUioNv8dALnALujvuxfg=",
+   "pom": "sha256-RGqcOFTS7BeL96SpBOBC46qwfW5aYswVpd9rxoNYIsg="
   },
-  "org/eclipse/jetty#jetty-project/9.4.56.v20240826": {
-   "pom": "sha256-neRv6xy5dKLSaCDWTOIttTE3ehjeSltIUkEr6ox2coQ="
+  "org/eclipse/jetty#jetty-plus/12.1.9": {
+   "jar": "sha256-XXOwjUtoOvwghKy1Fj6GSKU13WxoC92Rlzc0SzzuLCQ=",
+   "pom": "sha256-hLUoSRd/auMbpazu4nmRpM7OE8/P5LMNM9oAoOeSZzQ="
   },
-  "org/eclipse/jetty#jetty-security/9.4.56.v20240826": {
-   "jar": "sha256-33uzysYnnSDiKt0TW3BGv+vfFYzta1RUzNcAlr0i3rQ=",
-   "pom": "sha256-Mj7kn5HZYAJ+VYNWlz2hPAFrK+Q/cXI0zUBgwVajhoU="
+  "org/eclipse/jetty#jetty-project/12.1.9": {
+   "pom": "sha256-DTLtTUrelkjaB0MvKy2hR9fIdw8Kzp8rtdjMLtR0FgA="
   },
-  "org/eclipse/jetty#jetty-server/9.4.56.v20240826": {
-   "jar": "sha256-r7RN3Nc6bzH1GK9pxMpq8PDUOo879nuEL/lUiRynfmU=",
-   "pom": "sha256-lEeKuhpgdc9YWB7Q7Zm6915uFIQXY5UiAz6J1+IFfto="
+  "org/eclipse/jetty#jetty-security/12.1.9": {
+   "jar": "sha256-ANzT+SWNfrQfwcHLy6ozoaR3EHg+MK1RKBbwwFFCMUI=",
+   "pom": "sha256-KzRMG5YkQtZmc6xsznS55bbG4SUvSSHRfYEXX/lXASo="
   },
-  "org/eclipse/jetty#jetty-servlet/9.4.56.v20240826": {
-   "jar": "sha256-Z2GxdfnOLvrVzf5ZUt7mue5nNzmp11jzp6u6W4QDdX4=",
-   "pom": "sha256-KApCq65lP7q+rU2UnNiG3+URXBa0h6Y8sLOFp+/BGeg="
+  "org/eclipse/jetty#jetty-server/12.1.9": {
+   "jar": "sha256-Xfw3NgVs2UGng7IeUMmDwjXBsKWT1LDSlUlmFzo/aj4=",
+   "pom": "sha256-p2+tFTOu3VMVqMGipmta81MkLJYlXxKOpJGjemtHhkM="
   },
-  "org/eclipse/jetty#jetty-util-ajax/9.4.56.v20240826": {
-   "jar": "sha256-z7JIqrb7tOWs/kvu1qaURxcT2a1BB9jxDtnVm5wlT+0=",
-   "pom": "sha256-DXuUqvqwmk7+x3ZS+IemjHjme1qt3+YJuOFOeXpJiIw="
+  "org/eclipse/jetty#jetty-session/12.1.9": {
+   "jar": "sha256-EhqcLJunJ011H+Pg1UCGEslbRt8u0gkQz+zO1a57Flk=",
+   "pom": "sha256-v39/qozGpNU+B4BYNmr9maOYKP8gtQ5cJxGa93wbTjE="
   },
-  "org/eclipse/jetty#jetty-util/9.4.56.v20240826": {
-   "jar": "sha256-CNEEaYJwZJYLAIB5Y6DSIfG3BgVMRVm8qcdMkviQaqo=",
-   "pom": "sha256-/CNqsmCMUy8sLbEkjCTkX/YW7eCWJEm1cJj7DFW5lS4="
+  "org/eclipse/jetty#jetty-util/12.1.9": {
+   "jar": "sha256-uyKDWNSuRcAE2Untw5feHriqvHrcX5ucvIMzNucKI70=",
+   "pom": "sha256-OiHk+TJOVSySXYDYoHGc32gvKjD4RMSMtwlNhLlL6gE="
   },
-  "org/eclipse/jetty#jetty-webapp/9.4.56.v20240826": {
-   "jar": "sha256-6p99lU6LQGLPGuL7xoaYn5K3VwBY/VtGX0FmeGATtFM=",
-   "pom": "sha256-TuE0RQInl7ApS/y7MkFmyThqaqSRkzXtPWLE+r0htoY="
+  "org/eclipse/jetty#jetty-xml/12.1.9": {
+   "jar": "sha256-BDhlQ5OYXwNrF+fBam3nharmldnzIaVxaPFQ2sUC2X8=",
+   "pom": "sha256-MZnvJ8VLOHff1EEuewwgKIRexxRf2S7YWnMxs0UWdYE="
   },
-  "org/eclipse/jetty#jetty-xml/9.4.56.v20240826": {
-   "jar": "sha256-2eHoCJq/Ltvh2MzaphS4QyAk29C5r5+OMWtyD3BI/tk=",
-   "pom": "sha256-m/hVehNd+/7wBo4rwunYPCJl4i9ICthdco+KpdHjQlE="
+  "org/eclipse/jetty/compression#jetty-compression-common/12.1.9": {
+   "jar": "sha256-DFSrj1RiNQiO+M1lUvfth2sdIE911t465hQUIzi0yTQ=",
+   "pom": "sha256-j0Lw1lmu4+KA3GPU1kPHj7NOqgfyLSdDrdsZrS4FZ2M="
   },
-  "org/eclipse/jetty/websocket#javax-websocket-client-impl/9.4.56.v20240826": {
-   "jar": "sha256-Ehk1uKlZDINCEROh4z7OaPL4TnOrQj+EcVHQEuBu/7M=",
-   "pom": "sha256-BuXVOozVe8Zkxg5dWWlZrzK9I3ZSmKj4lpXgJ4gCj+Y="
+  "org/eclipse/jetty/compression#jetty-compression-gzip/12.1.9": {
+   "jar": "sha256-zpdUypFsaW0m11CuZwKo0i7BoDuAU+XFUC1AkULah/M=",
+   "pom": "sha256-y48rOiZMbNy4KxqkGI+QXVcHpmOqo/0VBp4fs8FdCbo="
   },
-  "org/eclipse/jetty/websocket#javax-websocket-server-impl/9.4.56.v20240826": {
-   "jar": "sha256-5cJVYX3iU3VwOtqUzqZpkRXUZjdS9eEJDm/4cNC2dzM=",
-   "pom": "sha256-78M8c2Uu92TbIXCpBjXcF4gptnPjI/EP5mkBdPEHicI="
+  "org/eclipse/jetty/compression#jetty-compression/12.1.9": {
+   "pom": "sha256-VJ854VDOGqEmIJMCIIF9g0m1U+v4p4zTuE/0wR8KPWI="
   },
-  "org/eclipse/jetty/websocket#websocket-api/9.4.56.v20240826": {
-   "jar": "sha256-tjYt6YTtjGf4dVvM6zM0Z4mxNiOLYhZS3bfoORssRJ8=",
-   "pom": "sha256-mB2F8gTRXFgNijdzeAGzNttpebDOrFrWcXWtoiqJn5o="
+  "org/eclipse/jetty/ee#jetty-ee-webapp/12.1.9": {
+   "jar": "sha256-B1nguAc13yr8FsTvSqH6iZyBaX1RB9Wn10G6Te6zG4w=",
+   "pom": "sha256-xdE7paIr9UFkCdf2E2/cklYqlxTV8BV1yLksEuiOhY0="
   },
-  "org/eclipse/jetty/websocket#websocket-client/9.4.56.v20240826": {
-   "jar": "sha256-K4jymUolcplSeQPjZYg0UsJMkWDxAIwDM3QRs5fp8/Y=",
-   "pom": "sha256-vMXRw7W+/TpUUy3L8oTOsjAR+dKFiDDeNceQ+zTC2e0="
+  "org/eclipse/jetty/ee#jetty-ee/12.1.9": {
+   "pom": "sha256-V3+UJe6SR1F/3CdpbW31C2VQ1UCHOT+6QuAluFLXbpU="
   },
-  "org/eclipse/jetty/websocket#websocket-common/9.4.56.v20240826": {
-   "jar": "sha256-I5xILf2tJlyjf9iKlUV54yaR3iYnbDGf/0//9UN9owc=",
-   "pom": "sha256-2OfdRAwX6t3moRbqBu5EuDiz5PB3kUmk6xREg0NjMXQ="
+  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.1.9": {
+   "jar": "sha256-2uFa+uBYrLmEowM2ltl7Xvje1zoAvCGD7wZ2juF0D4Q=",
+   "pom": "sha256-RSB9oye2yTl3TYHPUmOw/wHp73USFhL12OlSoGF/1jA="
   },
-  "org/eclipse/jetty/websocket#websocket-parent/9.4.56.v20240826": {
-   "pom": "sha256-At4x5ceGfhHaaa3o7fuxCh7wMq2+j9RNNgtw/R+r4hs="
+  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.1.9": {
+   "jar": "sha256-+cTgjv4iwuSZkiVxt0qjjvekgwiEu7Dv5GENYO49ojE=",
+   "pom": "sha256-+V0KyDJDtizLxGoO/R9kgTbts13nsZO0BedC/01Lp5I="
   },
-  "org/eclipse/jetty/websocket#websocket-server/9.4.56.v20240826": {
-   "jar": "sha256-DYlZpUr0mTB6nocYxfxzkLd1HvixhNS0kSce0E46TmI=",
-   "pom": "sha256-0lBiOsx5TmVYzV0A2v4OziTh+GEO7C4KudqfciyWyrw="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.1.9": {
+   "jar": "sha256-cnXUveew55CSm/ujDvssE89Os2JL8DAU9NEjNmoRaOc=",
+   "pom": "sha256-7UO6VWIVewVIQbUhGBIp9zI/eXUPmOY6F5FtGWhuZjo="
   },
-  "org/eclipse/jetty/websocket#websocket-servlet/9.4.56.v20240826": {
-   "jar": "sha256-+neXEssiFXEWQRl5/VWT0g+ds+J/qQiOHygsmu9KVYQ=",
-   "pom": "sha256-UtzJY5STMa6Ng6MVWocsOTdxmNM/29rO/+Ip2EcvcKk="
+  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.1.9": {
+   "jar": "sha256-1k5wP/IUeJEZg/bXFfnI/qHixMUvHNhjS+tTvLsTV4Y=",
+   "pom": "sha256-DcsWN314si6EIlYeLGfSOpZ4D+rD319qNjQmo2ICvho="
+  },
+  "org/eclipse/jetty/ee10#jetty-ee10/12.1.9": {
+   "pom": "sha256-gP+OudwLk1Eg9qWLWofHUMCvxDBx43NO/fvOgBD1V+E="
+  },
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.1.9": {
+   "jar": "sha256-LgFDDEc7bzk75ijP+9HXm5ln9eGDhCnnFR/dl6ywoCs=",
+   "pom": "sha256-uODW4qHhDHMd6bmVlIEMkHaGTE6pHtSAGENiV5w9wGw="
+  },
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.1.9": {
+   "jar": "sha256-SAqW3zzR7KLT9TzCOcBFTB6Pc9hk42WBx6yIYvzdu6Q=",
+   "pom": "sha256-CXzH9n9vLRVyffGGObggzSBVdFRPp3HB/DWo/U7jwIw="
+  },
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.1.9": {
+   "pom": "sha256-qIqnrpzkP+rdn+1kDYGyMy9z/5zejoArEo1RwckZWt8="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.1.9": {
+   "jar": "sha256-uIA9TDLYKC//PQfqxbmZ8SQdq72MLXowk4IcyRPHmoU=",
+   "pom": "sha256-yfeHJ2UN5rBmNiOAHdevzN3EYphj7BdDbr+O2GNwumM="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.1.9": {
+   "jar": "sha256-esTt/XTUKYPGpv+Wo2+Mlt1CLY4j+aIwGJC0tBZu+Vc=",
+   "pom": "sha256-fgvJGDpUFOh4PVE37t1XBa/LefXXgbkX095GSBUl0E0="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.1.9": {
+   "jar": "sha256-Tf4fWPtSvAKjLzBpP8LZL/2qlNKVCO+mjh+b/rtD5xo=",
+   "pom": "sha256-b1S8VQuapGTqVGb9xtweFRZzF2N/VSneunGT60GDFGI="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.1.9": {
+   "jar": "sha256-jPlk1pJyk5FmYDycV6kqd5HwkDSk8b/6RzSqXDFArWk=",
+   "pom": "sha256-ptIFl5DxZW8gNa4eOnE/7z87gXEQLLqBliMKkCZSReI="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-client/12.1.9": {
+   "jar": "sha256-/t5+ArXOoYk3HcdrxjfDyHSIg72O5x7VU3AcQeu/2hY=",
+   "pom": "sha256-o03wf2ngOvZkzu+S0iozHk6ph3OX+fnKmeYwjxoNRDU="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.1.9": {
+   "jar": "sha256-sOyqSClFYzdAk80ux4dtACOWQfD69usoNC62ZttO5Gg=",
+   "pom": "sha256-B275o4AVMVVbn8OURd9WjdnSdavXzsl8CMvy+5al7DA="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-server/12.1.9": {
+   "jar": "sha256-9InBbyqpfHexvEmy0dAzH9MomJQTUWdq3CnRFBuDI50=",
+   "pom": "sha256-GiZwxR1t+vxBuHjH4UEObXAwiSytwXTbqc9MRiAwL0g="
+  },
+  "org/eclipse/jetty/websocket#jetty-websocket/12.1.9": {
+   "pom": "sha256-RxhAyb6K+62FsJN2Ux8B97Jy9mHMlMcN6fD/k1JdCBw="
   },
   "org/eclipse/xtext#org.eclipse.xtext.xbase.lib/2.44.0": {
    "jar": "sha256-xsK4WTzTnCeedOcFXL0UbTncbxYBGWG0kouSco0y0A0=",
@@ -382,11 +800,11 @@
   "org/eclipse/xtext#xtext-parent/2.44.0": {
    "pom": "sha256-idNo7tD2y1HNzvtC7RtnX5whJX6CgqAhD5eGGsFp4kM="
   },
-  "org/infinispan#infinispan-bom/11.0.19.Final": {
-   "pom": "sha256-OmBv0rX3f991rPM15brdRnxCQFsR8mjnPBfrkkM+WhE="
+  "org/hibernate/search#hibernate-search-bom/8.3.0.Final": {
+   "pom": "sha256-rTA228LCnKccrDyAWDr4NCKYNkfYqA9LmJmd7n00RZQ="
   },
-  "org/infinispan#infinispan-build-configuration-parent/11.0.19.Final": {
-   "pom": "sha256-EghgxWpNd7zBIjy650Dusm8vk1XUmhfV8WWADuCvqno="
+  "org/infinispan#infinispan-bom/16.1.3": {
+   "pom": "sha256-/eUzwbp3B2nw2ogRH5xgKBDYYOsWHFqIdFcMM/s1pqw="
   },
   "org/jacoco#org.jacoco.agent/0.8.13": {
    "jar": "sha256-nbPJ1ddPqHCyYbZKMIJBLhvW4i6fqY9HN7G/+K+cxk0=",
@@ -407,29 +825,26 @@
    "jar": "sha256-gTMoCgqkQ1i+nRNrUjcDQvRVzLlEquB0OCIKd2YleKI=",
    "pom": "sha256-EBBlOpAAx+qoVqJx+E0HH/Rt6nojdbhKitmiOz5lPOg="
   },
-  "org/jboss#jboss-parent/36": {
-   "pom": "sha256-AA3WFimK69IanVcxh03wg9cphCS5HgN7c8vdB+vIPg4="
+  "org/javassist#javassist/3.28.0-GA": {
+   "jar": "sha256-V9Cp6ShvgvTqqFESUYaZf4Eb784OIGD/ChWnf1qd2ac=",
+   "pom": "sha256-w2p8E9o6SFKqiBvfnbYLnk0a8UbsKvtTmPltWYP21d0="
   },
   "org/jspecify#jspecify/1.0.0": {
    "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
    "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
    "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
   },
-  "org/junit#junit-bom/5.10.2": {
-   "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
-   "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
-  },
-  "org/junit#junit-bom/5.10.3": {
-   "module": "sha256-qnlAydaDEuOdiaZShaqa9F8U2PQ02FDujZPbalbRZ7s=",
-   "pom": "sha256-EJN9RMQlmEy4c5Il00cS4aMUVkHKk6w/fvGG+iX2urw="
-  },
   "org/junit#junit-bom/5.11.2": {
    "module": "sha256-iDoFuJLxGFnzg23nm3IH4kfhQSVYPMuKO+9Ni8D1jyw=",
    "pom": "sha256-9I6IU4qsFF6zrgNFqevQVbKPMpo13OjR6SgTJcqbDqI="
   },
-  "org/junit#junit-bom/5.13.1": {
-   "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
-   "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
+  "org/junit#junit-bom/5.11.4": {
+   "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
+   "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
+  },
+  "org/junit#junit-bom/6.0.3": {
+   "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
+   "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
   },
   "org/junit#junit-bom/6.1.3": {
    "module": "sha256-n11X2tz6B/ezjvz7IrBS7OGIkiod92tamORKHfencBs=",
@@ -486,30 +901,37 @@
   "org/ow2/asm#asm-bom/9.8": {
    "pom": "sha256-DaHcsibmzf2ttNrFkZFruRe1c3RnTZG9LxMAMTe0FSA="
   },
-  "org/ow2/asm#asm-commons/9.7": {
-   "jar": "sha256-OJvCR5WOBJ/JoECNOYySxtNwwYA1EgOV1Muh2dkwS3o=",
-   "pom": "sha256-Ws7j7nJS7ZC4B0x1XQInh0malfr/+YrEpoUQfE2kCbQ="
+  "org/ow2/asm#asm-bom/9.9.1": {
+   "pom": "sha256-6XiDGaZk6tWHmD4Lwx7j2oY3Ohn0LcIhDtqMmbTUcAE="
   },
   "org/ow2/asm#asm-commons/9.8": {
    "jar": "sha256-MwGhwctMWfzFKSZI2sHXxa7UwPBn376IhzuM3+d0BPQ=",
    "pom": "sha256-95PnjwH3A3F9CUcuVs3yEv4piXDIguIRbo5Un7bRQMI="
   },
-  "org/ow2/asm#asm-tree/9.7": {
-   "jar": "sha256-YvSzvENgRcGstcO6LY7FVuwzaQk9f10Gx0frBLVtUrE=",
-   "pom": "sha256-o06h4+QSjAEDjbQ8aXbojHec9a+EsFBdombf5pZWaOw="
+  "org/ow2/asm#asm-commons/9.9.1": {
+   "jar": "sha256-wjGeAUznGZ8rf31W1ruZGGMWjD9LbNbJ9UKkk37374g=",
+   "pom": "sha256-3vcPp9Oku3FmC8ZhUjMpV5pLwxzMlsQtOlw7n3amtkk="
   },
   "org/ow2/asm#asm-tree/9.8": {
    "jar": "sha256-FLeIDLfIXu0QHicQQy/D/7gydVMqaolNxMQJXUmtWfE=",
    "pom": "sha256-cUnn+qDhkSlvh5ru2SCciULTmPBpjSzKGpxijy4qj3c="
   },
-  "org/ow2/asm#asm/9.7": {
-   "jar": "sha256-rfRtXjSUC98Ujs3Sap7o7qlElqcgNP9xQQZrPupcTp0=",
-   "pom": "sha256-3gARXx2E86Cy7jpLb2GS0Gb4bRhdZ7nRUi8sgP6sXwA="
+  "org/ow2/asm#asm-tree/9.9.1": {
+   "jar": "sha256-DzVVCWtyC4ILusqwtRVYm+4CAL7gmb2hTFYXOK6De6E=",
+   "pom": "sha256-Z/7kRrpRKHEwBzjw+Vb2GlAKhS9oYf9w8KPHvwwPpAU="
   },
   "org/ow2/asm#asm/9.8": {
    "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
    "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
   },
+  "org/ow2/asm#asm/9.9.1": {
+   "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
+   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
+  },
+  "org/reflections#reflections/0.10.2": {
+   "jar": "sha256-k4otCP5UBQ12ELlE2N3DoJNVcQ2ea+CqyDjbwE6aKCU=",
+   "pom": "sha256-tsqj6301vXVu1usKKoGGi408D29CJE/q5BdgrGYwbYc="
+  },
   "org/scilab/forge#jlatexmath-font-cyrillic/1.0.7": {
    "jar": "sha256-GgFQ5L5k24jCUN/0H1kzSfVfDJz9uOOUM/Fbpz7NIbg=",
    "pom": "sha256-kburwRXaL3ZznId52afCXWmNjI5/CRCrqgehNwO2oi0="
@@ -525,126 +947,185 @@
    "jar": "sha256-bQTDhD/JjS7qm6TP8L57gFQMp1xaTgs0Y/0SGcSMxl0=",
    "pom": "sha256-w7H6Icz/7VRUA6U8EPte8MoMrT+ZCLIASoIjaItyLcg="
   },
+  "org/slf4j#slf4j-api/1.7.32": {
+   "jar": "sha256-NiT4R0wa9G11+YvAl9eGSjI8gbOAiqQ2iabhxgHAJ74=",
+   "pom": "sha256-ABzeWzxrqRBwQlz+ny5pXkrri8KQotTNllMRJ6skT+U="
+  },
+  "org/slf4j#slf4j-api/2.0.17": {
+   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
+   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
+  },
+  "org/slf4j#slf4j-bom/2.0.17": {
+   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
+  },
+  "org/slf4j#slf4j-parent/1.7.32": {
+   "pom": "sha256-WrNJ0PTHvAjtDvH02ThssZQKL01vFSFQ4W277MC4PHA="
+  },
+  "org/slf4j#slf4j-parent/2.0.17": {
+   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
+  },
   "org/sonatype/oss#oss-parent/6": {
    "pom": "sha256-tDBtE+j1OSRYobMIZvHP8WGz0uaZmojQWe6jkyyKhJk="
   },
+  "org/sonatype/oss#oss-parent/7": {
+   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
+  },
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/teavm#teavm-browser-runner/0.14.1": {
-   "jar": "sha256-h/XmEUVWwFYz+uk+ZICyIty822LjY1emjc/oI70Ybww=",
-   "module": "sha256-8maWdGRmE9qQFf8z+218SF2+9Y5PHbwQjVPXybU7ZSE=",
-   "pom": "sha256-RtuY4Pz3EolKly4ySwFInqqFd2gUfGyTAJWxXEPa+OE="
-  },
-  "org/teavm#teavm-classlib/0.14.1": {
-   "jar": "sha256-5kqGiNN5cxqzry+uoYuvKkL/qDsuyKjcnZnJvbHQOzc=",
-   "module": "sha256-8WPu4xwBhxRUuUtAn8C+6fOaBNuavSvAF6QOXUdKCbg=",
-   "pom": "sha256-2cxn3ikvf48MN5adGVv9SY9DR/1tM9IEHSpWZBjyMjA="
-  },
-  "org/teavm#teavm-core/0.14.1": {
-   "jar": "sha256-3oA3tMsBADlF4u2OZRZBwzCDXpg2iniQGfgrMi8mFRw=",
-   "module": "sha256-KT4uRTrPYM9JImaMIw7Mc+SfZuTM0Hn6Q6ug/sBn9Ro=",
-   "pom": "sha256-aUBp9+dGbL/nO1VXtW6vjHtCZBKTCzjbYKAaA8e1taw="
-  },
-  "org/teavm#teavm-interop/0.14.1": {
-   "jar": "sha256-upXYA0njuoQvb5z8g0GEsCU9/Df1yuEQt+SNc9L6iJI=",
-   "module": "sha256-8BlzH7ekA1WJGQTKS6nPTZu9bF73RS/Mj/vxV0ucfH8=",
-   "pom": "sha256-78eIv942aMUSE75hwCQ3J9nU7mS3QJ3UaEqbSi9aGnU="
-  },
-  "org/teavm#teavm-jso-apis/0.14.1": {
-   "jar": "sha256-Fxq6/wHZwCkhjfkRRwGE7Y4w5rURvmuwM4GpJOxKjDw=",
-   "module": "sha256-2la99rtoL7Lkfk3cZ9HHgD+PCE46urhfp2j8lW69+rA=",
-   "pom": "sha256-4VEd/jOPdEji7akarNijgfpoej1epfmZKicrtJ28yro="
-  },
-  "org/teavm#teavm-jso-impl/0.14.1": {
-   "jar": "sha256-PPD6vzwfvBNiwk1pxwFsMdWiR5PmLqH/yOqj6P0Nl7M=",
-   "module": "sha256-29d796avrVthUPrrVKaJ9SV8EEh2DVfA03BZ5UP6zBY=",
-   "pom": "sha256-sOSWkQoqhGzD2/nkdQJw7I0EUW0V2UKk0O2Fce9w8mQ="
-  },
-  "org/teavm#teavm-jso/0.14.1": {
-   "jar": "sha256-QhuEjHnRYcNOnxeNPTezXo76ra2khwVsP9PU094cFyw=",
-   "module": "sha256-l5ylP/ICOzOERVR7BbxNU6PEpJW/YM0L8twHJGZl0F8=",
-   "pom": "sha256-zvaTOf1tQMZzxmO+3fJkZ/alY6bTO6ETQKcxCHL3Yzo="
-  },
-  "org/teavm#teavm-junit/0.14.1": {
-   "jar": "sha256-fCGyBFNQKPdcD6boSCzQ5+6VFxmdUxFB6bbdHa2NSXs=",
-   "module": "sha256-0fN3a0j1Lflds1aNj+QTPi58OAs/5DIk1n63ryQGKlQ=",
-   "pom": "sha256-zmFimsebhteGtIneLhjVjl51dYZ72nRpqfe/+K6fLCU="
-  },
-  "org/teavm#teavm-metaprogramming-api/0.14.1": {
-   "jar": "sha256-9xiMsljGr7abANjT1Gye7HODaILN00fxekCdDqpUjnQ=",
-   "module": "sha256-hTCUbP02Spo00OuVggA6ErVyG9UVvHEoQ2Vvu/j1Yuw=",
-   "pom": "sha256-LGwXoKU/0B2htARKTuIOKB/z+hVPDkWVy85QQOJ46tk="
-  },
-  "org/teavm#teavm-metaprogramming-impl/0.14.1": {
-   "jar": "sha256-xsmFaIfuawEtuhwQfibvW0F+oNSvgXm0CSOMuQnMH5Y=",
-   "module": "sha256-GEG1Nxe09BVRJ1eqMTdQB873OcL2APdzyMoF+ZhA6ao=",
-   "pom": "sha256-28B6aSkZckxDajx1lCFSV+s6j0nSNf+pZ1GUpa3g6k4="
-  },
-  "org/teavm#teavm-platform/0.14.1": {
-   "jar": "sha256-8D0i0OFEmA49npiwPKFxru3iYMTeTxmRyuJ/qBqEbJ4=",
-   "module": "sha256-X+tswpqP6YOsYibmt7A7T48I74KR9E9OAciRRzR+knQ=",
-   "pom": "sha256-yjRWu5ugQsL1aq4QLpZaZl0hOZisv3Yum6OH/vdHHe8="
-  },
-  "org/teavm#teavm-relocated-libs-asm-analysis/0.14.1": {
-   "jar": "sha256-a7XvYqsA1VcGHZsE3EVx9xH74R0zl4PlUCmze3XVFZw=",
-   "module": "sha256-CBV1MUloSB9FNTAsrvEjKELEM3LrIu9GVukj2s7qYKc=",
-   "pom": "sha256-5oXqJ4U8MzWbiXocI63uOqYHPYAsyustER/wfaIkeJk="
-  },
-  "org/teavm#teavm-relocated-libs-asm-commons/0.14.1": {
-   "jar": "sha256-1JaFaB21A5B18v3gFWjyu23xSpnviNObKd+OcB4S4UA=",
-   "module": "sha256-h80cvLS6cJhMiBHL/q7CHpNm8CnUp/demDPYERjvpv0=",
-   "pom": "sha256-F9e10q0Fm4+6u9Sw0mMAKFY9PUTgjOB7Wti2W9a4JA0="
-  },
-  "org/teavm#teavm-relocated-libs-asm-tree/0.14.1": {
-   "jar": "sha256-a0df1iuN3t+ggIwMQSwxHwAKgKExI7a6B/XaUxFk/Vs=",
-   "module": "sha256-XicXlMxUJZuCoVDknEE7CsXmnmO7A8IPNlx8rRovWuE=",
-   "pom": "sha256-u7NK9tOrUveqb8Qmk76Z5/QaGI3Nwc0nV6F5Wg5GLfc="
-  },
-  "org/teavm#teavm-relocated-libs-asm-util/0.14.1": {
-   "jar": "sha256-pBJHyn8COVlxK+DnE9Py9Wh7Tf7aaxErLZdklNUs3Fc=",
-   "module": "sha256-eTkYyyGiJsQc+0xaGiZHn/ztUwWjtWHvuYFEUYviMqE=",
-   "pom": "sha256-wrqSXL4ytoeyNM8c9cGnDP6B2K+a4WM2bdXWW+5X/7c="
-  },
-  "org/teavm#teavm-relocated-libs-asm/0.14.1": {
-   "jar": "sha256-QASW5GPd3YeP7SubJaZt7KISb3G7aOQfgiRLQxUAYBg=",
-   "module": "sha256-h8d0BMqaTGe9p7qYQlAy2uYcIx/vO2jsJLC96waab4A=",
-   "pom": "sha256-gpnvOX4BQgna49o3xVz/L/akAQOSSSy6nICCh5H8CXg="
-  },
-  "org/teavm#teavm-relocated-libs-commons-io/0.14.1": {
-   "jar": "sha256-XhpmaUikDa2h0/vOQVA7rWzoYDVmK/ExyN8iezCFmnk=",
-   "module": "sha256-/R2LAYyja1/oUiuvXz4LkkeUee1AvaU9Vjmqv+O6oH4=",
-   "pom": "sha256-6N/vHwVnFEGDvsXVrBlJ/GOFS3z/hXbZ3Gh7K6OPM6Y="
-  },
-  "org/teavm#teavm-relocated-libs-hppc/0.14.1": {
+  "org/teavm#teavm-browser-runner/0.16.0": {
+   "jar": "sha256-ZbB7TjoKLogG3ogm+le7ueKVjhJ0qRpeNR1TZh+ee6I=",
+   "module": "sha256-lE795y7P754cTrYoIlUO1dsKhuX0CVfsb9yIBG7IZac=",
+   "pom": "sha256-bGgrD/OcZKc/GznEoepnUYZkrcy+1M18zN8IQUsuDwY="
+  },
+  "org/teavm#teavm-classlib/0.16.0": {
+   "jar": "sha256-Mp/Sqc+zr7RTBwy5fBKttcDuew2UOzVxiNfb+ca/PdU=",
+   "module": "sha256-efSM4nIZ2GoiL77EZgoBa+744m8V3jwj4Val6XnBWjk=",
+   "pom": "sha256-qyp5RQwkJO/Rtt46C27mAGnqRedjsLINxj8TNq3qvqA="
+  },
+  "org/teavm#teavm-core/0.16.0": {
+   "jar": "sha256-yUU5kSwblR+nQa7Py2tKytdcLiNg3IhZse3QxEF1YIo=",
+   "module": "sha256-MfxbhCRS8ySiKCKpTVxU6Wb04c4O5d44jvwVM6A5sos=",
+   "pom": "sha256-vhs3u4q1dvotI/Za2Am1rZVMfjs4vvY2TUtztsPUIBs="
+  },
+  "org/teavm#teavm-extension-annotation-processor/0.16.0": {
+   "jar": "sha256-qAHfu+7y8R51t/w6a/5jrdADiQ+LU2edY62/kv+sFSA=",
+   "module": "sha256-PJaXWVTl2ThiXU6VTi17ceM2LsXKpPMRMhqWJ9jXm/I=",
+   "pom": "sha256-I+PhU5Vc15CRPz62zZeX08EBIGZaOpLIKfagKzVABBc="
+  },
+  "org/teavm#teavm-extension-apis/0.16.0": {
+   "jar": "sha256-noZ/N2CxyNhs2xjscOQpwj/ZMwIcjDuwzAtyfqwyAsA=",
+   "module": "sha256-zB3OoCBQ7UaQakibEUFyyB6iLTlQ2eeGXU0LYswB1F4=",
+   "pom": "sha256-8pyTRMKFl2kqcISLlhbLMnFmbFPSa7PGacq04qsWiq0="
+  },
+  "org/teavm#teavm-extension-spi-util/0.16.0": {
+   "jar": "sha256-2U6NRHjEGG0YtlfLZ2VIUdOLn1HTctx+flTg86JDR8k=",
+   "module": "sha256-V/YHzuBVJTT9v70S+xW8aB6YWKHGr7EBwOiptT2D/1Q=",
+   "pom": "sha256-9G+dU0gty+TxXK7LGU/Z1Zu0WzDmDBJXIdxHeqVks5A="
+  },
+  "org/teavm#teavm-extension-spi/0.16.0": {
+   "jar": "sha256-4oC7wx6NJt4pFZVJkOJghxRiwUZBjHuQEklQKhmU3eU=",
+   "module": "sha256-xV8YhvJnvH6o91ss9c4lIjyxr2MdcjwBswecIeR+rnA=",
+   "pom": "sha256-L0UzcKoYY5wlx3WPmHgLfdR5j5xkZCfCoDhIDWTK0t4="
+  },
+  "org/teavm#teavm-interop/0.16.0": {
+   "jar": "sha256-XIUR1xrm9tLKkTEwOTtkqVkwPlIXJ7LZwamx4UUZIW8=",
+   "module": "sha256-koj5UvNV5SVn9D2priLbxfUBLyXUpNMyfaTj/5KsS3E=",
+   "pom": "sha256-Bhe+uVgrcv9bHHElpObOZlaUvkIynxmndQF7ObxlH5M="
+  },
+  "org/teavm#teavm-jso-apis/0.16.0": {
+   "jar": "sha256-MtKOOZV6QUBPU6FMJEfZgMe1B0qSQU0JcgFPRIpG/LI=",
+   "module": "sha256-yDLcCYWap/p5lSsquNRbY7Od35Jjz1u28aoGiar2UaE=",
+   "pom": "sha256-Xvo/uPrgVPtmUObfxkOhN9n6NdEexs3za4Q03P9tQXQ="
+  },
+  "org/teavm#teavm-jso-impl/0.16.0": {
+   "jar": "sha256-EmiNBOfS1zA2razXK3T9j7RPECgwBAdfvmhwbMsiO3U=",
+   "module": "sha256-s55sdAH5M7CuWILkUs9YVaw8RYYhSzhBrQIFzymZz58=",
+   "pom": "sha256-MtbifMWtGGHN0qdoPL9K9173k1VPOUH3Z9Ihn2T+jVI="
+  },
+  "org/teavm#teavm-jso/0.16.0": {
+   "jar": "sha256-WLM3uTkkEGv4GcRYkMfCMaDHQBRa/nd5Xx4PCZ9iHXE=",
+   "module": "sha256-/MHxY6I5j/fbUKHoNemRg7WdqGHb6fFvjUJrzZBMGLg=",
+   "pom": "sha256-RBTtCViDEPjV+8Wb9sby0dmbVVXu/P0uoAG4YXapfc4="
+  },
+  "org/teavm#teavm-junit/0.16.0": {
+   "jar": "sha256-OoSb0FnWYwo9XVKnJ41S0wRm+Sz1+8HWDLPop3KO7bQ=",
+   "module": "sha256-ehqRzMEXWdCOYmO2pMhGv3PkTjchzuYPv3l5QmtAPVU=",
+   "pom": "sha256-8Cy8E/oN+d8P0Z01aZcEPkpghnmWykK80e7r2IpAdJ0="
+  },
+  "org/teavm#teavm-metaprogramming-api/0.16.0": {
+   "jar": "sha256-APBTrTX/eDEuSO679OHGz196HnWbJDK6C2DW8RG7O90=",
+   "module": "sha256-eVk3QT+q7ISC5cSAYIjjdtrKuPzvR3TyBtdKJ5EAmlc=",
+   "pom": "sha256-jfltrUQ8WYJ3CWdy3sYFRzzPI7NejHg1Kcg6X0E9MsE="
+  },
+  "org/teavm#teavm-metaprogramming-impl/0.16.0": {
+   "jar": "sha256-YW0wqij3sBgKYcIomxHHe/hMcVvXnyVeHkJADttbbXA=",
+   "module": "sha256-OuT6SedIrHWmnFKiJ8CHfscmOf6z0p8zHqm87KqRH7s=",
+   "pom": "sha256-ap/z/lob9+YOLXiF+PP5/Y5ppC3Yhr7pCmfm9FkBAfU="
+  },
+  "org/teavm#teavm-platform/0.16.0": {
+   "jar": "sha256-mZ02mrFaqDwXmH0Ei6WVYHWRaYkd5+E6Whwr2T3QYKg=",
+   "module": "sha256-081TURGPbppb5PYguuXw3g2ftPIHtxUZNRALEmwV7PM=",
+   "pom": "sha256-ABPZ/zEShVKDxYzWv+YzpsQlWiOTQJhJAr1CGakwgaI="
+  },
+  "org/teavm#teavm-relocated-libs-asm-analysis/0.16.0": {
+   "jar": "sha256-jOCS8m3ETP+/1qIwZ7CuQ+Mvndsp79bk7tkwlaRUsEo=",
+   "module": "sha256-cWHCj/81TzUtYLUL6tbMeWJPk0qgBqQJ4+dpuc1qz08=",
+   "pom": "sha256-F8T0j3r61GcNy39mbgsmkeiyGlJjuTmKIzaQPNNdTGg="
+  },
+  "org/teavm#teavm-relocated-libs-asm-commons/0.16.0": {
+   "jar": "sha256-uHer069PmuJlCqDLNXf8vdZqmhoRgdVF1fHyAHDqWSQ=",
+   "module": "sha256-gR+mL509QANPuKI1IbzAi9Jd/YrDJeqqZqWMWUFgmjI=",
+   "pom": "sha256-S4IH+jy3bne1gCbPrGZtVXqi8aLSat0bdTrpE/7ZKRY="
+  },
+  "org/teavm#teavm-relocated-libs-asm-tree/0.16.0": {
+   "jar": "sha256-4L0h5nNLHwYMBVPGb+ICkvSdFGhYrsHx7P4h9kF4hfY=",
+   "module": "sha256-CLy5D3Kp+TUAxFB6c1yis0MFZFdQVY3VBqyzcqkovcs=",
+   "pom": "sha256-fXRB1+JaqJwf5zgc39StLyIb4PvksSDtpXTXbC4STEo="
+  },
+  "org/teavm#teavm-relocated-libs-asm-util/0.16.0": {
+   "jar": "sha256-xpzhgT6qZmQzYbcLPwfBPKkkGFKAwjfIMndKL4Xq9DE=",
+   "module": "sha256-fmNUfV+MxHJafwnZcKro9DzVdp0JRvDylcDp0hh/hYE=",
+   "pom": "sha256-S3eJFfQK3uSJhpDhDiKTdP6o50EW+3UekmnZhwRwzJQ="
+  },
+  "org/teavm#teavm-relocated-libs-asm/0.16.0": {
+   "jar": "sha256-Wd66cTgFA4+5zrdvAC464OlmDsmBWHWRfwjgojW3saI=",
+   "module": "sha256-43734ABhTL+l6/hriWDN2dhMInBKegmnA7jafym/nSY=",
+   "pom": "sha256-7JZwqUe2Iw7UK/M/Z+xy5cwhRZoUUcQnXY8cXPnYeW8="
+  },
+  "org/teavm#teavm-relocated-libs-hppc/0.16.0": {
    "jar": "sha256-e4L+33R+C/XXpQrOzoaopoSQHkaRZaPFYhxlMSjfTNY=",
-   "module": "sha256-TEOY3nyIb3PYv+8ie3V7W58tOUBOCRffjyFuHP0ohoU=",
-   "pom": "sha256-fWs9Z30+bwuDb1BCsqKs6SEUCNKIgWfcIpCObW1NrsM="
+   "module": "sha256-/cNI0itKBNNBCUC10x0gLAjPSf3HtsWud9Pd0wAqS+U=",
+   "pom": "sha256-d2dRBuFnS9elLr9KWRiYqSFzooWrxpYA04RLmtsDoFc="
+  },
+  "org/teavm#teavm-relocated-libs-rhino/0.16.0": {
+   "jar": "sha256-6ndqEfAjO6nj/RL6+BzKIQG0JEPQ0iCE4mJ4mP1+524=",
+   "module": "sha256-dGowaN00Bq7nxzWBUUAlTHnMIwjGyy+YoUKozj+24iA=",
+   "pom": "sha256-Z8NbvIH9V9b+L23dajwsb3JQJZhFTwxdFzLOMPEToxs="
+  },
+  "org/teavm#teavm-tooling/0.16.0": {
+   "jar": "sha256-gzX+sifSmb9Rujhi6E6zonI/8umECohadTf2RU1E7jE=",
+   "module": "sha256-KI4klMDm677DXhdd35uNRvAdSnFyYdLJAN2Y5ckRnNs=",
+   "pom": "sha256-PJiONsmo3LXWyT/SgI2CGz4kQAnoiH62gmTBOneyPWo="
+  },
+  "org/teavm#teavm-wasm-gc-deobfuscator/0.16.0": {
+   "jar": "sha256-XG6tUIqfJv3QjwlJjD+DXebgaMXIQJXdgY6kY45Rcco=",
+   "module": "sha256-nN+o0RYMllNmPrAYPYU3k2JHm7IYGnaPyxO7Vz7lx8A=",
+   "pom": "sha256-xOJgEDWQWpkXaIlz94QUZLR5iSp/LtSbPICPBLiGFAE="
+  },
+  "org/testcontainers#testcontainers-bom/2.0.5": {
+   "pom": "sha256-u7oTdgIfv04UZjph8QzRr/FKXXT7VfGhS+b9beg9fu8="
+  },
+  "org/xmlresolver#xmlresolver/5.2.2": {
+   "jar": "sha256-78kr1+0ys+VwleCz6HIFHM+73MmAgx7zPonjgWGoUiI=",
+   "module": "sha256-GwTrOc/sj9X44KtqVSGymabUTza3o8Vx+6lr5Tp26AU=",
+   "pom": "sha256-4VopIlQ7OlXDF3TxDoPbdOk7L6kLPWMV3TocQqkfAHQ="
+  },
+  "org/xmlresolver#xmlresolver/5.2.2/data": {
+   "jar": "sha256-FzkEvb14O6D6ySxbzAXaXQnwzn7tJDRmZuoKI5Rh+bQ="
   },
-  "org/teavm#teavm-relocated-libs-rhino/0.14.1": {
-   "jar": "sha256-Sc7cm/zdRNMLi8jR1G14+3+PIES4yFycPx7OM+lO5+k=",
-   "module": "sha256-jVv56Q3N7rI+plDRs/qSjSC4raKPCWNlLIeBay6h5YE=",
-   "pom": "sha256-lLNYzZ2mThKTyPDQokYX/JPOlRHw66/UyyahxdEBxZA="
+  "org/xmlunit#xmlunit-core/2.14.0": {
+   "jar": "sha256-k/l14rseNdtaiMaH54mf2FDnxtiDoq+gEa3NemcetyQ=",
+   "pom": "sha256-NlGV+A7uW7W3qLwveOepg4apkF5KD6eiUuqsw27VNPA="
   },
-  "org/teavm#teavm-tooling/0.14.1": {
-   "jar": "sha256-824ep+CAtcAhxxJmiDFbuXPnQhCU/79Y+yzhAbuB1Xc=",
-   "module": "sha256-ZWHmDjdR35jDCyYrI+1+TRaKTAroptYjz3MXHOR+vmA=",
-   "pom": "sha256-Rb90UlyY6LVYK/pK3J+FdAz39aHP6YN1LUdWC0RaReA="
+  "org/xmlunit#xmlunit-parent/2.14.0": {
+   "pom": "sha256-S3uLHn9rqqutP6Sn+Z694CImyICWcuWUF7y1vCFmizo="
   },
-  "org/teavm#teavm-wasm-gc-deobfuscator/0.14.1": {
-   "jar": "sha256-JnzQ7pTPjVeOKQLTrutKdyA39uaxgHJqAcVrBeaoqqg=",
-   "module": "sha256-N0YLBVMPC3rxTjtT/CdN+qAaH1Hv3FRHUdTTfu8yTZs=",
-   "pom": "sha256-aBY7c6CwIlayoIzoWUsxDjlGaKbIC5WxMSR795ymG2k="
+  "tools/jackson#jackson-base/3.1.4": {
+   "pom": "sha256-fZGrdBvITsjqRhIwgROkBPRd1xuRQzmF3SxMeErwVHk="
   },
-  "org/testcontainers#testcontainers-bom/1.20.1": {
-   "pom": "sha256-CKrS6R3QXKeycG0t/Ap66AxLXFBHAweZyLzbcyfLL0A="
+  "tools/jackson#jackson-bom/3.1.4": {
+   "pom": "sha256-LDuEZyWVFPJJQewb1DhjxhKQRfZTrQamcAJaqEgekE4="
   },
-  "org/xmlunit#xmlunit-core/2.13.0": {
-   "jar": "sha256-DI9zvjvdTrwiAg+GyJ4IvRUjA21nZcHo7qyvIuMRIZs=",
-   "pom": "sha256-te01DZF8qLjLwAAaMsOj/5rCRph52oCdVdiy/0Kkmhw="
+  "tools/jackson/core#jackson-core/3.1.4": {
+   "jar": "sha256-O9oc1u/wqNR738rq58K9UxHWyO1JTvXz5RApu0Sqm98=",
+   "module": "sha256-t/NF4XpYsftSDAuQZyDzpMvBXRyYv6FDvArcO+C6p1k=",
+   "pom": "sha256-2GpjpOxPevlSwYut5dXMIPSHMD0GZbPtS8bABzxzRXE="
   },
-  "org/xmlunit#xmlunit-parent/2.13.0": {
-   "pom": "sha256-jFwg0BmVsmKENqGGOahipr473fP8l8LQ53c5lIeMxBQ="
+  "tools/jackson/core#jackson-databind/3.1.4": {
+   "jar": "sha256-FANL/fOStuvsG0u2wd4p1gTwqpclElmhnV8Zr4cZuyA=",
+   "module": "sha256-ZoAHTAVpGtIDrwTR75vofiBRIUuPBWTf2qyg169/qqA=",
+   "pom": "sha256-BXInoHzUStFT+ofbvYIqWJzAb19dIvuJIYkB1kuM7KQ="
   }
  }
 }
diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix
index ade9dfd746f4..4b49abccdea8 100644
--- a/pkgs/by-name/pl/plantuml/package.nix
+++ b/pkgs/by-name/pl/plantuml/package.nix
@@ -14,13 +14,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "plantuml";
-  version = "1.2026.8";
+  version = "1.2026.9";
 
   src = fetchFromGitHub {
     owner = "plantuml";
     repo = "plantuml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J/9kD96oumfqr8LQpJZ512HjIUctJtbkMj/D7NzGQmU=";
+    hash = "sha256-zJyfQW/1cdf+4lwjly/SgdqQYkTwVQnCiW7NPbhAa/w=";
   };
 
   nativeBuildInputs = [
